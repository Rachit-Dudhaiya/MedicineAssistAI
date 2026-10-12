using System;
using System.Data;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;
using System.Data.SqlClient;

namespace MedicineAssistAI.Patient
{
    // Inherits BasePage for Auth verification
    public partial class PatientProfile : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadUserProfile();
            }
        }

        private void LoadUserProfile()
        {
            if (Session["UserID"] == null) return;
            try
            {
                // Note: Assumes `Phone` column has been added to Users table
                string query = "SELECT FullName AS Name, Email, PhoneNumber AS Phone FROM Users WHERE Id = @UserID";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@UserID", Session["UserID"].ToString())
                };

                DataTable dt = DBHelper.ExecuteReader(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    txtName.Text = dt.Rows[0]["Name"].ToString();
                    txtEmail.Text = dt.Rows[0]["Email"].ToString();
                    
                    // Check if Phone column exists to avoid errors if Developer 2 hasn't added it yet
                    if (dt.Columns.Contains("Phone") && dt.Rows[0]["Phone"] != DBNull.Value)
                    {
                        txtPhone.Text = dt.Rows[0]["Phone"].ToString();
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Error loading profile: " + ex.Message;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string query = "UPDATE Users SET FullName = @Name, PhoneNumber = @Phone WHERE Id = @UserID";
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@Name", txtName.Text.Trim()),
                        new SqlParameter("@Phone", txtPhone.Text.Trim()),
                        new SqlParameter("@UserID", Session["UserID"].ToString())
                    };

                    int rowsAffected = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rowsAffected > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Profile updated successfully!";
                        
                        // Update session Name variable in case they changed it
                        Session["UserName"] = txtName.Text.Trim();
                    }
                    else
                    {
                        lblMessage.CssClass = "error";
                        lblMessage.Text = "Update failed. No changes were made.";
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.CssClass = "error";
                    lblMessage.Text = "Database Error: " + ex.Message;
                }
            }
        }

        public string GetPatientFullName()
        {
            if (Session["UserName"] != null && !string.IsNullOrWhiteSpace(Session["UserName"].ToString()))
            {
                return Session["UserName"].ToString();
            }
            return "Rachit Dudhaiya";
        }
    }
}


