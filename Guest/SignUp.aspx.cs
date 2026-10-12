using System;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Guest
{
    public partial class SignUp : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSignUp_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Parameterized Query to prevent SQL Injection
                    string query = @"
IF COLUMNPROPERTY(OBJECT_ID('Users'), 'Id', 'IsIdentity') = 1
BEGIN
    INSERT INTO Users (FullName, Email, PasswordHash, PhoneNumber, Role) 
    VALUES (@Name, @Email, @Password, '', 'Patient');
END
ELSE
BEGIN
    DECLARE @NextId INT = ISNULL((SELECT MAX(Id) FROM Users), 0) + 1;
    INSERT INTO Users (Id, FullName, Email, PasswordHash, PhoneNumber, Role) 
    VALUES (@NextId, @Name, @Email, @Password, '', 'Patient');
END";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Name", txtName.Text.Trim()),
                        new SqlParameter("@Email", txtEmail.Text.Trim()),
                        new SqlParameter("@Password", txtPassword.Text) // Note: In production, store a hashed password instead of plain text!
                    };

                    int rowsAffected = DBHelper.ExecuteNonQuery(query, parameters);
                    
                    if (rowsAffected > 0)
                    {
                        // Successfully registered, redirect to sign in
                        Response.Redirect("~/Guest/SignIn.aspx");
                    }
                    else
                    {
                        lblMessage.Text = "An error occurred while creating your account. Please try again.";
                    }
                }
                catch (Exception ex)
                {
                    // Handle duplicate email (MySQL error for UNIQUE constraint)
                    if (ex.Message.Contains("Duplicate entry"))
                    {
                        lblMessage.Text = "This email address is already registered.";
                    }
                    else
                    {
                        lblMessage.Text = "Database Error: " + ex.Message;
                    }
                }
            }
        }
    }
}


