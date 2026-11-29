using System;
using System.Collections.Generic;

namespace MedicineAssistAI.Models.Scans
{
    /// <summary>
    /// Represents an AI diagnostic lab report scan entity.
    /// Demonstrates Inheritance (inherits MedicalScanBase), Polymorphism (overrides ProcessScan,
    /// GetScanSummary, GetBadgeCssClass), and Collections (Dictionary of extracted metrics).
    /// </summary>
    public class LabReportScanRecord : MedicalScanBase
    {
        public string ReportName { get; set; }
        public string ReportType { get; set; }
        public int AbnormalMetricsCount { get; set; }

        // Generic collection mapping test names to clinical findings
        public Dictionary<string, string> ExtractedMetrics { get; set; }

        public LabReportScanRecord() : base()
        {
            ExtractedMetrics = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        }

        public LabReportScanRecord(int id, int userId, string reportName, string filePath, DateTime scanDate)
            : base(id, userId, filePath, scanDate)
        {
            ReportName = reportName;
            ExtractedMetrics = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
        }

        /// <summary>
        /// Polymorphic processing of laboratory diagnostic reports.
        /// </summary>
        public override ScanProcessResult ProcessScan()
        {
            var result = new ScanProcessResult();

            if (string.IsNullOrWhiteSpace(RawExtractedText) && ExtractedMetrics.Count == 0)
            {
                result.IsSuccess = false;
                result.Summary = "No diagnostic test metrics found in report.";
                return result;
            }

            result.IsSuccess = true;
            result.AddKeyValue("Report Name", ReportName ?? "Diagnostic Laboratory Panel");
            result.AddKeyValue("Report Type", ReportType ?? "Biochemistry");
            result.AddKeyValue("Metrics Extracted", ExtractedMetrics.Count.ToString());

            if (AbnormalMetricsCount > 0)
            {
                result.AddTag("Attention Required");
                result.Warnings.Add(string.Format("{0} test metrics fall outside standard biological reference intervals.", AbnormalMetricsCount));
                result.Summary = string.Format("Lab Report: {0} ({1} abnormal findings)", ReportName, AbnormalMetricsCount);
                result.ConfidenceScore = 0.88;
            }
            else
            {
                result.AddTag("Normal Range");
                result.Summary = string.Format("Lab Report: {0} (All metrics within normal limits)", ReportName);
                result.ConfidenceScore = 0.95;
            }

            return result;
        }

        public override string GetScanSummary()
        {
            return string.Format("Lab Report: {0} [{1} metrics, {2} abnormal]", 
                ReportName ?? "Comprehensive Panel", 
                ExtractedMetrics.Count, 
                AbnormalMetricsCount);
        }

        public override string GetBadgeCssClass()
        {
            return AbnormalMetricsCount > 0 ? "badge-warning" : "badge-success";
        }
    }
}
