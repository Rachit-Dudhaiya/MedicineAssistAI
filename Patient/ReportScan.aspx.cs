using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    public partial class ReportScan : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                int userId = GetCurrentUserID();
                LoadRecentReports(userId);

                // Check if a specific report is requested via QueryString
                string reportIdStr = Request.QueryString["reportId"];
                int reportId;
                if (!string.IsNullOrEmpty(reportIdStr) && int.TryParse(reportIdStr, out reportId))
                {
                    LoadReportById(reportId, userId);
                }
                else
                {
                    // Show friendly onboarding guide by default
                    pnlAnalysisResult.Visible = false;
                    pnlEmptyGuide.Visible = true;
                    pnlScanAlert.Visible = false;
                }
            }
        }

        protected void cvFile_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (fileUploadReport.HasFile)
            {
                string ext = Path.GetExtension(fileUploadReport.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".pdf")
                {
                    args.IsValid = true;
                }
                else
                {
                    args.IsValid = false;
                }
            }
            else
            {
                args.IsValid = false;
            }
        }

        protected void btnScan_Click(object sender, EventArgs e)
        {
            if (Page.IsValid && fileUploadReport.HasFile)
            {
                try
                {
                    // 1. Ensure upload directory exists
                    string uploadFolder = Server.MapPath("~/File Uploading/");
                    if (!Directory.Exists(uploadFolder))
                    {
                        Directory.CreateDirectory(uploadFolder);
                    }

                    // 2. Generate secure unique filename and save file
                    string ext = Path.GetExtension(fileUploadReport.FileName);
                    string uniqueFileName = Guid.NewGuid().ToString() + "_report" + ext;
                    string savePath = Path.Combine(uploadFolder, uniqueFileName);
                    fileUploadReport.SaveAs(savePath);

                    // 3. Run high-precision Tesseract OCR on the saved file
                    string ocrRaw = string.Empty;
                    List<LabMetric> rawMetrics = new List<LabMetric>();
                    try
                    {
                        ocrRaw = OcrHelper.ExtractText(savePath);
                        ocrRaw = OcrHelper.CleanText(ocrRaw);
                        rawMetrics = OcrHelper.ExtractLabMetrics(ocrRaw);
                    }
                    catch (Exception ocrEx)
                    {
                        ocrRaw = "OCR Engine notice: " + ocrEx.Message;
                    }

                    string userGivenName = txtReportName.Text.Trim();

                    // 4. Analyze report using LabKnowledgeHelper with metadata extraction
                    LabReportAnalysisResult analysis = LabKnowledgeHelper.AnalyzeReport(userGivenName, rawMetrics, ocrRaw);

                    if (!analysis.IsValidReport)
                    {
                        // Remove invalid upload so server storage does not accumulate non-medical files
                        try { if (File.Exists(savePath)) File.Delete(savePath); } catch { }

                        // File does not contain medical laboratory content
                        pnlScanAlert.Visible = true;
                        pnlScanAlert.CssClass = "scan-alert-error";
                        lblAlertTitle.Text = "Not a Recognizable Medical Report";
                        lblAlertMessage.Text = analysis.ErrorMessage;
                        pnlAnalysisResult.Visible = false;
                        pnlEmptyGuide.Visible = true;
                        return;
                    }

                    // If user left title blank, save the automatically extracted hospital/patient report name
                    string finalReportName = !string.IsNullOrWhiteSpace(userGivenName) 
                        ? userGivenName 
                        : analysis.ReportName;

                    // 5. Register in ReportScans database table
                    int userId = GetCurrentUserID();
                    string dbPath = "~/File Uploading/" + uniqueFileName;

                    // OOP Domain Model & Polymorphic Report Processing Implementation
                    var reportScanModel = new MedicineAssistAI.Models.Scans.LabReportScanRecord
                    {
                        UserId = userId,
                        ReportName = finalReportName,
                        FilePath = dbPath,
                        RawExtractedText = ocrRaw,
                        ReportType = analysis.Department,
                        AbnormalMetricsCount = analysis.FlaggedCount
                    };
                    MedicineAssistAI.Models.Scans.ScanProcessResult oopReportResult = reportScanModel.ProcessScan();

                    string query = "INSERT INTO ReportScans (UserID, ReportName, FilePath, ScanDate, ExtractedMetrics) VALUES (@UserID, @ReportName, @FilePath, GETDATE(), @ExtractedMetrics)";

                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserID", userId),
                        new SqlParameter("@ReportName", (object)finalReportName ?? DBNull.Value),
                        new SqlParameter("@FilePath", dbPath),
                        new SqlParameter("@ExtractedMetrics", (object)ocrRaw ?? DBNull.Value)
                    };

                    DBHelper.ExecuteNonQuery(query, parameters);

                    // 6. Display rich user-friendly results
                    pnlScanAlert.Visible = true;
                    pnlScanAlert.CssClass = "scan-alert-success";
                    lblAlertTitle.Text = "Medical Report Scanned & Analyzed Successfully";
                    lblAlertMessage.Text = string.Format("Extracted and verified {0} clinical parameter(s). Review patient details, visual gauges, and AI health insights below.", analysis.TotalParameters);

                    DisplayAnalysisResult(analysis);
                    ShowFilePreview(dbPath, ext);
                    LoadRecentReports(userId);
                    txtReportName.Text = "";
                }
                catch (Exception ex)
                {
                    pnlScanAlert.Visible = true;
                    pnlScanAlert.CssClass = "scan-alert-error";
                    lblAlertTitle.Text = "Upload & Scan Error";
                    lblAlertMessage.Text = "An error occurred while processing your report: " + ex.Message;
                }
            }
        }

        // Shows the uploaded file inline using the browser's native viewer:
        // PDF -> <iframe>, photo -> <img>. No external library needed.
        // ASP.NET Web Forms has no built-in client PDF viewer, so the
        // browser-native viewer is the correct built-in approach.
        private void ShowFilePreview(string dbPath, string ext)
        {
            string url = ResolveUrl(dbPath);
            string safeUrl = Server.HtmlEncode(url);
            if (string.Equals(ext, ".pdf", StringComparison.OrdinalIgnoreCase))
            {
                litFilePreview.Text = "<iframe class='file-preview-frame' src='" + safeUrl + "' title='Uploaded report preview'></iframe>";
            }
            else
            {
                litFilePreview.Text = "<img class='file-preview-img' src='" + safeUrl + "' alt='Uploaded report preview' />";
            }
            lnkDownloadFile.NavigateUrl = url;
            pnlFilePreview.Visible = true;
        }

        protected void btnSampleCbc_Click(object sender, EventArgs e)
        {
            LabReportAnalysisResult sample = LabKnowledgeHelper.GetSampleCbcReport();
            ShowSampleResult(sample, "Sample Complete Blood Count (CBC) Panel Loaded");
        }

        protected void btnSampleCrp_Click(object sender, EventArgs e)
        {
            LabReportAnalysisResult sample = LabKnowledgeHelper.GetSampleCrpReport();
            ShowSampleResult(sample, "Sample C-Reactive Protein (CRP) & Serology Loaded");
        }

        protected void btnSampleDiabetes_Click(object sender, EventArgs e)
        {
            LabReportAnalysisResult sample = LabKnowledgeHelper.GetSampleMetabolicLipidReport();
            ShowSampleResult(sample, "Sample Diabetes & Cardiovascular Lipid Panel Loaded");
        }

        protected void btnSampleLiverKidney_Click(object sender, EventArgs e)
        {
            LabReportAnalysisResult sample = LabKnowledgeHelper.GetSampleLiverKidneyReport();
            ShowSampleResult(sample, "Sample Comprehensive Liver & Kidney Profile Loaded");
        }

        private void ShowSampleResult(LabReportAnalysisResult sample, string title)
        {
            pnlScanAlert.Visible = true;
            pnlScanAlert.CssClass = "scan-alert-success";
            lblAlertTitle.Text = title;
            lblAlertMessage.Text = "Demonstration report loaded (" + sample.ReportName + "). Explore the hospital details, visual range bars, plain-English parameter explanations, and AI findings below.";

            DisplayAnalysisResult(sample);
        }

        private void LoadReportById(int reportId, int userId)
        {
            try
            {
                string query = "SELECT ReportID, ReportName, FilePath, ScanDate, ExtractedMetrics FROM ReportScans WHERE ReportID = @ReportID AND UserID = @UserID";
                DataTable dt = DBHelper.ExecuteReader(query,
                    new SqlParameter("@ReportID", reportId),
                    new SqlParameter("@UserID", userId));

                if (dt.Rows.Count > 0)
                {
                    string repName = dt.Rows[0]["ReportName"].ToString();
                    string filePath = dt.Rows[0]["FilePath"] != DBNull.Value ? dt.Rows[0]["FilePath"].ToString() : "";
                    string metricsRaw = dt.Rows[0]["ExtractedMetrics"] != DBNull.Value ? dt.Rows[0]["ExtractedMetrics"].ToString() : "";
                    DateTime scanDate = dt.Rows[0]["ScanDate"] != DBNull.Value ? Convert.ToDateTime(dt.Rows[0]["ScanDate"]) : DateTime.Now;

                    List<LabMetric> metrics = OcrHelper.ExtractLabMetrics(metricsRaw);
                    LabReportAnalysisResult analysis = LabKnowledgeHelper.AnalyzeReport(repName, metrics, metricsRaw);
                    analysis.ScanDate = scanDate;

                    pnlScanAlert.Visible = true;
                    pnlScanAlert.CssClass = "scan-alert-info";
                    lblAlertTitle.Text = "Viewing Saved Report";
                    lblAlertMessage.Text = "Displaying analysis for saved report: " + repName + " (scanned on " + scanDate.ToString("dd MMM yyyy, hh:mm tt") + ").";

                    DisplayAnalysisResult(analysis);

                    if (!string.IsNullOrWhiteSpace(filePath))
                    {
                        try
                        {
                            string physicalPath = Server.MapPath(filePath);
                            if (File.Exists(physicalPath))
                            {
                                ShowFilePreview(filePath, Path.GetExtension(filePath));
                            }
                            else
                            {
                                pnlFilePreview.Visible = false;
                            }
                        }
                        catch
                        {
                            pnlFilePreview.Visible = false;
                        }
                    }
                    else
                    {
                        pnlFilePreview.Visible = false;
                    }
                }
                else
                {
                    pnlScanAlert.Visible = true;
                    pnlScanAlert.CssClass = "scan-alert-error";
                    lblAlertTitle.Text = "Report Not Found";
                    lblAlertMessage.Text = "The requested report could not be found or belongs to another patient account.";
                    pnlAnalysisResult.Visible = false;
                    pnlEmptyGuide.Visible = true;
                }
            }
            catch (Exception ex)
            {
                pnlScanAlert.Visible = true;
                pnlScanAlert.CssClass = "scan-alert-error";
                lblAlertTitle.Text = "Error Loading Report";
                lblAlertMessage.Text = ex.Message;
            }
        }

        private void LoadRecentReports(int userId)
        {
            try
            {
                string query = "SELECT TOP 6 ReportID, ReportName, FilePath, ScanDate FROM ReportScans WHERE UserID = @UserID ORDER BY ScanDate DESC";
                DataTable dt = DBHelper.ExecuteReader(query, new SqlParameter("@UserID", userId));

                if (dt.Rows.Count > 0)
                {
                    StringBuilder sb = new StringBuilder();
                    foreach (DataRow row in dt.Rows)
                    {
                        int id = Convert.ToInt32(row["ReportID"]);
                        string name = row["ReportName"].ToString();
                        string filePath = row["FilePath"] != DBNull.Value ? row["FilePath"].ToString() : "";
                        DateTime date = Convert.ToDateTime(row["ScanDate"]);

                        string ext = Path.GetExtension(filePath).ToLowerInvariant();
                        string icon = ext == ".pdf" ? "picture_as_pdf" : "image";
                        string iconColor = ext == ".pdf" ? "#dc2626" : "#0b63e5";

                        string timeAgo = FormatRelativeDate(date);

                        sb.AppendFormat(
                            "<a href='ReportScan.aspx?reportId={0}' class='recent-item' title='View analysis for {1}'>" +
                            "<div style='display:flex;align-items:center;gap:10px;min-width:0;'>" +
                            "<span class='material-symbols-outlined' style='color:{2};font-size:22px;flex-shrink:0;'>{3}</span>" +
                            "<div style='min-width:0;'>" +
                            "<div class='recent-item-name'>{1}</div>" +
                            "<div class='recent-item-date'>{4}</div>" +
                            "</div>" +
                            "</div>" +
                            "<span class='material-symbols-outlined' style='color:#94a3b8;font-size:18px;flex-shrink:0;'>chevron_right</span>" +
                            "</a>",
                            id,
                            Server.HtmlEncode(name),
                            iconColor,
                            icon,
                            timeAgo
                        );
                    }
                    litRecentReports.Text = sb.ToString();
                }
                else
                {
                    litRecentReports.Text = "<div class='recent-empty'><span class='material-symbols-outlined' style='font-size:28px;color:#cbd5e1;display:block;margin-bottom:6px;'>history</span>No previous reports scanned yet.<br/>Upload your first report above!</div>";
                }
            }
            catch (Exception ex)
            {
                litRecentReports.Text = "<div class='recent-empty'>Could not load recent scans: " + Server.HtmlEncode(ex.Message) + "</div>";
            }
        }

        private string FormatRelativeDate(DateTime d)
        {
            TimeSpan span = DateTime.Now - d;
            if (span.TotalMinutes < 60) return "Just now";
            if (span.TotalHours < 24) return (int)span.TotalHours + " hours ago";
            if (span.TotalDays < 2) return "Yesterday";
            if (span.TotalDays < 30) return (int)span.TotalDays + " days ago";
            return d.ToString("dd MMM yyyy");
        }

        private void DisplayAnalysisResult(LabReportAnalysisResult result)
        {
            pnlAnalysisResult.Visible = true;
            pnlEmptyGuide.Visible = false;

            // Report Badge
            lblReportBadge.Text = OcrHelper.Truncate(result.ReportName, 32) + " • " + result.TotalParameters + " Parameter(s)";

            // 1. Patient & Hospital Metadata Banner
            StringBuilder sbMeta = new StringBuilder();
            bool hasMeta = !string.IsNullOrWhiteSpace(result.PatientName) 
                        || !string.IsNullOrWhiteSpace(result.LabName) 
                        || !string.IsNullOrWhiteSpace(result.ReferringDoctor);

            if (hasMeta)
            {
                sbMeta.Append("<div class='patient-meta-banner'>");

                if (!string.IsNullOrWhiteSpace(result.PatientName))
                {
                    sbMeta.Append("<div class='meta-col'>");
                    sbMeta.Append("<div class='meta-col-icon'><span class='material-symbols-outlined' style='font-size:20px;'>person</span></div>");
                    sbMeta.Append("<div class='meta-col-content'><span class='meta-label'>Patient Name</span><span class='meta-val'>" + Server.HtmlEncode(result.PatientName) + "</span></div>");
                    sbMeta.Append("</div>");
                }

                if (!string.IsNullOrWhiteSpace(result.PatientAgeGender))
                {
                    sbMeta.Append("<div class='meta-col'>");
                    sbMeta.Append("<div class='meta-col-icon'><span class='material-symbols-outlined' style='font-size:20px;'>badge</span></div>");
                    sbMeta.Append("<div class='meta-col-content'><span class='meta-label'>Age &amp; Gender</span><span class='meta-val'>" + Server.HtmlEncode(result.PatientAgeGender) + "</span></div>");
                    sbMeta.Append("</div>");
                }

                if (!string.IsNullOrWhiteSpace(result.LabName))
                {
                    sbMeta.Append("<div class='meta-col'>");
                    sbMeta.Append("<div class='meta-col-icon'><span class='material-symbols-outlined' style='font-size:20px;'>local_hospital</span></div>");
                    sbMeta.Append("<div class='meta-col-content'><span class='meta-label'>Diagnostic Facility</span><span class='meta-val'>" + Server.HtmlEncode(result.LabName) + "</span></div>");
                    sbMeta.Append("</div>");
                }

                if (!string.IsNullOrWhiteSpace(result.ReferringDoctor))
                {
                    sbMeta.Append("<div class='meta-col'>");
                    sbMeta.Append("<div class='meta-col-icon'><span class='material-symbols-outlined' style='font-size:20px;'>stethoscope</span></div>");
                    sbMeta.Append("<div class='meta-col-content'><span class='meta-label'>Ref. Physician</span><span class='meta-val'>" + Server.HtmlEncode(result.ReferringDoctor) + "</span></div>");
                    sbMeta.Append("</div>");
                }

                if (!string.IsNullOrWhiteSpace(result.ReportDateStr))
                {
                    sbMeta.Append("<div class='meta-col'>");
                    sbMeta.Append("<div class='meta-col-icon'><span class='material-symbols-outlined' style='font-size:20px;'>calendar_today</span></div>");
                    sbMeta.Append("<div class='meta-col-content'><span class='meta-label'>Report Date</span><span class='meta-val'>" + Server.HtmlEncode(result.ReportDateStr) + "</span></div>");
                    sbMeta.Append("</div>");
                }

                if (!string.IsNullOrWhiteSpace(result.Department))
                {
                    sbMeta.Append("<div class='meta-col'>");
                    sbMeta.Append("<div class='meta-col-icon'><span class='material-symbols-outlined' style='font-size:20px;'>biotech</span></div>");
                    sbMeta.Append("<div class='meta-col-content'><span class='meta-label'>Department</span><span class='meta-val'>" + Server.HtmlEncode(result.Department) + "</span></div>");
                    sbMeta.Append("</div>");
                }

                sbMeta.Append("</div>");
            }
            litPatientMetaBanner.Text = sbMeta.ToString();

            // 2. Executive Summary Top Header
            StringBuilder sbSummary = new StringBuilder();
            sbSummary.Append("<div class='exec-summary-card'>");
            sbSummary.Append("<div class='exec-summary-top'>");
            sbSummary.Append("<div>");
            sbSummary.AppendFormat("<h2 class='exec-report-name'>{0}</h2>", Server.HtmlEncode(result.ReportName));
            sbSummary.AppendFormat("<p class='exec-report-date'><span class='material-symbols-outlined' style='font-size:15px;vertical-align:middle;'>calendar_today</span> Analyzed on {0}</p>", result.ScanDate.ToString("dd MMMM yyyy, hh:mm tt"));
            sbSummary.Append("</div>");
            sbSummary.AppendFormat("<span class='exec-status-pill {0}'>{1}</span>", result.OverallStatusBadgeClass, Server.HtmlEncode(result.OverallStatusText));
            sbSummary.Append("</div>");

            // Quick Stats Tiles
            sbSummary.Append("<div class='exec-stats-grid'>");
            sbSummary.AppendFormat("<div class='exec-stat-box'><span class='exec-stat-label'>Total Tests</span><span class='exec-stat-val'>{0}</span><span class='exec-stat-sub'>Parameters Analyzed</span></div>", result.TotalParameters);
            sbSummary.AppendFormat("<div class='exec-stat-box stat-normal'><span class='exec-stat-label'>Within Normal</span><span class='exec-stat-val text-green'>{0}</span><span class='exec-stat-sub'>Stable &amp; Healthy</span></div>", result.NormalCount);
            sbSummary.AppendFormat("<div class='exec-stat-box stat-flagged'><span class='exec-stat-label'>Need Attention</span><span class='exec-stat-val {1}'>{0}</span><span class='exec-stat-sub'>Consult Physician</span></div>", result.FlaggedCount, result.FlaggedCount > 0 ? "text-red" : "text-slate");
            sbSummary.AppendFormat("<div class='exec-stat-box'><span class='exec-stat-label'>Health Index</span><span class='exec-stat-val text-blue'>{0}%</span><span class='exec-stat-sub'>Normal Biomarkers Ratio</span></div>", result.HealthScore);
            sbSummary.Append("</div>");

            // Executive plain statement
            sbSummary.AppendFormat("<div class='exec-statement'><span class='material-symbols-outlined' style='color:#0b63e5;font-size:22px;flex-shrink:0;'>medical_information</span><p>{0}</p></div>", Server.HtmlEncode(result.ExecutiveSummary));
            sbSummary.Append("</div>");

            litReportSummaryHeader.Text = sbSummary.ToString();

            // 3. Lab Metrics Table Rows
            if (result.Items.Count > 0)
            {
                StringBuilder sbTable = new StringBuilder();
                foreach (LabReportItem item in result.Items)
                {
                    string statusClass = "val-normal";
                    string badgeClass = "badge-normal";
                    string icon = "check_circle";
                    string pinClass = "pin-normal";

                    if (item.Status == "High")
                    {
                        statusClass = "val-alert";
                        badgeClass = "badge-high";
                        icon = "arrow_upward";
                        pinClass = "pin-high";
                    }
                    else if (item.Status == "Low")
                    {
                        statusClass = "val-warning";
                        badgeClass = "badge-low";
                        icon = "arrow_downward";
                        pinClass = "pin-low";
                    }

                    string statusLower = item.Status.ToLowerInvariant();
                    string testNameSafe = Server.HtmlEncode(item.TestName);

                    sbTable.AppendFormat("<tr class='lab-row' data-status='{0}' data-name='{1}'>", statusLower, testNameSafe.ToLowerInvariant());
                    
                    // Column 1: Test Name + Category + Plain Meaning
                    sbTable.Append("<td>");
                    sbTable.Append("<div class='test-name-cell'>");
                    sbTable.AppendFormat("<span class='test-title'>{0}</span>", testNameSafe);
                    sbTable.AppendFormat("<span class='test-category-tag'>{0}</span>", Server.HtmlEncode(item.Category));
                    sbTable.Append("</div>");
                    sbTable.AppendFormat("<div class='test-meaning-sub'>{0}</div>", Server.HtmlEncode(item.PlainExplanation));
                    sbTable.Append("</td>");

                    // Column 2: Result Value & Unit + Qualitative flag
                    sbTable.Append("<td>");
                    sbTable.AppendFormat("<div class='test-val-wrap {0}'>", statusClass);
                    sbTable.AppendFormat("<span class='test-val-num'>{0}</span>", Server.HtmlEncode(item.ValueStr));
                    if (!string.IsNullOrWhiteSpace(item.Unit))
                    {
                        sbTable.AppendFormat("<span class='test-val-unit'>{0}</span>", Server.HtmlEncode(item.Unit));
                    }
                    sbTable.Append("</div>");
                    if (!string.IsNullOrWhiteSpace(item.Flag))
                    {
                        sbTable.AppendFormat("<div style='font-size:10px;font-weight:700;color:#dc2626;margin-top:2px;'>Flag: {0}</div>", Server.HtmlEncode(item.Flag));
                    }
                    sbTable.Append("</td>");

                    // Column 3: Visual Range Gauge Bar
                    sbTable.Append("<td>");
                    sbTable.Append("<div class='range-gauge-container'>");
                    sbTable.Append("<div class='range-gauge-track'>");
                    sbTable.Append("<div class='range-zone-low' title='Low Zone'></div>");
                    sbTable.Append("<div class='range-zone-normal' title='Normal Range'></div>");
                    sbTable.Append("<div class='range-zone-high' title='High Zone'></div>");
                    sbTable.AppendFormat("<div class='range-pin {0}' style='left:{1}%;' title='Your Result: {2} {3}'></div>", pinClass, item.VisualPercentage, Server.HtmlEncode(item.ValueStr), Server.HtmlEncode(item.Unit));
                    sbTable.Append("</div>");
                    sbTable.Append("<div class='range-gauge-labels'>");
                    sbTable.Append("<span>Low</span>");
                    sbTable.Append("<span class='label-normal'>Normal</span>");
                    sbTable.Append("<span>High</span>");
                    sbTable.Append("</div>");
                    sbTable.Append("</div>");
                    sbTable.Append("</td>");

                    // Column 4: Normal Reference Range
                    sbTable.Append("<td>");
                    sbTable.AppendFormat("<div class='ref-range-text'>{0}</div>", Server.HtmlEncode(item.ReferenceRangeStr));
                    sbTable.Append("</td>");

                    // Column 5: Status Badge
                    sbTable.Append("<td>");
                    sbTable.AppendFormat("<span class='lab-status-badge {0}'><span class='material-symbols-outlined' style='font-size:14px;'>{1}</span> {2}</span>", badgeClass, icon, item.Status);
                    sbTable.Append("</td>");

                    sbTable.Append("</tr>");

                    // Friendly Context Tip Row
                    if (!string.IsNullOrWhiteSpace(item.ImpactNote))
                    {
                        string tipBoxClass = item.Status == "Normal" ? "tip-normal" : (item.Status == "High" ? "tip-high" : "tip-low");
                        sbTable.AppendFormat("<tr class='lab-tip-row' data-status='{0}' data-name='{1}'>", statusLower, testNameSafe.ToLowerInvariant());
                        sbTable.AppendFormat("<td colspan='5'><div class='lab-tip-box {0}'><span class='material-symbols-outlined' style='font-size:15px;flex-shrink:0;'>info</span><span><strong>Patient Note:</strong> {1}</span></div></td>", tipBoxClass, Server.HtmlEncode(item.ImpactNote));
                        sbTable.Append("</tr>");
                    }
                }

                litLabRows.Text = sbTable.ToString();
            }
            else
            {
                litLabRows.Text = "<tr><td colspan='5' style='text-align:center;padding:28px;color:#94a3b8;line-height:1.6;'><span class='material-symbols-outlined' style='font-size:32px;display:block;margin-bottom:8px;color:#cbd5e1;'>text_snippet</span>No individual laboratory parameters matched automatically.<br/>Review the extracted raw text in the accordion below or try a higher-contrast photo.</td></tr>";
            }

            // 4. AI Findings
            litAiNormal.Text = "<p class='ai-box-text'>" + Server.HtmlEncode(result.NormalFindingsText) + "</p>";
            litAiConcerns.Text = "<p class='ai-box-text'>" + Server.HtmlEncode(result.CriticalConcernsText) + "</p>";
            litAiAction.Text = "<p class='ai-box-text'>" + Server.HtmlEncode(result.ActionPlanText) + "</p>";

            // 5. Smart Questions for Doctor
            if (result.DoctorQuestions != null && result.DoctorQuestions.Count > 0)
            {
                StringBuilder sbQ = new StringBuilder();
                sbQ.Append("<ul class='doctor-q-list' id='doctorQList'>");
                foreach (string q in result.DoctorQuestions)
                {
                    sbQ.AppendFormat("<li><span class='material-symbols-outlined' style='font-size:18px;color:#7c3aed;flex-shrink:0;'>help_outline</span><span>\"{0}\"</span></li>", Server.HtmlEncode(q));
                }
                sbQ.Append("</ul>");
                litDoctorQuestions.Text = sbQ.ToString();
            }
            else
            {
                litDoctorQuestions.Text = string.Empty;
            }

            // 6. Raw OCR text in accordion
            litReportOcrText.Text = string.IsNullOrWhiteSpace(result.RawOcrText)
                ? "<i>No raw text captured for this report.</i>"
                : Server.HtmlEncode(result.RawOcrText).Replace("\n", "<br/>");
        }
    }
}
