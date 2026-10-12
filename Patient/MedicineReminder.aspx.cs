using System;
using System.Data;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;
using System.Data.SqlClient;
using System.Collections;

namespace MedicineAssistAI.Patient
{
    public class MedicineReminderItem
    {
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
                string query = "SELECT MedicineName, ReminderTime, Dosage FROM MedicineReminders WHERE UserID = @UserID ORDER BY ReminderTime ASC";
                
                // Using ArrayList for query parameters
                ArrayList paramList = new ArrayList();
                paramList.Add(new SqlParameter("@UserID", Session["UserID"].ToString()));
                SqlParameter[] parameters = (SqlParameter[])paramList.ToArray(typeof(SqlParameter));

                DataTable dt = DBHelper.ExecuteReader(query, parameters);
                
                // Using ArrayList collection to store reminder items
                ArrayList reminderList = new ArrayList();
                foreach (DataRow row in dt.Rows)
                {
                    MedicineReminderItem item = new MedicineReminderItem
                    {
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
                    string query = "INSERT INTO MedicineReminders (UserID, MedicineName, ReminderTime, Dosage) VALUES (@UserID, @Medicine, @Time, @Dosage)";
                    
                    // Using ArrayList for insert query parameters
                    ArrayList paramList = new ArrayList();
                    paramList.Add(new SqlParameter("@UserID", Session["UserID"].ToString()));
                    paramList.Add(new SqlParameter("@Medicine", txtMedicine.Text.Trim()));
                    paramList.Add(new SqlParameter("@Time", txtTime.Text));
                    paramList.Add(new SqlParameter("@Dosage", txtDosage.Text.Trim()));

                    SqlParameter[] parameters = (SqlParameter[])paramList.ToArray(typeof(SqlParameter));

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

