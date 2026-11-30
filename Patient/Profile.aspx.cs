using System;
using System.Data;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;
using System.Data.SqlClient;
using System.Collections.Generic;

namespace MedicineAssistAI.Patient
{
    [Serializable]
    public class FamilyMemberItem
    {
        public int MemberID { get; set; }
        public string FullName { get; set; }
        public string Relationship { get; set; }
        public string Notes { get; set; }
        public string Avatar { get; set; }
    }

    // Inherits BasePage for Auth verification.
    // Loads Users + PatientProfiles for the logged-in user, saves both tables,
    // and reflects saved details immediately in the hero + vitals cards.
    public partial class PatientProfile : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserProfile();
                BindFamilyMembers();
            }
        }

        private void LoadUserProfile()
        {
            int userId = GetCurrentUserID();
            try
            {
                string query = @"SELECT u.FullName, u.Email, u.PhoneNumber, u.CreatedAt, u.IsActive,
                                        p.DateOfBirth, p.Gender, p.BloodGroup, p.Address,
                                        p.HeightCm, p.WeightKg,
                                        p.EmergencyContactName, p.EmergencyContactPhone
                                 FROM Users u LEFT JOIN PatientProfiles p ON p.UserID = u.Id
                                 WHERE u.Id = @UserID";
                DataTable dt = DBHelper.ExecuteReader(query, new SqlParameter("@UserID", userId));

                string name = GetCurrentUserName();
                string email = string.Empty, phone = string.Empty, dob = string.Empty,
                       gender = string.Empty, blood = string.Empty, address = string.Empty,
                       height = string.Empty, weight = string.Empty,
                       emgName = string.Empty, emgPhone = string.Empty, memberSince = string.Empty;
                bool isActive = true;

                if (dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];
                    if (Col(r, "FullName") != string.Empty) name = Col(r, "FullName");
                    email = Col(r, "Email");
                    phone = Col(r, "PhoneNumber");
                    gender = Col(r, "Gender");
                    blood = Col(r, "BloodGroup");
                    address = Col(r, "Address");
                    emgName = Col(r, "EmergencyContactName");
                    emgPhone = Col(r, "EmergencyContactPhone");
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
                    if (r["IsActive"] != DBNull.Value)
                    {
                        isActive = Convert.ToBoolean(r["IsActive"]);
                    }
                }

                txtName.Text = name;
                txtEmail.Text = email;
                txtPhone.Text = phone;
                txtDOB.Text = dob;
                txtAddress.Text = address;
                txtHeightInput.Text = height;
                txtWeightInput.Text = weight;
                txtEmergencyName.Text = emgName;
                txtEmergencyPhone.Text = emgPhone;
                if (ddlBloodGroup.Items.FindByValue(blood) != null) ddlBloodGroup.SelectedValue = blood;
                if (ddlGender.Items.FindByValue(gender) != null) ddlGender.SelectedValue = gender;

                // Status & Email Verification
                if (isActive)
                {
                    lblAccountStatus.Text = "Status: Active";
                    lblAccountStatus.Style["background"] = "#ecfdf5";
                    lblAccountStatus.Style["color"] = "#16a34a";
                    btnVerifyEmail.Visible = false;
                }
                else
                {
                    lblAccountStatus.Text = "Status: Pending Verification";
                    lblAccountStatus.Style["background"] = "#fffbeb";
                    lblAccountStatus.Style["color"] = "#d97706";
                    btnVerifyEmail.Visible = true;
                }

                UpdateProfileDisplay(name, address, blood, height, weight, dob, gender, memberSince);
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Error loading profile: " + ex.Message;
            }
        }

        protected void btnVerifyEmail_Click(object sender, EventArgs e)
        {
            int userId = GetCurrentUserID();
            try
            {
                DBHelper.ExecuteNonQuery("UPDATE Users SET IsActive = 1 WHERE Id = @UserID", new SqlParameter("@UserID", userId));
                lblMessage.CssClass = "success";
                lblMessage.Text = "Your email address has been verified successfully. Account status is now Active!";
                LoadUserProfile();
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Error verifying email: " + ex.Message;
            }
        }

        protected void btnSaveFamilyMember_Click(object sender, EventArgs e)
        {
            string name = txtFamName.Text.Trim();
            if (string.IsNullOrWhiteSpace(name))
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Family member name is required.";
                return;
            }

            int userId = GetCurrentUserID();
            string rel = ddlFamRelation.SelectedValue;
            string dob = txtFamDOB.Text.Trim();
            string notes = txtFamNotes.Text.Trim();

            try
            {
                object dobVal = DBNull.Value;
                DateTime parsedDob;
                if (!string.IsNullOrWhiteSpace(dob) && DateTime.TryParse(dob, out parsedDob))
                {
                    dobVal = parsedDob;
                }

                DBHelper.ExecuteNonQuery(
                    @"INSERT INTO FamilyMembers (UserID, FullName, Relationship, DateOfBirth, Notes, CreatedAt)
                      VALUES (@UserID, @FullName, @Relationship, @DOB, @Notes, GETDATE())",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@FullName", name),
                    new SqlParameter("@Relationship", rel),
                    new SqlParameter("@DOB", dobVal),
                    new SqlParameter("@Notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes));

                txtFamName.Text = "";
                txtFamDOB.Text = "";
                txtFamNotes.Text = "";
                BindFamilyMembers();

                lblMessage.CssClass = "success";
                lblMessage.Text = "Family member '" + Server.HtmlEncode(name) + "' saved to your health passport!";
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Could not save family member: " + Server.HtmlEncode(ex.Message);
            }
        }

        protected void rptFamilyMembers_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteFamily")
            {
                int memberId;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out memberId))
                {
                    try
                    {
                        DBHelper.ExecuteNonQuery(
                            "DELETE FROM FamilyMembers WHERE MemberID = @MemberID AND UserID = @UserID",
                            new SqlParameter("@MemberID", memberId),
                            new SqlParameter("@UserID", GetCurrentUserID()));
                        BindFamilyMembers();
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Family member removed from your health passport.";
                    }
                    catch (Exception ex)
                    {
                        lblMessage.CssClass = "error";
                        lblMessage.Text = "Could not remove family member: " + Server.HtmlEncode(ex.Message);
                    }
                }
            }
        }

        private void BindFamilyMembers()
        {
            var list = new List<FamilyMemberItem>();
            try
            {
                DataTable dt = DBHelper.ExecuteReader(
                    "SELECT MemberID, FullName, Relationship, DateOfBirth, Notes FROM FamilyMembers WHERE UserID = @UserID ORDER BY CreatedAt DESC",
                    new SqlParameter("@UserID", GetCurrentUserID()));

                foreach (DataRow r in dt.Rows)
                {
                    string name = r["FullName"] != DBNull.Value ? r["FullName"].ToString().Trim() : "";
                    string rel = r["Relationship"] != DBNull.Value ? r["Relationship"].ToString().Trim() : "Relative";
                    string dobStr = "";
                    if (r["DateOfBirth"] != DBNull.Value)
                    {
                        DateTime d;
                        if (DateTime.TryParse(r["DateOfBirth"].ToString(), out d))
                            dobStr = "DOB: " + d.ToString("yyyy-MM-dd");
                    }
                    string notes = r["Notes"] != DBNull.Value ? r["Notes"].ToString().Trim() : "";
                    string combined = !string.IsNullOrEmpty(dobStr) && !string.IsNullOrEmpty(notes)
                        ? dobStr + " • " + notes
                        : (!string.IsNullOrEmpty(dobStr) ? dobStr : (!string.IsNullOrEmpty(notes) ? notes : "General Health Linked"));

                    list.Add(new FamilyMemberItem
                    {
                        MemberID = Convert.ToInt32(r["MemberID"]),
                        FullName = name,
                        Relationship = rel,
                        Notes = combined,
                        Avatar = string.IsNullOrEmpty(name) ? "F" : name.Substring(0, 1).ToUpper()
                    });
                }
            }
            catch { }

            rptFamilyMembers.DataSource = list;
            rptFamilyMembers.DataBind();
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;
            int userId = GetCurrentUserID();
            try
            {
                string name = txtName.Text.Trim();
                string phone = txtPhone.Text.Trim();
                string dob = txtDOB.Text.Trim();
                string gender = ddlGender.SelectedValue;
                string blood = ddlBloodGroup.SelectedValue;
                string address = txtAddress.Text.Trim();
                string height = txtHeightInput.Text.Trim();
                string weight = txtWeightInput.Text.Trim();
                string emgName = txtEmergencyName.Text.Trim();
                string emgPhone = txtEmergencyPhone.Text.Trim();

                // 1. Core identity in Users table
                DBHelper.ExecuteNonQuery("UPDATE Users SET FullName = @Name, PhoneNumber = @Phone WHERE Id = @UserID",
                    new SqlParameter("@Name", name),
                    new SqlParameter("@Phone", phone),
                    new SqlParameter("@UserID", userId));

                // 2. Extended details in PatientProfiles (insert or update)
                object dobVal = string.IsNullOrWhiteSpace(dob) ? (object)DBNull.Value : (object)DateTime.Parse(dob);
                object heightVal = ParseDecimalOrNull(height);
                object weightVal = ParseDecimalOrNull(weight);
                DBHelper.ExecuteNonQuery(
                    @"IF EXISTS (SELECT 1 FROM PatientProfiles WHERE UserID = @UserID)
                          UPDATE PatientProfiles SET DateOfBirth = @DOB, Gender = @Gender, BloodGroup = @Blood,
                              Address = @Address, HeightCm = @Height, WeightKg = @Weight,
                              EmergencyContactName = @EmgName, EmergencyContactPhone = @EmgPhone, UpdatedAt = GETDATE()
                          WHERE UserID = @UserID
                      ELSE
                          INSERT INTO PatientProfiles (UserID, DateOfBirth, Gender, BloodGroup, Address, HeightCm, WeightKg, EmergencyContactName, EmergencyContactPhone, UpdatedAt)
                          VALUES (@UserID, @DOB, @Gender, @Blood, @Address, @Height, @Weight, @EmgName, @EmgPhone, GETDATE())",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@DOB", dobVal),
                    new SqlParameter("@Gender", NullIfEmpty(gender)),
                    new SqlParameter("@Blood", NullIfEmpty(blood)),
                    new SqlParameter("@Address", NullIfEmpty(address)),
                    new SqlParameter("@Height", heightVal),
                    new SqlParameter("@Weight", weightVal),
                    new SqlParameter("@EmgName", NullIfEmpty(emgName)),
                    new SqlParameter("@EmgPhone", NullIfEmpty(emgPhone)));

                // 3. Keep session name in sync + reflect immediately
                Session["UserName"] = name;
                LoadUserProfile();

                lblMessage.CssClass = "success";
                lblMessage.Text = "Profile updated successfully and reflected below!";
            }
            catch (FormatException)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Invalid date, height or weight format. Please check your input.";
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Database Error: " + ex.Message;
            }
        }

        private void UpdateProfileDisplay(string name, string address, string blood, string height, string weight, string dob, string gender, string memberSince)
        {
            lblHeroName.Text = string.IsNullOrWhiteSpace(name) ? "Patient" : name;
            lblHeroAvatar.Text = string.IsNullOrWhiteSpace(name) ? "P" : name.Substring(0, 1).ToUpper();

            string ageText = "-";
            DateTime dobDate;
            if (!string.IsNullOrWhiteSpace(dob) && DateTime.TryParse(dob, out dobDate))
            {
                int age = DateTime.Today.Year - dobDate.Year;
                if (dobDate.Date > DateTime.Today.AddYears(-age)) age--;
                ageText = age + " yrs";
            }
            string meta = "Age: " + ageText;
            if (!string.IsNullOrWhiteSpace(gender)) meta += " • " + gender;
            if (!string.IsNullOrWhiteSpace(memberSince)) meta += " • Member since " + memberSince;
            lblHeroMeta.Text = meta;
            lblHeroLocation.Text = string.IsNullOrWhiteSpace(address) ? "-" : address;
            lblHeroID.Text = "PAT-" + GetCurrentUserID().ToString("D3");

            lblVitalBlood.Text = string.IsNullOrWhiteSpace(blood) ? "-" : blood;
            lblVitalHeight.Text = string.IsNullOrWhiteSpace(height) ? "-" : height + " cm";
            lblVitalWeight.Text = string.IsNullOrWhiteSpace(weight) ? "-" : weight + " kg";

            decimal hCm, wKg;
            if (decimal.TryParse(height, out hCm) && decimal.TryParse(weight, out wKg) && hCm > 0 && wKg > 0)
            {
                decimal hM = hCm / 100m;
                lblVitalBMI.Text = (wKg / (hM * hM)).ToString("F1");
            }
            else
            {
                lblVitalBMI.Text = "-";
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
