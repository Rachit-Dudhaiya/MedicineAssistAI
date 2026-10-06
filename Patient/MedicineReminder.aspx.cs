using System;
using System.Data;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;
using System.Data.SqlClient;

namespace MedicineAssistAI.Patient
{
    public partial class MedicineReminder : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadReminders();
            }
        }

        private void LoadReminders()
        {
            if (Session["UserID"] == null) return;
            try
            {
                string query = "SELECT MedicineName, ReminderTime, Dosage FROM MedicineReminders WHERE UserID = @UserID ORDER BY ReminderTime ASC";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@UserID", Session["UserID"].ToString())
                };

                DataTable dt = DBHelper.ExecuteReader(query, parameters);
                gvReminders.DataSource = dt;
                gvReminders.DataBind();
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Failed to load schedule: " + ex.Message;
            }
        }

        protected void btnAddReminder_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string query = "INSERT INTO MedicineReminders (UserID, MedicineName, ReminderTime, Dosage) VALUES (@UserID, @Medicine, @Time, @Dosage)";
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserID", Session["UserID"].ToString()),
                        new SqlParameter("@Medicine", txtMedicine.Text.Trim()),
                        new SqlParameter("@Time", txtTime.Text),
                        new SqlParameter("@Dosage", txtDosage.Text.Trim())
                    };

                    int rowsAffected = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rowsAffected > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Reminder saved successfully.";
                        
                        txtMedicine.Text = "";
                        txtTime.Text = "";
                        txtDosage.Text = "";
                        
                        LoadReminders();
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

