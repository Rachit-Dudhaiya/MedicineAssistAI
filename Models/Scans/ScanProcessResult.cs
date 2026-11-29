using System;
using System.Collections.Generic;

namespace MedicineAssistAI.Models.Scans
{
    /// <summary>
    /// Encapsulates the output of a clinical scan analysis.
    /// Demonstrates Collection usage (List and Dictionary) and Encapsulation.
    /// </summary>
    public class ScanProcessResult
    {
        public bool IsSuccess { get; set; }
        public string Summary { get; set; }
        public double ConfidenceScore { get; set; }
        public DateTime ProcessedAt { get; set; }

        // Generic Collections for structured insights
        public List<string> DetectedTags { get; set; }
        public Dictionary<string, string> ExtractedKeyValues { get; set; }
        public List<string> Warnings { get; set; }

        public ScanProcessResult()
        {
            ProcessedAt = DateTime.Now;
            DetectedTags = new List<string>();
            ExtractedKeyValues = new Dictionary<string, string>(StringComparer.OrdinalIgnoreCase);
            Warnings = new List<string>();
        }

        public ScanProcessResult(bool isSuccess, string summary, double confidence = 1.0) : this()
        {
            IsSuccess = isSuccess;
            Summary = summary;
            ConfidenceScore = confidence;
        }

        public void AddTag(string tag)
        {
            if (!string.IsNullOrWhiteSpace(tag) && !DetectedTags.Contains(tag))
            {
                DetectedTags.Add(tag.Trim());
            }
        }

        public void AddKeyValue(string key, string value)
        {
            if (!string.IsNullOrWhiteSpace(key))
            {
                ExtractedKeyValues[key.Trim()] = value != null ? value.Trim() : string.Empty;
            }
        }
    }
}
