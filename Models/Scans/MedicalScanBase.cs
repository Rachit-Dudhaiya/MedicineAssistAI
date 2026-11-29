using System;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Models.Scans
{
    /// <summary>
    /// Abstract base class for all AI/OCR scans (Medicine Labels & Diagnostic Lab Reports).
    /// Demonstrates Inheritance, Abstraction (abstract method ProcessScan), and Polymorphism.
    /// </summary>
    public abstract class MedicalScanBase : EntityBase
    {
        // Encapsulated backing fields
        private int _userId;
        private string _filePath;
        private string _rawExtractedText;
        private DateTime _scanDate;

        public int UserId
        {
            get { return _userId; }
            set { _userId = value; }
        }

        public string FilePath
        {
            get { return _filePath ?? string.Empty; }
            set { _filePath = value != null ? value.Trim() : string.Empty; }
        }

        public string RawExtractedText
        {
            get { return _rawExtractedText ?? string.Empty; }
            set { _rawExtractedText = value ?? string.Empty; }
        }

        public DateTime ScanDate
        {
            get { return _scanDate; }
            set { _scanDate = value; }
        }

        // Constructors (Overloading)
        protected MedicalScanBase() : base()
        {
            _scanDate = DateTime.Now;
        }

        protected MedicalScanBase(int id, int userId, string filePath, DateTime scanDate) : base(id)
        {
            _userId = userId;
            _filePath = filePath;
            _scanDate = scanDate;
        }

        /// <summary>
        /// Abstract method for parsing and analyzing the OCR output.
        /// Demonstrates Pure Abstraction & Runtime Polymorphism.
        /// </summary>
        public abstract ScanProcessResult ProcessScan();

        /// <summary>
        /// Virtual summary generator for UI presentation cards.
        /// Demonstrates Polymorphism.
        /// </summary>
        public virtual string GetScanSummary()
        {
            return string.Format("Scan #{0} captured on {1:MMM dd, yyyy}", Id, _scanDate);
        }

        /// <summary>
        /// Virtual badge indicator color for UI widgets.
        /// </summary>
        public virtual string GetBadgeCssClass()
        {
            return "badge-secondary";
        }
    }
}
