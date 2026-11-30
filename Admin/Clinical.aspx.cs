using System;
using System.Data;
using System.Collections.Generic;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Admin
{
    public partial class Clinical : AdminBasePage
    {
        public class AnalysisLogItem
        {
            public string Timestamp { get; set; }
            public string PatientID { get; set; }
            public string Specialty { get; set; }
            public string AISuggestion { get; set; }
            public string GroundTruth { get; set; }
            public string Confidence { get; set; }
            public string Status { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindLogs();
            }
        }

        private void BindLogs()
        {
            var logs = new List<AnalysisLogItem>();

            try
            {
                string query = @"SELECT TOP 15 ScanDate, UserID, ItemName, Category, SummaryText
                                 FROM (
                                     SELECT r.ScanDate, r.UserID, r.ReportName AS ItemName, ISNULL(r.ReportType, 'Lab Report') AS Category,
                                            ISNULL(r.ExtractedMetrics, 'Extracted Report Text') AS SummaryText
                                     FROM ReportScans r
                                     UNION ALL
                                     SELECT m.ScanDate, m.UserID, ISNULL(m.MedicineName, 'Medicine Scan') AS ItemName, 'Pharmacy OCR' AS Category,
                                            ISNULL(m.DosageInstruction, 'Dosage Analyzed') AS SummaryText
                                     FROM MedicineScans m
                                 ) AS Combined
                                 ORDER BY ScanDate DESC";
                DataTable dt = MedicineAssistAI.Data.DBHelper.ExecuteReader(query, null);
                foreach (DataRow row in dt.Rows)
                {
                    DateTime dtScan = Convert.ToDateTime(row["ScanDate"]);
                    int uId = Convert.ToInt32(row["UserID"]);
                    string itemName = row["ItemName"].ToString();
                    string summary = row["SummaryText"].ToString().Replace("\r", " ").Replace("\n", " ").Trim();
                    if (summary.Length > 36) summary = summary.Substring(0, 33) + "...";

                    logs.Add(new AnalysisLogItem
                    {
                        Timestamp = dtScan.ToString("dd MMM HH:mm"),
                        PatientID = "#PX-" + uId.ToString("D4"),
                        Specialty = row["Category"].ToString(),
                        AISuggestion = itemName,
                        GroundTruth = string.IsNullOrWhiteSpace(summary) ? "OCR Recorded" : summary,
                        Confidence = "OCR Local",
                        Status = "Matched"
                    });
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Could not load clinical scan logs: " + Server.HtmlEncode(ex.Message);
                lblMessage.CssClass = "alert-warning";
                lblMessage.Visible = true;
            }

            rptLogs.DataSource = logs;
            rptLogs.DataBind();
            lblLogsCount.Text = logs.Count == 0
                ? "No OCR medicine or lab report scans recorded yet."
                : string.Format("Showing {0} latest database scan {1}", logs.Count, logs.Count == 1 ? "record" : "records");
        }

        protected void btnViewReport_Click(object sender, EventArgs e)
        {
            try
            {
                DataTable dt = MedicineAssistAI.Data.DBHelper.ExecuteReader(
                    @"SELECT 'LabReport' AS ScanKind, ReportID AS ID, UserID, ReportName AS Title, ISNULL(ReportType, 'Diagnostic') AS Category, ScanDate
                      FROM ReportScans
                      UNION ALL
                      SELECT 'Medicine' AS ScanKind, ScanID AS ID, UserID, ISNULL(MedicineName, 'Unknown') AS Title, 'Pharmacy OCR' AS Category, ScanDate
                      FROM MedicineScans
                      ORDER BY ScanDate DESC", null);

                Response.Clear();
                Response.Buffer = true;
                Response.AddHeader("content-disposition", "attachment;filename=Clinical_Scan_Audit_Report.csv");
                Response.Charset = "utf-8";
                Response.ContentType = "text/csv";

                var sb = new System.Text.StringBuilder();
                sb.AppendLine("ScanKind,ID,UserID,Title,Category,ScanDate");
                foreach (DataRow r in dt.Rows)
                {
                    sb.AppendLine(string.Format("\"{0}\",{1},{2},\"{3}\",\"{4}\",\"{5}\"",
                        r["ScanKind"],
                        r["ID"],
                        r["UserID"],
                        r["Title"].ToString().Replace("\"", "\"\""),
                        r["Category"].ToString().Replace("\"", "\"\""),
                        Convert.ToDateTime(r["ScanDate"]).ToString("yyyy-MM-dd HH:mm:ss")));
                }

                Response.Output.Write(sb.ToString());
                Response.Flush();
                Response.End();
            }
            catch (System.Threading.ThreadAbortException)
            {
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Report Export Error: " + Server.HtmlEncode(ex.Message);
                lblMessage.CssClass = "alert-warning";
                lblMessage.Visible = true;
            }
        }

        public string GetConfidenceBadgeClass(string confidence)
        {
            double val;
            if (double.TryParse(confidence.Replace("%", ""), out val))
            {
                if (val < 90) return "conf-badge-warning";
            }
            return "conf-badge-success";
        }

        public string GetStatusBadgeClass(string status)
        {
            if (status.Equals("Matched", StringComparison.OrdinalIgnoreCase))
                return "status-pill-matched";
            return "status-pill-review";
        }
    }
}
