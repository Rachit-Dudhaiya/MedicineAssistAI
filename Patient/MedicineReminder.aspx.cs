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
        public string AlertSubtext { get; set; }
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
                        DurationText = duration,
                        AlertSubtext = (row["EndDate"] != DBNull.Value)
                            ? "Ends " + Convert.ToDateTime(row["EndDate"]).ToString("MMM dd, yyyy")
                            : ((row["ReminderTime"] != DBNull.Value ? row["ReminderTime"].ToString() : "Scheduled") + " • " + row["Frequency"].ToString())
                    };
                    reminderList.Add(item);
                }

                gvReminders.DataSource = reminderList;
                gvReminders.DataBind();

                // Bind active schedule alerts (top 3 reminders)
                var alertList = reminderList.GetRange(0, Math.Min(3, reminderList.Count));
                rptRefillAlerts.DataSource = alertList;
                rptRefillAlerts.DataBind();
                lblNoAlerts.Visible = alertList.Count == 0;

                LoadAdherenceSummary(GetCurrentUserID());
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Failed to load schedule: " + ex.Message;
            }
        }

        private void LoadAdherenceSummary(int userId)
        {
            try
            {
                object totalObj = DBHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM DoseLogs WHERE UserID = @UserID AND TakenAt >= DATEADD(day, -7, GETDATE())",
                    new SqlParameter("@UserID", userId));
                object takenObj = DBHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM DoseLogs WHERE UserID = @UserID AND Status = 'Taken' AND TakenAt >= DATEADD(day, -7, GETDATE())",
                    new SqlParameter("@UserID", userId));

                int total = (totalObj != null && totalObj != DBNull.Value) ? Convert.ToInt32(totalObj) : 0;
                int taken = (takenObj != null && takenObj != DBNull.Value) ? Convert.ToInt32(takenObj) : 0;
                int pct = total == 0 ? 0 : (int)Math.Round(taken * 100.0 / total);

                lblAdherencePct.Text = pct + "%";
                adherenceBar.Style["width"] = pct + "%";
                lblAdherenceState.Text = total == 0 ? "no logs yet" : (pct >= 80 ? "on track" : "needs focus");

                object daysObj = DBHelper.ExecuteScalar(
                    "SELECT COUNT(DISTINCT CAST(TakenAt AS DATE)) FROM DoseLogs WHERE UserID = @UserID AND Status = 'Taken' AND TakenAt >= DATEADD(day, -30, GETDATE())",
                    new SqlParameter("@UserID", userId));
                int activeDays = (daysObj != null && daysObj != DBNull.Value) ? Convert.ToInt32(daysObj) : 0;
                lblStreakInfo.Text = activeDays > 0
                    ? activeDays + (activeDays == 1 ? " Active Day (30d)" : " Active Days (30d)")
                    : "Log doses on Dashboard to track";
            }
            catch
            {
                lblAdherencePct.Text = "0%";
                adherenceBar.Style["width"] = "0%";
                lblAdherenceState.Text = "unavailable";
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
                string deleteQuery = "DELETE FROM MedicineReminders WHERE ReminderID = @Id AND UserID = @UserID";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Id", reminderId),
                    new SqlParameter("@UserID", GetCurrentUserID())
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
