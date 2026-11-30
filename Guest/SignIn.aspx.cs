using System;
using System.Data;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Guest
{
    public partial class SignIn : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Only redirect on initial GET, never on POST (form submission)
            if (!IsPostBack)
            {
                // If user is already logged in, refresh role directly from database and redirect to matching dashboard
                if (Session["UserID"] != null)
                {
                    int userId;
                    if (int.TryParse(Session["UserID"].ToString(), out userId))
                    {
                        try
                        {
                            object dbRole = DBHelper.ExecuteScalar("SELECT Role FROM Users WHERE Id = @Id OR UserID = @Id", new SqlParameter("@Id", userId));
                            if (dbRole != null && dbRole != DBNull.Value)
                            {
                                Session["Role"] = dbRole.ToString().Trim();
                            }
                        }
                        catch { }
                    }

                    RedirectUserBasedOnRole((Session["Role"] != null ? Session["Role"].ToString() : ""));
                }
            }
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string inputEmail = (txtEmail.Text != null ? txtEmail.Text.Trim() : "");
                    string inputPass = (txtPassword.Text != null ? txtPassword.Text.Trim() : "");

                    // =========================================================================
                    // OOP ARCHITECTURE: Domain Model + Repository + Polymorphism Implementation
                    // =========================================================================
                    var userRepo = new MedicineAssistAI.Services.Repositories.UserRepository();
                    MedicineAssistAI.Models.Users.UserBase userModel = userRepo.GetByEmail(inputEmail);

                    if (userModel != null && userModel.VerifyPassword(inputPass))
                    {
                        if (!string.Equals(userModel.Role, "Admin", StringComparison.OrdinalIgnoreCase) && IsLockdownEnabled())
                        {
                            lblMessage.Text = "System is currently in maintenance lockdown mode. Only administrators may sign in.";
                            return;
                        }

                        Session["UserID"] = userModel.Id.ToString();
                        Session["Role"] = userModel.Role;
                        Session["UserName"] = userModel.FullName;

                        string targetUrl = userModel.GetDashboardUrl();
                        Response.Redirect(targetUrl);
                        return;
                    }

                    // Fallback direct query for schema compatibility
                    string query = "SELECT TOP 1 * FROM Users WHERE LOWER(Email) = LOWER(@Email)";
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Email", inputEmail)
                    };

                    DataTable dt = DBHelper.ExecuteReader(query, parameters);

                    if (dt != null && dt.Rows.Count > 0)
                    {
                        DataRow row = dt.Rows[0];

                        string dbPass = "";
                        if (dt.Columns.Contains("PasswordHash") && row["PasswordHash"] != DBNull.Value)
                            dbPass = row["PasswordHash"].ToString().Trim();

                        string role = "Patient";
                        if (dt.Columns.Contains("Role") && row["Role"] != DBNull.Value)
                            role = row["Role"].ToString().Trim();

                        string name = "User";
                        if (dt.Columns.Contains("FullName") && row["FullName"] != DBNull.Value)
                            name = row["FullName"].ToString().Trim();
                        else if (dt.Columns.Contains("Name") && row["Name"] != DBNull.Value)
                            name = row["Name"].ToString().Trim();

                        string userId = "1";
                        if (dt.Columns.Contains("Id") && row["Id"] != DBNull.Value)
                            userId = row["Id"].ToString();
                        else if (dt.Columns.Contains("UserID") && row["UserID"] != DBNull.Value)
                            userId = row["UserID"].ToString();

                        if (MedicineAssistAI.Helpers.PasswordHelper.VerifyPassword(dbPass, inputPass))
                        {
                            if (!string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase) && IsLockdownEnabled())
                            {
                                lblMessage.Text = "System is currently in maintenance lockdown mode. Only administrators may sign in.";
                                return;
                            }

                            Session["UserID"] = userId;
                            Session["Role"] = role;
                            Session["UserName"] = name;

                            RedirectUserBasedOnRole(role);
                            return;
                        }
                    }

                    lblMessage.Text = "Invalid email or password. Please try again.";
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + ex.Message;
                }
            }
        }

        private bool IsLockdownEnabled()
        {
            try
            {
                object val = DBHelper.ExecuteScalar("SELECT SettingValue FROM SystemSettings WHERE SettingKey = 'EmergencyLockdown'");
                return val != null && string.Equals(val.ToString().Trim(), "1", StringComparison.Ordinal);
            }
            catch
            {
                return false;
            }
        }
        
        private void RedirectUserBasedOnRole(string role)
        {
            if (string.Equals(role != null ? role.Trim() : "", "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Admin/Dashboard.aspx");
            }
            else
            {
                // Default to Patient dashboard
                Response.Redirect("~/Patient/Dashboard.aspx");
            }
        }
    }
}


