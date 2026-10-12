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
            // If user is already logged in, redirect them to the dashboard
            if (Session["UserID"] != null)
            {
                RedirectUserBasedOnRole((Session["Role"] != null ? Session["Role"].ToString() : ""));
            }
        }

        protected void btnSignIn_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Use Parameterized query via DBHelper
                    string query = "SELECT Id AS UserID, Role, FullName AS Name FROM Users WHERE Email = @Email AND PasswordHash = @Password";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Email", txtEmail.Text.Trim()),
                        new SqlParameter("@Password", txtPassword.Text)
                    };

                    DataTable dt = DBHelper.ExecuteReader(query, parameters);

                    if (dt.Rows.Count > 0)
                    {
                        // Successfully authenticated
                        Session["UserID"] = dt.Rows[0]["UserID"].ToString();
                        Session["Role"] = dt.Rows[0]["Role"].ToString().Trim();
                        Session["UserName"] = dt.Rows[0]["Name"].ToString();

                        RedirectUserBasedOnRole(Session["Role"].ToString());
                    }
                    else
                    {
                        lblMessage.Text = "Invalid email or password. Please try again.";
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + ex.Message;
                }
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


