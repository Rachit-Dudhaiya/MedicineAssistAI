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
                    string phone = txtPhone.Text.Trim();
                    string subject = ddlSubject.SelectedValue;
                    string query = @"INSERT INTO ContactInquiries (Name, Email, PhoneNumber, Subject, Message, Status, CreatedAt) 
                                     VALUES (@Name, @Email, @Phone, @Subject, @Message, 'Pending', GETDATE())";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Name", txtName.Text.Trim()),
                        new SqlParameter("@Email", txtEmail.Text.Trim()),
                        new SqlParameter("@Phone", string.IsNullOrWhiteSpace(phone) ? (object)DBNull.Value : phone),
                        new SqlParameter("@Subject", string.IsNullOrWhiteSpace(subject) ? "General Inquiry" : subject),
                        new SqlParameter("@Message", txtMessage.Text.Trim())
                    };

                    int rowsAffected = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rowsAffected > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Thank you! Your message and contact details have been sent successfully.";
                        
                        // Clear form fields
                        txtName.Text = "";
                        txtEmail.Text = "";
                        txtPhone.Text = "";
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


