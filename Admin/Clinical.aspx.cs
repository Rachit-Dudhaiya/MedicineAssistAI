using System;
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
            var logs = new List<AnalysisLogItem>
            {
                new AnalysisLogItem { Timestamp = "14:22:15", PatientID = "#PX-9921", Specialty = "Cardiology", AISuggestion = "Atrial Fibrillation", GroundTruth = "Atrial Fibrillation", Confidence = "99.8%", Status = "Matched" },
                new AnalysisLogItem { Timestamp = "14:18:42", PatientID = "#PX-8812", Specialty = "Oncology", AISuggestion = "Benign Cyst", GroundTruth = "Benign Cyst", Confidence = "94.2%", Status = "Matched" },
                new AnalysisLogItem { Timestamp = "14:15:01", PatientID = "#PX-7110", Specialty = "Neurology", AISuggestion = "Ischemic Stroke", GroundTruth = "TIA (Minor)", Confidence = "82.1%", Status = "Review Required" },
                new AnalysisLogItem { Timestamp = "14:02:55", PatientID = "#PX-9005", Specialty = "Radiology", AISuggestion = "Pneumonia", GroundTruth = "Pneumonia", Confidence = "97.5%", Status = "Matched" }
            };

            rptLogs.DataSource = logs;
            rptLogs.DataBind();
        }

        protected void btnViewReport_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "✓ Detailed AI performance benchmark report requested.";
            lblMessage.CssClass = "alert-info";
            lblMessage.Visible = true;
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
