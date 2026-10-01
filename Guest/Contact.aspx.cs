using System;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Guest
{
    public partial class Contact : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string query = "INSERT INTO ContactInquiries (Name, Email, Message, CreatedAt) VALUES (@Name, @Email, @Message, GETDATE())";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Name", txtName.Text.Trim()),
                        new SqlParameter("@Email", txtEmail.Text.Trim()),
                        new SqlParameter("@Message", txtMessage.Text.Trim())
                    };

                    int rowsAffected = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rowsAffected > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Thank you! Your message has been sent successfully.";
                        
                        // Clear form fields
                        txtName.Text = "";
                        txtEmail.Text = "";
                        txtMessage.Text = "";
                    }
                    else
                    {
                        lblMessage.CssClass = "error";
                        lblMessage.Text = "Failed to send message. Please try again later.";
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


