using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    // Inheriting from BasePage ensures the user is logged in.
    // Every section below reads live data for the logged-in user (WHERE UserID = ...),
    // and every button writes back to the database then reloads the dashboard.
    public partial class Dashboard : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboard();
            }
        }

        private void LoadDashboard()
        {
            int userId = GetCurrentUserID();
            try
            {
                // 1. Greeting + name from login session
                lblUserName.Text = Server.HtmlEncode(GetCurrentUserName());
                int hour = DateTime.Now.Hour;
                lblGreeting.Text = hour < 12 ? "Good Morning" : (hour < 17 ? "Good Afternoon" : "Good Evening");

                // 2. Live counts for this user
                int meds = GetCount("SELECT COUNT(*) FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1", userId);
                int scans = GetCount("SELECT COUNT(*) FROM MedicineScans WHERE UserID = @UserID", userId);
                int reports = GetCount("SELECT COUNT(*) FROM ReportScans WHERE UserID = @UserID", userId);
                lblStatMeds.Text = meds.ToString();
                lblStatScans.Text = scans.ToString();
                lblStatReports.Text = reports.ToString();
                lblHeroSub.Text = string.Format("You have {0} active reminder{1}, {2} medicine scan{3} and {4} report{5} stored in your account.",
                    meds, meds == 1 ? "" : "s", scans, scans == 1 ? "" : "s", reports, reports == 1 ? "" : "s");

                // 3. Upcoming medicines (top 5 active reminders)
                DataTable dtRem = DBHelper.ExecuteReader(
                    "SELECT TOP 5 ReminderID, MedicineName, ReminderTime, Dosage FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1 ORDER BY ReminderTime ASC",
                    new SqlParameter("@UserID", userId));
                rptUpcoming.DataSource = dtRem;
                rptUpcoming.DataBind();
                lblNoMeds.Visible = dtRem.Rows.Count == 0;

                // 4. Insight cards from latest scan + latest report
                DataTable dtScan = DBHelper.ExecuteReader(
                    "SELECT TOP 1 MedicineName, ScanDate FROM MedicineScans WHERE UserID = @UserID ORDER BY ScanDate DESC",
                    new SqlParameter("@UserID", userId));
                if (dtScan.Rows.Count > 0)
                {
                    lblInsight1Title.Text = "Latest Medicine Scan";
                    lblInsight1Body.Text = Safe(dtScan.Rows[0]["MedicineName"]) + " scanned on "
                        + FormatDate(dtScan.Rows[0]["ScanDate"]) + ". Full OCR text is saved with the scan.";
                }
                else
                {
                    lblInsight1Title.Text = "No Medicine Scans Yet";
                    lblInsight1Body.Text = "Upload your first medicine photo from the Scan Medicine page — it will appear here.";
                }

                DataTable dtRep = DBHelper.ExecuteReader(
                    "SELECT TOP 1 ReportName, ScanDate FROM ReportScans WHERE UserID = @UserID ORDER BY ScanDate DESC",
                    new SqlParameter("@UserID", userId));
                if (dtRep.Rows.Count > 0)
                {
                    lblInsight2Title.Text = "Latest Report Scan";
                    lblInsight2Body.Text = Safe(dtRep.Rows[0]["ReportName"]) + " scanned on "
                        + FormatDate(dtRep.Rows[0]["ScanDate"]) + ". Extracted values are saved with the report.";
                }
                else
                {
                    lblInsight2Title.Text = "No Report Scans Yet";
                    lblInsight2Body.Text = "Scan your first lab report from the Report Scanner page — it will appear here.";
                }

                // 5. Recent reports (top 4)
                DataTable dtReports = DBHelper.ExecuteReader(
                    "SELECT TOP 4 ReportName, ScanDate FROM ReportScans WHERE UserID = @UserID ORDER BY ScanDate DESC",
                    new SqlParameter("@UserID", userId));
                rptReports.DataSource = dtReports;
                rptReports.DataBind();
                lblNoReports.Visible = dtReports.Rows.Count == 0;

                // 6. Today's timeline (reminders + today's dose logs)
                BuildTimeline(userId);

                // 7. Health score from last-7-day dose adherence
                int total = GetCount("SELECT COUNT(*) FROM DoseLogs WHERE UserID = @UserID AND TakenAt >= DATEADD(day, -7, GETDATE())", userId);
                int taken = GetCount("SELECT COUNT(*) FROM DoseLogs WHERE UserID = @UserID AND Status = 'Taken' AND TakenAt >= DATEADD(day, -7, GETDATE())", userId);
                int score = total == 0 ? 70 : (int)Math.Round(taken * 100.0 / total);
                lblHealthScore.Text = score.ToString();
                scoreBar.Attributes["stroke-dashoffset"] = ((int)(314 * (1 - score / 100.0))).ToString();
                lblScoreSub.Text = score >= 85 ? "Excellent! Your dose adherence this week is strong."
                    : score >= 60 ? "Good — confirm each dose on time to raise your score."
                    : "Needs attention — take and confirm doses daily to improve.";
            }
            catch (Exception ex)
            {
                lblDashMessage.CssClass = "dash-error";
                lblDashMessage.Text = "Could not load dashboard data: " + ex.Message;
            }
        }

        private void BuildTimeline(int userId)
        {
            DataTable dt = DBHelper.ExecuteReader(
                "SELECT ReminderID, MedicineName, ReminderTime, Dosage FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1 ORDER BY ReminderTime ASC",
                new SqlParameter("@UserID", userId));

            DataTable tl = new DataTable();
            tl.Columns.Add("DotClass", typeof(string));
            tl.Columns.Add("DotInner", typeof(string));
            tl.Columns.Add("TimeLabel", typeof(string));
            tl.Columns.Add("MedName", typeof(string));
            tl.Columns.Add("NoteText", typeof(string));
            tl.Columns.Add("BoxClass", typeof(string));
            tl.Columns.Add("ShowConfirm", typeof(bool));
            tl.Columns.Add("ReminderID", typeof(int));

            foreach (DataRow row in dt.Rows)
            {
                int rid = row["ReminderID"] != DBNull.Value ? Convert.ToInt32(row["ReminderID"]) : 0;
                string medName = Safe(row["MedicineName"]);
                string dosage = Safe(row["Dosage"]);
                string time = Safe(row["ReminderTime"]);

                object st = DBHelper.ExecuteScalar(
                    "SELECT TOP 1 Status FROM DoseLogs WHERE UserID = @UserID AND ReminderID = @RID AND CAST(TakenAt AS DATE) = CAST(GETDATE() AS DATE) ORDER BY TakenAt DESC",
                    new SqlParameter("@UserID", userId), new SqlParameter("@RID", rid));
                object takenAt = DBHelper.ExecuteScalar(
                    "SELECT TOP 1 TakenAt FROM DoseLogs WHERE UserID = @UserID AND ReminderID = @RID AND CAST(TakenAt AS DATE) = CAST(GETDATE() AS DATE) ORDER BY TakenAt DESC",
                    new SqlParameter("@UserID", userId), new SqlParameter("@RID", rid));

                string status = (st == null || st == DBNull.Value) ? "Pending" : st.ToString();
                DataRow t = tl.NewRow();
                t["TimeLabel"] = string.IsNullOrWhiteSpace(time) ? "Scheduled" : time;
                t["MedName"] = string.IsNullOrWhiteSpace(dosage) ? medName : medName + " — " + dosage;
                t["ReminderID"] = rid;

                if (status == "Taken")
                {
                    t["DotClass"] = "timeline-dot checked";
                    t["DotInner"] = "<span class='material-symbols-outlined' style='font-size:12px;'>check</span>";
                    t["BoxClass"] = "timeline-box-passive";
                    t["NoteText"] = "Taken" + (takenAt != null && takenAt != DBNull.Value ? " at " + Convert.ToDateTime(takenAt).ToString("hh:mm tt") : " today");
                    t["ShowConfirm"] = false;
                }
                else if (status == "Skipped")
                {
                    t["DotClass"] = "timeline-dot";
                    t["DotInner"] = string.Empty;
                    t["BoxClass"] = "timeline-box-passive";
                    t["NoteText"] = "Skipped today — tap Take Now above to log it late.";
                    t["ShowConfirm"] = false;
                }
                else
                {
                    t["DotClass"] = "timeline-dot active";
                    t["DotInner"] = string.Empty;
                    t["BoxClass"] = "timeline-box-active";
                    t["NoteText"] = string.IsNullOrWhiteSpace(dosage) ? "Due — tap below to confirm intake." : dosage + " — tap below to confirm intake.";
                    t["ShowConfirm"] = true;
                }
                tl.Rows.Add(t);
            }

            rptTimeline.DataSource = tl;
            rptTimeline.DataBind();
            lblNoTimeline.Visible = tl.Rows.Count == 0;
        }

        // Take Now / Skip on Upcoming list, Confirm Intake on Timeline — all save to DoseLogs.
        protected void rptUpcoming_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int rid;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out rid)) return;
            LogDose(rid, e.CommandName == "Take" ? "Taken" : "Skipped");
            LoadDashboard();
        }

        protected void rptTimeline_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int rid;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out rid)) return;
            LogDose(rid, "Taken");
            LoadDashboard();
        }

        private void LogDose(int reminderId, string status)
        {
            try
            {
                int userId = GetCurrentUserID();
                object name = DBHelper.ExecuteScalar(
                    "SELECT MedicineName FROM MedicineReminders WHERE ReminderID = @RID AND UserID = @UserID",
                    new SqlParameter("@RID", reminderId), new SqlParameter("@UserID", userId));
                if (name == null || name == DBNull.Value) return;

                DBHelper.ExecuteNonQuery(
                    "INSERT INTO DoseLogs (UserID, ReminderID, MedicineName, Status, TakenAt) VALUES (@UserID, @RID, @Name, @Status, GETDATE())",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@RID", reminderId),
                    new SqlParameter("@Name", name.ToString()),
                    new SqlParameter("@Status", status));

                lblDashMessage.CssClass = "dash-success";
                lblDashMessage.Text = status == "Taken"
                    ? name.ToString() + " marked as taken and saved to database."
                    : name.ToString() + " marked as skipped and saved to database.";
            }
            catch (Exception ex)
            {
                lblDashMessage.CssClass = "dash-error";
                lblDashMessage.Text = "Could not save dose: " + ex.Message;
            }
        }

        private int GetCount(string sql, int userId)
        {
            object o = DBHelper.ExecuteScalar(sql, new SqlParameter("@UserID", userId));
            if (o == null || o == DBNull.Value) return 0;
            return Convert.ToInt32(o);
        }

        private string Safe(object o)
        {
            if (o == null || o == DBNull.Value) return string.Empty;
            return o.ToString();
        }

        private string FormatDate(object o)
        {
            if (o == null || o == DBNull.Value) return string.Empty;
            DateTime d;
            if (DateTime.TryParse(o.ToString(), out d)) return d.ToString("dd MMM yyyy");
            return o.ToString();
        }
    }
}
