using System;
using System.Collections.Generic;
using MedicineAssistAI.Models.Scans;
using MedicineAssistAI.Services.Interfaces;

namespace MedicineAssistAI.Services.Scans
{
    /// <summary>
    /// Scan processor for medicine packages and prescription labels.
    /// Demonstrates Interface Implementation and Polymorphism.
    /// </summary>
    public class MedicineScanProcessor : IScanProcessor
    {
        public string ProcessorType
        {
            get { return "MedicineLabelProcessor"; }
        }

        public bool CanHandle(string scanCategory)
        {
            return string.Equals(scanCategory, "Medicine", StringComparison.OrdinalIgnoreCase)
                || string.Equals(scanCategory, "Prescription", StringComparison.OrdinalIgnoreCase);
        }

        public ScanProcessResult Process(MedicalScanBase scan)
        {
            if (scan == null)
                return new ScanProcessResult(false, "Null scan provided.", 0.0);

            // Delegate to polymorphic ProcessScan implementation
            return scan.ProcessScan();
        }
    }

    /// <summary>
    /// Scan processor for diagnostic laboratory test reports.
    /// Demonstrates Interface Implementation and Polymorphism.
    /// </summary>
    public class LabReportProcessor : IScanProcessor
    {
        public string ProcessorType
        {
            get { return "DiagnosticLabReportProcessor"; }
        }

        public bool CanHandle(string scanCategory)
        {
            return string.Equals(scanCategory, "LabReport", StringComparison.OrdinalIgnoreCase)
                || string.Equals(scanCategory, "Diagnostic", StringComparison.OrdinalIgnoreCase);
        }

        public ScanProcessResult Process(MedicalScanBase scan)
        {
            if (scan == null)
                return new ScanProcessResult(false, "Null scan provided.", 0.0);

            return scan.ProcessScan();
        }
    }

    /// <summary>
    /// Factory providing the appropriate IScanProcessor at runtime.
    /// Demonstrates the Factory Pattern, Abstraction, and Polymorphism.
    /// </summary>
    public static class ScanProcessorFactory
    {
        private static readonly List<IScanProcessor> _processors = new List<IScanProcessor>
        {
            new MedicineScanProcessor(),
            new LabReportProcessor()
        };

        public static IScanProcessor GetProcessor(string scanCategory)
        {
            foreach (var p in _processors)
            {
                if (p.CanHandle(scanCategory))
                {
                    return p;
                }
            }
            // Fallback default processor
            return _processors[0];
        }
    }
}
