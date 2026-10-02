using System;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Guest
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnCheckEmail_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string query = "SELECT COUNT(1) FROM Users WHERE Email = @Email";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Email", txtEmail.Text.Trim())
                    };

                    // ExecuteScalar returns the first column of the first row
                    object result = DBHelper.ExecuteScalar(query, parameters);
                    int count = Convert.ToInt32(result);

                    if (count > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "A password reset link has been sent to your email address.";
                        
                        // In a production application, you would generate a unique reset token here
                        // and send it via an SMTP Email client.
                    }
                    else
                    {
                        lblMessage.CssClass = "error";
                        lblMessage.Text = "We could not find an account associated with that email address.";
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.CssClass = "error";
                    lblMessage.Text = "Database Error: " + ex.Message;
                }
            }
        }
    }
}

