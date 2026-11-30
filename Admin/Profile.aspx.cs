using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Admin
{
    // Loads Users + PatientProfiles for the logged-in admin only (WHERE Id = @UserId),
    // saves both tables, and reflects saved details immediately in the profile UI.
    public partial class Profile : AdminBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            int userId = GetCurrentUserID();
            string name = GetCurrentUserName();
            string email = string.Empty, phone = string.Empty, blood = string.Empty,
                   height = string.Empty, weight = string.Empty, address = string.Empty,
                   dob = string.Empty, memberSince = string.Empty, badgeId = string.Empty;

            try
            {
                string query = @"SELECT u.FullName, u.Email, u.PhoneNumber, u.CreatedAt,
                                        p.DateOfBirth, p.BloodGroup, p.Address,
                                        p.HeightCm, p.WeightKg,
                                        a.Department, a.BadgeID, a.SecurityClearance, a.EmergencyEscalationPhone
                                 FROM Users u
                                 LEFT JOIN PatientProfiles p ON p.UserID = u.Id
                                 LEFT JOIN AdminProfiles a ON a.UserID = u.Id
                                 WHERE u.Id = @UserId";
                DataTable dt = DBHelper.ExecuteReader(query, new SqlParameter("@UserId", userId));

                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    if (Col(r, "FullName") != string.Empty) name = Col(r, "FullName");
                    email = Col(r, "Email");
                    phone = Col(r, "PhoneNumber");
                    blood = Col(r, "BloodGroup");
                    address = Col(r, "Address");
                    if (r["HeightCm"] != DBNull.Value) height = Convert.ToString(r["HeightCm"]);
                    if (r["WeightKg"] != DBNull.Value) weight = Convert.ToString(r["WeightKg"]);
                    if (r["DateOfBirth"] != DBNull.Value)
                    {
                        DateTime d;
                        if (DateTime.TryParse(r["DateOfBirth"].ToString(), out d))
                            dob = d.ToString("yyyy-MM-dd"); // input type=date format
                    }
                    if (r["CreatedAt"] != DBNull.Value)
                    {
                        DateTime c;
                        if (DateTime.TryParse(r["CreatedAt"].ToString(), out c))
                            memberSince = c.ToString("MMM yyyy");
                    }

                    txtAdminDept.Text = Col(r, "Department");
                    badgeId = Col(r, "BadgeID");
                    txtAdminBadge.Text = badgeId;
                    string clearance = Col(r, "SecurityClearance");
                    if (!string.IsNullOrEmpty(clearance) && ddlClearance.Items.FindByValue(clearance) != null)
                        ddlClearance.SelectedValue = clearance;
                    txtAdminEmergency.Text = Col(r, "EmergencyEscalationPhone");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Could not load profile from database: " + ex.Message, false);
            }

            txtFullName.Text = name;
            txtEmail.Text = email;
            txtPhone.Text = phone;
            if (ddlBloodGroup.Items.FindByValue(blood) != null)
            {
                ddlBloodGroup.SelectedValue = blood;
            }
            txtHeightInput.Text = height;
            txtWeightInput.Text = weight;
            txtAddress.Text = address;
            txtDOB.Text = dob;

            UpdateProfileDisplay(name, address, blood, height, weight, dob, memberSince, badgeId);
        }

        protected void btnSaveDetails_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int userId = GetCurrentUserID();
            string name = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string blood = ddlBloodGroup.SelectedValue;
            string height = txtHeightInput.Text.Trim();
            string weight = txtWeightInput.Text.Trim();
            string address = txtAddress.Text.Trim();
            string dob = txtDOB.Text.Trim();

            try
            {
                // 1. Core identity in Users table (this admin's row only)
                DBHelper.ExecuteNonQuery("UPDATE Users SET FullName = @Name, Email = @Email, PhoneNumber = @Phone WHERE Id = @UserId",
                    new SqlParameter("@Name", name),
                    new SqlParameter("@Email", email),
                    new SqlParameter("@Phone", phone),
                    new SqlParameter("@UserId", userId));

                // 2. Extended details in PatientProfiles (insert or update)
                object dobVal = string.IsNullOrWhiteSpace(dob) ? (object)DBNull.Value : (object)DateTime.Parse(dob);
                DBHelper.ExecuteNonQuery(
                    @"IF EXISTS (SELECT 1 FROM PatientProfiles WHERE UserID = @UserID)
                          UPDATE PatientProfiles SET DateOfBirth = @DOB, BloodGroup = @Blood, Address = @Address,
                              HeightCm = @Height, WeightKg = @Weight, UpdatedAt = GETDATE()
                          WHERE UserID = @UserID
                      ELSE
                          INSERT INTO PatientProfiles (UserID, DateOfBirth, BloodGroup, Address, HeightCm, WeightKg, UpdatedAt)
                          VALUES (@UserID, @DOB, @Blood, @Address, @Height, @Weight, GETDATE())",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@DOB", dobVal),
                    new SqlParameter("@Blood", NullIfEmpty(blood)),
                    new SqlParameter("@Address", NullIfEmpty(address)),
                    new SqlParameter("@Height", ParseDecimalOrNull(height)),
                    new SqlParameter("@Weight", ParseDecimalOrNull(weight)));

                // 3. Keep session in sync + reload from DB so the display shows stored values
                Session["UserName"] = name;
                LoadProfile();

                ShowMessage("Profile details updated in database and reflected below.", true);
            }
            catch (FormatException)
            {
                ShowMessage("Invalid date, height or weight format. Please check your input.", false);
            }
            catch (SqlException ex)
            {
                if (ex.Number == 2627 || ex.Number == 2601)
                    ShowMessage("This email is already used by another account.", false);
                else
                    ShowMessage("Database Error: " + ex.Message, false);
            }
            catch (Exception ex)
            {
                ShowMessage("Database Error: " + ex.Message, false);
            }
        }

        protected void btnSaveExtraAdmin_Click(object sender, EventArgs e)
        {
            int userId = GetCurrentUserID();
            string dept = txtAdminDept.Text.Trim();
            string badge = txtAdminBadge.Text.Trim();
            string clearance = ddlClearance.SelectedValue;
            string emergency = txtAdminEmergency.Text.Trim();

            try
            {
                DBHelper.ExecuteNonQuery(
                    @"IF EXISTS (SELECT 1 FROM AdminProfiles WHERE UserID = @UserID)
                          UPDATE AdminProfiles SET Department = @Dept, BadgeID = @Badge, SecurityClearance = @Clearance,
                              EmergencyEscalationPhone = @Emergency, UpdatedAt = GETDATE()
                          WHERE UserID = @UserID
                      ELSE
                          INSERT INTO AdminProfiles (UserID, Department, BadgeID, SecurityClearance, EmergencyEscalationPhone, UpdatedAt)
                          VALUES (@UserID, @Dept, @Badge, @Clearance, @Emergency, GETDATE())",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@Dept", NullIfEmpty(dept)),
                    new SqlParameter("@Badge", NullIfEmpty(badge)),
                    new SqlParameter("@Clearance", NullIfEmpty(clearance)),
                    new SqlParameter("@Emergency", NullIfEmpty(emergency)));

                LoadProfile();
                ShowMessage("Supplementary admin details and clinical credentials saved to database.", true);
            }
            catch (Exception ex)
            {
                ShowMessage("Database Error: " + ex.Message, false);
            }
        }

        private void ShowMessage(string text, bool success)
        {
            lblSaveMessage.Text = text;
            lblSaveMessage.CssClass = success ? "alert-success" : "alert-danger";
            lblSaveMessage.Visible = true;
        }

        private void UpdateProfileDisplay(string name, string address, string blood, string height, string weight, string dob, string memberSince, string badgeId)
        {
            // Update Avatar & Name
            lblAdminName.Text = string.IsNullOrEmpty(name) ? "Admin User" : name;
            lblAvatarInitial.Text = !string.IsNullOrEmpty(name) ? name[0].ToString().ToUpper() : "A";

            // Update Meta & Location
            string ageText = "-";
            DateTime dobDate;
            if (!string.IsNullOrEmpty(dob) && DateTime.TryParse(dob, out dobDate))
            {
                int age = DateTime.Today.Year - dobDate.Year;
                if (dobDate.Date > DateTime.Today.AddYears(-age)) age--;
                ageText = age + " yrs";
            }
            lblAdminMeta.Text = "Age: " + ageText
                + (string.IsNullOrWhiteSpace(memberSince) ? "" : " &bull; Member since " + memberSince);
            lblLocation.Text = !string.IsNullOrEmpty(address) ? address : "-";
            lblAdminID.Text = !string.IsNullOrWhiteSpace(badgeId) ? badgeId : ("ADM-" + GetCurrentUserID().ToString("D3"));

            // Update Quick Stats
            lblBloodGroup.Text = !string.IsNullOrEmpty(blood) ? blood : "-";
            lblHeight.Text = !string.IsNullOrEmpty(height) ? height : "-";
            lblWeight.Text = !string.IsNullOrEmpty(weight) ? weight : "-";

            // Calculate BMI dynamically if Height (cm) and Weight (kg) are valid numbers
            double hCm, wKg;
            if (double.TryParse(height, out hCm) && double.TryParse(weight, out wKg) && hCm > 0 && wKg > 0)
            {
                double hM = hCm / 100.0;
                double bmi = wKg / (hM * hM);
                lblBMI.Text = bmi.ToString("F1");
            }
            else
            {
                lblBMI.Text = "-";
            }
        }

        private string Col(DataRow r, string name)
        {
            if (!r.Table.Columns.Contains(name) || r[name] == DBNull.Value) return string.Empty;
            return r[name].ToString().Trim();
        }

        private object NullIfEmpty(string s)
        {
            return string.IsNullOrWhiteSpace(s) ? (object)DBNull.Value : (object)s.Trim();
        }

        private object ParseDecimalOrNull(string s)
        {
            decimal v;
            if (string.IsNullOrWhiteSpace(s) || !decimal.TryParse(s.Trim(), out v)) return DBNull.Value;
            return (object)v;
        }
    }
}
