using System;
using System.Data;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;
using System.Data.SqlClient;
using System.Collections.Generic;
using System.Web.UI.WebControls;

namespace MedicineAssistAI.Patient
{
    public class MedicineReminderItem
    {
        public int ReminderID { get; set; }
        public string MedicineName { get; set; }
        public string ReminderTime { get; set; }
        public string Dosage { get; set; }
    }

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
                string query = "SELECT ReminderID, MedicineName, ReminderTime, Dosage FROM MedicineReminders WHERE UserID = @UserID ORDER BY ReminderTime ASC";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@UserID", Session["UserID"].ToString())
                };

                DataTable dt = DBHelper.ExecuteReader(query, parameters);
                var reminderList = new List<MedicineReminderItem>();

                foreach (DataRow row in dt.Rows)
                {
                    var item = new MedicineReminderItem
                    {
                        ReminderID = row["ReminderID"] != DBNull.Value ? Convert.ToInt32(row["ReminderID"]) : 0,
                        MedicineName = row["MedicineName"] != DBNull.Value ? row["MedicineName"].ToString() : string.Empty,
                        ReminderTime = row["ReminderTime"] != DBNull.Value ? row["ReminderTime"].ToString() : string.Empty,
                        Dosage = row["Dosage"] != DBNull.Value ? row["Dosage"].ToString() : string.Empty
                    };
                    reminderList.Add(item);
                }

                gvReminders.DataSource = reminderList;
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
                    string query = "INSERT INTO MedicineReminders (UserID, MedicineName, ReminderTime, Dosage, IsActive, CreatedAt) VALUES (@UserID, @Medicine, @Time, @Dosage, 1, GETDATE())";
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
                        lblMessage.Text = "Reminder saved successfully to database.";
                        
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

        protected void gvReminders_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int reminderId = Convert.ToInt32(gvReminders.DataKeys[e.RowIndex].Value);
                string deleteQuery = "DELETE FROM MedicineReminders WHERE ReminderID = @Id";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Id", reminderId)
                };

                int rowsAffected = DBHelper.ExecuteNonQuery(deleteQuery, parameters);
                if (rowsAffected > 0)
                {
                    lblMessage.CssClass = "success";
                    lblMessage.Text = "Reminder deleted successfully from database.";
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
