using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Admin
{
    public partial class UserManagement : AdminBasePage
    {
        // User DTO for page display & state management
        [Serializable]
        public class UserItem
        {
            public int UserID { get; set; }
            public string Name { get; set; }
            public string Email { get; set; }
            public string Phone { get; set; }
            public string Role { get; set; }
            public string JoinedDate { get; set; }
            public string Status { get; set; }
            public string Verification { get; set; }
            public string Initials
            {
                get
                {
                    if (string.IsNullOrEmpty(Name)) return "U";
                    var parts = Name.Trim().Split(' ');
                    if (parts.Length >= 2 && parts[0].Length > 0 && parts[1].Length > 0)
                        return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                    return Name.Substring(0, Math.Min(2, Name.Length)).ToUpper();
                }
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindUserGrid();
            }
        }

        private List<UserItem> FetchUsersFromDatabase()
        {
            var userList = new List<UserItem>();
            try
            {
                string query = "SELECT * FROM Users";
                DataTable dt = DBHelper.ExecuteReader(query, null);

                foreach (DataRow row in dt.Rows)
                {
                    bool isActive = false;
                    if (dt.Columns.Contains("IsActive") && row["IsActive"] != DBNull.Value)
                    {
                        isActive = Convert.ToBoolean(row["IsActive"]);
                    }

                    string joined = DateTime.Now.ToString("MMM dd, yyyy");
                    if (dt.Columns.Contains("CreatedAt") && row["CreatedAt"] != DBNull.Value)
                    {
                        joined = Convert.ToDateTime(row["CreatedAt"]).ToString("MMM dd, yyyy");
                    }

                    string role = dt.Columns.Contains("Role") && row["Role"] != DBNull.Value ? row["Role"].ToString().Trim().ToUpper() : "PATIENT";
                    
                    string name = "";
                    if (dt.Columns.Contains("FullName") && row["FullName"] != DBNull.Value)
                        name = row["FullName"].ToString().Trim();
                    else if (dt.Columns.Contains("Name") && row["Name"] != DBNull.Value)
                        name = row["Name"].ToString().Trim();

                    string email = dt.Columns.Contains("Email") && row["Email"] != DBNull.Value ? row["Email"].ToString().Trim() : "";
                    
                    string phone = "";
                    if (dt.Columns.Contains("PhoneNumber") && row["PhoneNumber"] != DBNull.Value)
                        phone = row["PhoneNumber"].ToString().Trim();
                    else if (dt.Columns.Contains("Phone") && row["Phone"] != DBNull.Value)
                        phone = row["Phone"].ToString().Trim();

                    int uid = 1;
                    if (dt.Columns.Contains("Id") && row["Id"] != DBNull.Value)
                        int.TryParse(row["Id"].ToString(), out uid);
                    else if (dt.Columns.Contains("UserID") && row["UserID"] != DBNull.Value)
                        int.TryParse(row["UserID"].ToString(), out uid);

                    userList.Add(new UserItem
                    {
                        UserID = uid,
                        Name = name,
                        Email = email,
                        Phone = phone,
                        Role = role,
                        JoinedDate = joined,
                        Status = isActive ? "Active" : "Suspended",
                        Verification = isActive ? "Verified" : "Pending"
                    });
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Database Fetch Warning: " + Server.HtmlEncode(ex.Message);
                lblMessage.CssClass = "alert-warning";
                lblMessage.Visible = true;
            }

            return userList;
        }

        private void BindUserGrid()
        {
            var allUsers = FetchUsersFromDatabase();
            var list = allUsers.AsEnumerable();

            // Filter by Role
            string selectedRole = ddlRoleFilter.SelectedValue;
            if (!string.IsNullOrEmpty(selectedRole))
            {
                list = list.Where(u => u.Role.Equals(selectedRole, StringComparison.OrdinalIgnoreCase));
            }

            // Filter by Status
            string selectedStatus = ddlStatusFilter.SelectedValue;
            if (!string.IsNullOrEmpty(selectedStatus))
            {
                list = list.Where(u => u.Status.Equals(selectedStatus, StringComparison.OrdinalIgnoreCase));
            }

            // Filter by Verification
            string selectedVerify = ddlVerificationFilter.SelectedValue;
            if (!string.IsNullOrEmpty(selectedVerify))
            {
                list = list.Where(u => u.Verification.Equals(selectedVerify, StringComparison.OrdinalIgnoreCase));
            }

            var filteredList = list.ToList();
            rptUsers.DataSource = filteredList;
            rptUsers.DataBind();

            // Update Counts
            lblCurrentCount.Text = filteredList.Count.ToString();
            lblTotalCount.Text = allUsers.Count.ToString();

            // Update Telemetry sidebar
            lblTotalActiveUsers.Text = allUsers.Count(u => u.Status == "Active").ToString("N0");
            lblPendingCount.Text = allUsers.Count(u => u.Status != "Active").ToString();
            lblDoctorCount.Text = allUsers.Count(u => u.Role.Equals("DOCTOR", StringComparison.OrdinalIgnoreCase)).ToString();
            lblPatientCount.Text = allUsers.Count(u => u.Role.Equals("PATIENT", StringComparison.OrdinalIgnoreCase)).ToString();
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            BindUserGrid();
        }

        protected void btnOpenCreateModal_Click(object sender, EventArgs e)
        {
            txtNewName.Text = "";
            txtNewEmail.Text = "";
            txtNewPhone.Text = "";
            txtNewPassword.Text = "";
            ddlNewRole.SelectedValue = "";
            pnlCreateUserModal.Visible = true;
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlCreateUserModal.Visible = false;
        }

        protected void btnCloseEditModal_Click(object sender, EventArgs e)
        {
            pnlEditUserModal.Visible = false;
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string name = txtNewName.Text.Trim();
                    string email = txtNewEmail.Text.Trim();
                    string role = ddlNewRole.SelectedValue;
                    string phone = !string.IsNullOrWhiteSpace(txtNewPhone.Text) ? txtNewPhone.Text.Trim() : "";
                    string password = !string.IsNullOrWhiteSpace(txtNewPassword.Text) ? txtNewPassword.Text.Trim() : "password123";
                    string passwordHash = PasswordHelper.HashPassword(password);

                    string insertQuery = @"
IF COLUMNPROPERTY(OBJECT_ID('Users'), 'Id', 'IsIdentity') = 1
BEGIN
    INSERT INTO Users (FullName, Email, PasswordHash, PhoneNumber, Role, IsActive, CreatedAt)
    VALUES (@Name, @Email, @Password, @Phone, @Role, 1, GETDATE());
END
ELSE
BEGIN
    DECLARE @NextId INT = ISNULL((SELECT MAX(Id) FROM Users), 0) + 1;
    INSERT INTO Users (Id, FullName, Email, PasswordHash, PhoneNumber, Role, IsActive, CreatedAt)
    VALUES (@NextId, @Name, @Email, @Password, @Phone, @Role, 1, GETDATE());
END";

                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Name", name),
                        new SqlParameter("@Email", email),
                        new SqlParameter("@Password", passwordHash),
                        new SqlParameter("@Phone", phone),
                        new SqlParameter("@Role", role)
                    };

                    int rows = DBHelper.ExecuteNonQuery(insertQuery, parameters);

                    if (rows > 0)
                    {
                        pnlCreateUserModal.Visible = false;
                        lblMessage.Text = "New user <strong>" + Server.HtmlEncode(name) + "</strong> added to database successfully.";
                        lblMessage.CssClass = "alert-success";
                        lblMessage.Visible = true;
                        BindUserGrid();
                    }
                    else
                    {
                        lblMessage.Text = "Failed to create user. Please try again.";
                        lblMessage.CssClass = "alert-warning";
                        lblMessage.Visible = true;
                    }
                }
                catch (SqlException sqlEx)
                {
                    lblMessage.Text = (sqlEx.Number == 2627 || sqlEx.Number == 2601)
                        ? "This email address is already registered."
                        : "Database Error: " + Server.HtmlEncode(sqlEx.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + Server.HtmlEncode(ex.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
            }
        }

        protected void btnUpdateUser_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    int userId = Convert.ToInt32(hfEditUserId.Value);
                    string name = txtEditName.Text.Trim();
                    string email = txtEditEmail.Text.Trim();
                    string phone = txtEditPhone.Text.Trim();
                    string role = ddlEditRole.SelectedValue;
                    bool isActive = ddlEditStatus.SelectedValue == "Active";

                    string updateQuery = @"
UPDATE Users 
SET FullName = @Name, Email = @Email, PhoneNumber = @Phone, Role = @Role, IsActive = @IsActive 
WHERE Id = @UserId";

                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Name", name),
                        new SqlParameter("@Email", email),
                        new SqlParameter("@Phone", phone),
                        new SqlParameter("@Role", role),
                        new SqlParameter("@IsActive", isActive),
                        new SqlParameter("@UserId", userId)
                    };

                    int rows = DBHelper.ExecuteNonQuery(updateQuery, parameters);

                    if (rows > 0)
                    {
                        pnlEditUserModal.Visible = false;
                        lblMessage.Text = "User <strong>" + Server.HtmlEncode(name) + "</strong> details updated and reflected in database successfully.";
                        lblMessage.CssClass = "alert-success";
                        lblMessage.Visible = true;
                        BindUserGrid();
                    }
                    else
                    {
                        lblMessage.Text = "User update failed. Record may not exist.";
                        lblMessage.CssClass = "alert-warning";
                        lblMessage.Visible = true;
                    }
                }
                catch (SqlException sqlEx)
                {
                    lblMessage.Text = (sqlEx.Number == 2627 || sqlEx.Number == 2601)
                        ? "This email address is already used by another account."
                        : "Database Error: " + Server.HtmlEncode(sqlEx.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + Server.HtmlEncode(ex.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
            }
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditUser")
            {
                try
                {
                    string query = "SELECT Id, FullName, Email, PhoneNumber, Role, IsActive FROM Users WHERE Id = @UserId";
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserId", userId)
                    };

                    DataTable dt = DBHelper.ExecuteReader(query, parameters);
                    if (dt.Rows.Count > 0)
                    {
                        DataRow row = dt.Rows[0];
                        hfEditUserId.Value = userId.ToString();
                        txtEditName.Text = row["FullName"] != DBNull.Value ? row["FullName"].ToString() : "";
                        txtEditEmail.Text = row["Email"] != DBNull.Value ? row["Email"].ToString() : "";
                        txtEditPhone.Text = row["PhoneNumber"] != DBNull.Value ? row["PhoneNumber"].ToString() : "";

                        string role = row["Role"] != DBNull.Value ? row["Role"].ToString().ToUpper().Trim() : "PATIENT";
                        if (ddlEditRole.Items.FindByValue(role) != null)
                        {
                            ddlEditRole.SelectedValue = role;
                        }

                        bool isActive = row["IsActive"] != DBNull.Value && Convert.ToBoolean(row["IsActive"]);
                        ddlEditStatus.SelectedValue = isActive ? "Active" : "Suspended";

                        pnlEditUserModal.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Error loading user details: " + Server.HtmlEncode(ex.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
            }
            else if (e.CommandName == "ToggleStatus")
            {
                try
                {
                    string toggleQuery = "UPDATE Users SET IsActive = CASE WHEN IsActive = 1 THEN 0 ELSE 1 END WHERE Id = @UserId";
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserId", userId)
                    };

                    int rows = DBHelper.ExecuteNonQuery(toggleQuery, parameters);
                    if (rows > 0)
                    {
                        lblMessage.Text = "User ID #" + userId + " account status toggled in database successfully.";
                        lblMessage.CssClass = "alert-info";
                        lblMessage.Visible = true;
                        BindUserGrid();
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + Server.HtmlEncode(ex.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteUser")
            {
                try
                {
                    string deleteQuery = @"
DELETE FROM DoseLogs WHERE UserID = @UserId;
DELETE FROM FamilyMembers WHERE UserID = @UserId;
DELETE FROM AdminProfiles WHERE UserID = @UserId;
DELETE FROM ClinicAppointments WHERE UserID = @UserId;
DELETE FROM HealthRecords WHERE UserID = @UserId;
DELETE FROM MedicineReminders WHERE UserID = @UserId;
DELETE FROM MedicineScans WHERE UserID = @UserId;
DELETE FROM ReportScans WHERE UserID = @UserId;
DELETE FROM HealthAnalytics WHERE UserID = @UserId;
DELETE FROM PatientProfiles WHERE UserID = @UserId;
DELETE FROM PasswordResets WHERE UserID = @UserId;
DELETE FROM Users WHERE Id = @UserId;";

                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserId", userId)
                    };

                    int rows = DBHelper.ExecuteNonQuery(deleteQuery, parameters);
                    if (rows > 0)
                    {
                        lblMessage.Text = "User ID #" + userId + " permanently deleted from database.";
                        lblMessage.CssClass = "alert-warning";
                        lblMessage.Visible = true;
                        BindUserGrid();
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + Server.HtmlEncode(ex.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
            }
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            var list = FetchUsersFromDatabase();
            if (list == null || list.Count == 0)
            {
                lblMessage.Text = "No user records available to export.";
                lblMessage.CssClass = "alert-warning";
                lblMessage.Visible = true;
                return;
            }

            try
            {
                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader("content-disposition", "attachment;filename=MedicineAssist_Users_Export.csv");
                Response.Charset = "utf-8";
                Response.ContentType = "text/csv";

                System.Text.StringBuilder sb = new System.Text.StringBuilder();
                sb.AppendLine("ID,FullName,Email,PhoneNumber,Role,Status,Verification,JoinedDate");

                foreach (var u in list)
                {
                    sb.AppendLine(string.Format("\"{0}\",\"{1}\",\"{2}\",\"{3}\",\"{4}\",\"{5}\",\"{6}\",\"{7}\"",
                        u.UserID,
                        (u.Name ?? string.Empty).Replace("\"", "\"\""),
                        (u.Email ?? string.Empty).Replace("\"", "\"\""),
                        (u.Phone ?? string.Empty).Replace("\"", "\"\""),
                        u.Role,
                        u.Status,
                        u.Verification,
                        u.JoinedDate));
                }

                Response.Output.Write(sb.ToString());
                Response.Flush();
                Response.End();
            }
            catch (System.Threading.ThreadAbortException)
            {
                // Normal response termination
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Export Error: " + Server.HtmlEncode(ex.Message);
                lblMessage.CssClass = "alert-warning";
                lblMessage.Visible = true;
            }
        }

        protected void btnViewQueue_Click(object sender, EventArgs e)
        {
            BindUserGrid();
            lblMessage.Text = "Database telemetry and user records refreshed successfully.";
            lblMessage.CssClass = "alert-info";
            lblMessage.Visible = true;
        }

        // UI Styling Helper Methods
        public string GetRoleBadgeClass(string role)
        {
            switch (role.ToUpper())
            {
                case "DOCTOR": return "badge-doctor";
                case "PATIENT": return "badge-patient";
                case "ADMIN": return "badge-admin";
                default: return "badge-patient";
            }
        }

        public string GetStatusDotClass(string status)
        {
            switch (status.ToLower())
            {
                case "active": return "dot-active";
                case "pending": return "dot-pending";
                case "suspended": return "dot-suspended";
                default: return "dot-pending";
            }
        }

        public string GetVerifyBadgeClass(string verification)
        {
            switch (verification.ToLower())
            {
                case "verified": return "verify-verified";
                case "pending": return "verify-pending";
                case "revoked": return "verify-revoked";
                default: return "verify-pending";
            }
        }
    }
}
