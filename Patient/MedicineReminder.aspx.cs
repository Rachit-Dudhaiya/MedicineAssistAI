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
        public string Frequency { get; set; }
        public string Instructions { get; set; }
        public string DurationText { get; set; }
    }

    public partial class MedicineReminder : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                EnsureColumnsExist();
                LoadReminders();
            }
        }

        private void EnsureColumnsExist()
        {
            try
            {
                DBHelper.ExecuteNonQuery(@"
                    IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[MedicineReminders]') AND name = 'StartDate')
                        ALTER TABLE [dbo].[MedicineReminders] ADD [StartDate] DATE NULL;
                    IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[MedicineReminders]') AND name = 'EndDate')
                        ALTER TABLE [dbo].[MedicineReminders] ADD [EndDate] DATE NULL;
                    IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[MedicineReminders]') AND name = 'Instructions')
                        ALTER TABLE [dbo].[MedicineReminders] ADD [Instructions] VARCHAR(100) NULL;");
            }
            catch { }
        }

        private void LoadReminders()
        {
            if (Session["UserID"] == null) return;
            try
            {
                string query = @"SELECT ReminderID, MedicineName, ReminderTime, Dosage, 
                                        ISNULL(Frequency, 'Daily') as Frequency, 
                                        ISNULL(Instructions, 'With food') as Instructions,
                                        StartDate, EndDate 
                                 FROM MedicineReminders 
                                 WHERE UserID = @UserID 
                                 ORDER BY ReminderTime ASC";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@UserID", Session["UserID"].ToString())
                };

                DataTable dt = DBHelper.ExecuteReader(query, parameters);
                var reminderList = new List<MedicineReminderItem>();

                foreach (DataRow row in dt.Rows)
                {
                    string start = row["StartDate"] != DBNull.Value ? Convert.ToDateTime(row["StartDate"]).ToString("MMM dd") : string.Empty;
                    string end = row["EndDate"] != DBNull.Value ? Convert.ToDateTime(row["EndDate"]).ToString("MMM dd, yyyy") : string.Empty;
                    string duration = !string.IsNullOrEmpty(start) && !string.IsNullOrEmpty(end) ? start + " - " + end : "Ongoing";

                    var item = new MedicineReminderItem
                    {
                        ReminderID = row["ReminderID"] != DBNull.Value ? Convert.ToInt32(row["ReminderID"]) : 0,
                        MedicineName = row["MedicineName"] != DBNull.Value ? row["MedicineName"].ToString() : string.Empty,
                        ReminderTime = row["ReminderTime"] != DBNull.Value ? row["ReminderTime"].ToString() : string.Empty,
                        Dosage = row["Dosage"] != DBNull.Value ? row["Dosage"].ToString() : string.Empty,
                        Frequency = row["Frequency"].ToString(),
                        Instructions = row["Instructions"].ToString(),
                        DurationText = duration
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
                    string medName = txtMedicine.Text.Trim();
                    string time = txtTime.Text.Trim();
                    string dosage = txtDosage.Text.Trim();
                    string freq = ddlFrequency.SelectedValue;
                    string inst = ddlInstructions.SelectedValue;
                    string start = txtStartDate.Text.Trim();
                    string end = txtEndDate.Text.Trim();

                    object startVal = string.IsNullOrWhiteSpace(start) ? (object)DBNull.Value : DateTime.Parse(start);
                    object endVal = string.IsNullOrWhiteSpace(end) ? (object)DBNull.Value : DateTime.Parse(end);

                    string query = @"INSERT INTO MedicineReminders 
                                     (UserID, MedicineName, ReminderTime, Dosage, Frequency, Instructions, StartDate, EndDate, IsActive, CreatedAt) 
                                     VALUES (@UserID, @Medicine, @Time, @Dosage, @Freq, @Inst, @StartDate, @EndDate, 1, GETDATE())";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserID", Session["UserID"].ToString()),
                        new SqlParameter("@Medicine", medName),
                        new SqlParameter("@Time", time),
                        new SqlParameter("@Dosage", dosage),
                        new SqlParameter("@Freq", freq),
                        new SqlParameter("@Inst", inst),
                        new SqlParameter("@StartDate", startVal),
                        new SqlParameter("@EndDate", endVal)
                    };

                    int rowsAffected = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rowsAffected > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Medication reminder for '" + medName + "' scheduled successfully!";
                        
                        txtMedicine.Text = "";
                        txtTime.Text = "";
                        txtDosage.Text = "";
                        txtStartDate.Text = "";
                        txtEndDate.Text = "";
                        
                        LoadReminders();

                        // Fire browser/system notification
                        string script = string.Format("if (typeof notifyReminder === 'function') {{ notifyReminder('{0}', '{1}'); }} showToast('Reminder set for {0} at {1}');", 
                            Server.HtmlEncode(medName), Server.HtmlEncode(time));
                        ClientScript.RegisterStartupScript(this.GetType(), "medNotification", script, true);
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

                int rows = DBHelper.ExecuteNonQuery(deleteQuery, parameters);
                if (rows > 0)
                {
                    lblMessage.CssClass = "success";
                    lblMessage.Text = "Reminder removed successfully.";
                    LoadReminders();
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Delete failed: " + ex.Message;
            }
        }
    }
}
