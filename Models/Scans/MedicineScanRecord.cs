using System;
using System.Collections.Generic;
using System.Text.RegularExpressions;

namespace MedicineAssistAI.Models.Scans
{
    /// <summary>
    /// Represents an AI medicine label scan entity.
    /// Demonstrates Inheritance (inherits MedicalScanBase), Polymorphism (overrides ProcessScan,
    /// GetScanSummary, GetBadgeCssClass), and Generic Collections.
    /// </summary>
    public class MedicineScanRecord : MedicalScanBase
    {
        public string MedicineName { get; set; }
        public string DosageInstruction { get; set; }
        public string Manufacturer { get; set; }
        public string Category { get; set; }
        public List<string> Ingredients { get; set; }

        public MedicineScanRecord() : base()
        {
            Ingredients = new List<string>();
        }

        public MedicineScanRecord(int id, int userId, string medicineName, string filePath, DateTime scanDate)
            : base(id, userId, filePath, scanDate)
        {
            MedicineName = medicineName;
            Ingredients = new List<string>();
        }

        /// <summary>
        /// Polymorphic processing of raw OCR text for a medicine packaging.
        /// </summary>
        public override ScanProcessResult ProcessScan()
        {
            var result = new ScanProcessResult();

            if (string.IsNullOrWhiteSpace(RawExtractedText) && string.IsNullOrWhiteSpace(MedicineName))
            {
                result.IsSuccess = false;
                result.Summary = "No medicine text was extracted from image.";
                return result;
            }

            string text = RawExtractedText ?? string.Empty;

            // Extract dosage indicators via regex (e.g., 500mg, 10ml, 1 tablet twice daily)
            Match dosageMatch = Regex.Match(text, @"(\d+\s*(?:mg|mcg|ml|g|tablets?|capsules?))", RegexOptions.IgnoreCase);
            if (dosageMatch.Success)
            {
                DosageInstruction = dosageMatch.Value;
                result.AddKeyValue("Detected Dosage", dosageMatch.Value);
                result.AddTag("Dosage Found");
            }

            result.IsSuccess = true;
            result.Summary = string.Format("Medicine Identified: {0}. Dosage: {1}",
                !string.IsNullOrWhiteSpace(MedicineName) ? MedicineName : "Clinical Formulation",
                !string.IsNullOrWhiteSpace(DosageInstruction) ? DosageInstruction : "Refer to Physician");

            result.AddKeyValue("Medicine Name", MedicineName ?? "Unidentified");
            result.ConfidenceScore = !string.IsNullOrWhiteSpace(MedicineName) ? 0.95 : 0.60;

            return result;
        }

        public override string GetScanSummary()
        {
            return string.Format("Medicine: {0} | Dosage: {1}", 
                MedicineName ?? "Unnamed Medicine", 
                DosageInstruction ?? "As prescribed");
        }

        public override string GetBadgeCssClass()
        {
            return "badge-medicine";
        }
    }
}
