using System;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;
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
                string rawPassword = txtPassword.Text != null ? txtPassword.Text.Trim() : string.Empty;
                if (rawPassword.Length < 6)
                {
                    lblMessage.Text = "Password must be at least 6 characters long.";
                    return;
                }

                try
                {
                    string passwordHash = PasswordHelper.HashPassword(rawPassword);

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
                        new SqlParameter("@Password", passwordHash)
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
                catch (SqlException sqlEx)
                {
                    // SQL Server unique constraint / duplicate key (2627 or 2601)
                    if (sqlEx.Number == 2627 || sqlEx.Number == 2601)
                    {
                        lblMessage.Text = "This email address is already registered.";
                    }
                    else
                    {
                        lblMessage.Text = "Database Error: " + sqlEx.Message;
                    }
                }
                catch (Exception ex)
                {
                    if (ex.Message.IndexOf("UNIQUE KEY", StringComparison.OrdinalIgnoreCase) >= 0 ||
                        ex.Message.IndexOf("duplicate key", StringComparison.OrdinalIgnoreCase) >= 0)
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


