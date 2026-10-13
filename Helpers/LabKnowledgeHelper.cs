using System;
using System.Collections.Generic;
using System.Globalization;
using System.Text.RegularExpressions;

namespace MedicineAssistAI.Helpers
{
    public class LabReportItem
    {
        public string TestName { get; set; }
        public string Category { get; set; }
        public string ValueStr { get; set; }
        public double NumericValue { get; set; }
        public string Unit { get; set; }
        public string ReferenceRangeStr { get; set; }
        public double NormalMin { get; set; }
        public double NormalMax { get; set; }
        public string Status { get; set; } // "Normal", "High", "Low"
        public string Flag { get; set; }   // "H", "L", or ""
        public int VisualPercentage { get; set; } // 0 - 100
        public string PlainExplanation { get; set; }
        public string ImpactNote { get; set; }
    }

    public class LabReportAnalysisResult
    {
        public string ReportName { get; set; }
        public DateTime ScanDate { get; set; }
        public bool IsValidReport { get; set; }
        public string ErrorMessage { get; set; }
        public List<LabReportItem> Items { get; set; }
        public int TotalParameters { get; set; }
        public int NormalCount { get; set; }
        public int FlaggedCount { get; set; }
        public int HealthScore { get; set; }
        public string OverallStatusText { get; set; }
        public string OverallStatusBadgeClass { get; set; }
        public string ExecutiveSummary { get; set; }
        public string NormalFindingsText { get; set; }
        public string CriticalConcernsText { get; set; }
        public string ActionPlanText { get; set; }
        public List<string> DoctorQuestions { get; set; }
        public string RawOcrText { get; set; }

        public LabReportAnalysisResult()
        {
            Items = new List<LabReportItem>();
            DoctorQuestions = new List<string>();
            ScanDate = DateTime.Now;
            IsValidReport = true;
            ErrorMessage = string.Empty;
        }
    }

    public static class LabKnowledgeHelper
    {
        private class ReferenceEntry
        {
            public string[] Keywords;
            public string DisplayName;
            public string Category;
            public string Description;
            public double NormalMin;
            public double NormalMax;
            public string StandardUnit;
            public string RangeDisplay;
            public string LowNote;
            public string HighNote;
            public string NormalNote;
        }

        private static readonly List<ReferenceEntry> Entries = new List<ReferenceEntry>
        {
            // Complete Blood Count (CBC)
            new ReferenceEntry
            {
                Keywords = new string[] { "hemoglobin", "haemoglobin", "hb", "hgb" },
                DisplayName = "Hemoglobin (Hb)",
                Category = "Complete Blood Count",
                Description = "Carries oxygen from your lungs to your entire body via red blood cells.",
                NormalMin = 13.0,
                NormalMax = 17.0,
                StandardUnit = "g/dL",
                RangeDisplay = "13.0 - 17.0 g/dL",
                LowNote = "Lower than normal; often associated with fatigue, mild anemia, or low iron intake.",
                HighNote = "Above normal; may indicate dehydration, smoking, or living at higher altitudes.",
                NormalNote = "Optimal oxygen-carrying capacity in your bloodstream."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "wbc", "white blood", "leucocyte", "leukocyte", "tlc" },
                DisplayName = "Total WBC Count (Leukocytes)",
                Category = "Complete Blood Count",
                Description = "Defends your body against infections, bacteria, and foreign inflammation.",
                NormalMin = 4.0,
                NormalMax = 11.0,
                StandardUnit = "10^3/uL",
                RangeDisplay = "4.0 - 11.0 x10^3/uL",
                LowNote = "Slightly low white cells; can indicate recent viral recovery or lowered immunity.",
                HighNote = "Elevated white cells; commonly indicates your body is actively fighting an infection or inflammation.",
                NormalNote = "Healthy immune defense status with balanced white cell count."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "rbc", "red blood", "erythrocyte" },
                DisplayName = "Total RBC Count",
                Category = "Complete Blood Count",
                Description = "The count of oxygen-transporting red blood cells in your circulation.",
                NormalMin = 4.5,
                NormalMax = 5.5,
                StandardUnit = "10^6/uL",
                RangeDisplay = "4.5 - 5.5 x10^6/uL",
                LowNote = "Red blood cell count is below reference; recommend reviewing with doctor.",
                HighNote = "Elevated RBC count; can be linked to hydration or respiratory factors.",
                NormalNote = "Circulating red blood cell volume is in a healthy range."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "platelet", "platelets", "thrombocyte" },
                DisplayName = "Platelet Count",
                Category = "Complete Blood Count",
                Description = "Crucial blood cells that stick together to form clots and stop bleeding.",
                NormalMin = 150.0,
                NormalMax = 410.0,
                StandardUnit = "10^3/uL",
                RangeDisplay = "150 - 410 x10^3/uL",
                LowNote = "Platelet level is below normal; doctor can verify if medication or viral strain contributed.",
                HighNote = "Platelets above normal range; often a reaction to acute inflammation or infection.",
                NormalNote = "Effective blood-clotting mechanism with normal platelet counts."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "esr", "erythrocyte sedimentation" },
                DisplayName = "ESR (Sedimentation Rate)",
                Category = "Complete Blood Count",
                Description = "General screening marker for inflammation or immune activity in the body.",
                NormalMin = 0.0,
                NormalMax = 20.0,
                StandardUnit = "mm/hr",
                RangeDisplay = "< 20 mm/hr",
                LowNote = "Normal minimal baseline inflammation.",
                HighNote = "Elevated ESR; indicates temporary or chronic inflammatory response.",
                NormalNote = "No elevated inflammatory markers detected."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "hematocrit", "pcv", "hct" },
                DisplayName = "Hematocrit (PCV)",
                Category = "Complete Blood Count",
                Description = "Proportion of red blood cells in your total blood volume.",
                NormalMin = 40.0,
                NormalMax = 50.0,
                StandardUnit = "%",
                RangeDisplay = "40.0 - 50.0 %",
                LowNote = "Low proportion of red blood cells; often parallels hemoglobin levels.",
                HighNote = "High hematocrit; common when mildly dehydrated.",
                NormalNote = "Well-balanced blood volume composition."
            },

            // Metabolic & Blood Sugar
            new ReferenceEntry
            {
                Keywords = new string[] { "glucose", "blood sugar", "fasting sugar", "fbs" },
                DisplayName = "Fasting Blood Glucose",
                Category = "Metabolic & Diabetes",
                Description = "Measures energy sugar circulating in your bloodstream after an overnight fast.",
                NormalMin = 70.0,
                NormalMax = 100.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "70 - 100 mg/dL",
                LowNote = "Low blood sugar (hypoglycemia); can cause mild dizziness or shakiness.",
                HighNote = "Elevated blood sugar; indicates prediabetes or insulin resistance. Doctor review advised.",
                NormalNote = "Healthy fasting blood sugar control and balanced insulin response."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "hba1c", "glycated hemoglobin" },
                DisplayName = "HbA1c (3-Month Sugar)",
                Category = "Metabolic & Diabetes",
                Description = "Gold-standard test measuring your average blood sugar over the preceding 90 days.",
                NormalMin = 4.0,
                NormalMax = 5.7,
                StandardUnit = "%",
                RangeDisplay = "< 5.7 %",
                LowNote = "Lower than typical; excellent glucose sensitivity if asymptomatic.",
                HighNote = "5.7 - 6.4% indicates prediabetes; 6.5%+ indicates diabetic range. Lifestyle changes recommended.",
                NormalNote = "Excellent 90-day glycemic control within non-diabetic range."
            },

            // Kidney Function (KFT)
            new ReferenceEntry
            {
                Keywords = new string[] { "creatinine", "serum creatinine" },
                DisplayName = "Serum Creatinine",
                Category = "Kidney Function (KFT)",
                Description = "Muscle metabolism byproduct filtered out exclusively by your kidneys.",
                NormalMin = 0.6,
                NormalMax = 1.3,
                StandardUnit = "mg/dL",
                RangeDisplay = "0.6 - 1.3 mg/dL",
                LowNote = "Lower creatinine is common with lower muscle mass or high fluid intake.",
                HighNote = "Creatinine above normal; can signal kidney filtering strain or dehydration.",
                NormalNote = "Healthy kidney filtration rate and efficient fluid clearance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "urea", "blood urea", "bun" },
                DisplayName = "Blood Urea / BUN",
                Category = "Kidney Function (KFT)",
                Description = "Waste compound formed during dietary protein digestion and cleared by kidneys.",
                NormalMin = 17.0,
                NormalMax = 43.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "17 - 43 mg/dL",
                LowNote = "Low urea; frequently seen in low-protein diets or high hydration.",
                HighNote = "Elevated urea; can occur with dehydration, high-protein intake, or kidney stress.",
                NormalNote = "Normal protein waste elimination through the renal system."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "uric acid" },
                DisplayName = "Uric Acid",
                Category = "Kidney Function (KFT)",
                Description = "Produced when the body breaks down purine compounds found in certain foods.",
                NormalMin = 3.5,
                NormalMax = 7.2,
                StandardUnit = "mg/dL",
                RangeDisplay = "3.5 - 7.2 mg/dL",
                LowNote = "Within benign low range.",
                HighNote = "High uric acid; can crystallize in joints (gout) or form kidney stones. Drink plenty of water.",
                NormalNote = "Purine metabolism is well-balanced."
            },

            // Liver Function (LFT)
            new ReferenceEntry
            {
                Keywords = new string[] { "sgpt", "alt", "alanine aminotransferase" },
                DisplayName = "SGPT / ALT (Liver Enzyme)",
                Category = "Liver Function (LFT)",
                Description = "Key enzyme found inside liver cells that helps convert food into energy.",
                NormalMin = 0.0,
                NormalMax = 41.0,
                StandardUnit = "U/L",
                RangeDisplay = "< 41 U/L",
                LowNote = "Normal baseline enzyme activity.",
                HighNote = "Elevated ALT; signals liver cell stress, which may be linked to medications, fatty liver, or alcohol.",
                NormalNote = "Liver cells are healthy with no irritation detected."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "sgot", "ast", "aspartate aminotransferase" },
                DisplayName = "SGOT / AST (Liver Enzyme)",
                Category = "Liver Function (LFT)",
                Description = "Enzyme found in the liver, heart, and muscle tissues.",
                NormalMin = 0.0,
                NormalMax = 40.0,
                StandardUnit = "U/L",
                RangeDisplay = "< 40 U/L",
                LowNote = "Normal baseline level.",
                HighNote = "Elevated AST; can occur alongside ALT in liver stress, or after intense physical exercise.",
                NormalNote = "Normal cellular enzyme balance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "bilirubin", "total bilirubin" },
                DisplayName = "Total Bilirubin",
                Category = "Liver Function (LFT)",
                Description = "Yellow byproduct produced during the natural breakdown of older red blood cells.",
                NormalMin = 0.2,
                NormalMax = 1.2,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 1.2 mg/dL",
                LowNote = "Normal low clearance.",
                HighNote = "Elevated bilirubin; can cause mild yellowing of eyes/skin (jaundice). Requires doctor check.",
                NormalNote = "Proper bile processing and smooth liver clearance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "albumin" },
                DisplayName = "Serum Albumin",
                Category = "Liver Function (LFT)",
                Description = "Essential protein produced by the liver that keeps fluid inside blood vessels.",
                NormalMin = 3.5,
                NormalMax = 5.5,
                StandardUnit = "g/dL",
                RangeDisplay = "3.5 - 5.5 g/dL",
                LowNote = "Low albumin; can point to dietary protein deficiency or liver/kidney fluid loss.",
                HighNote = "Slightly elevated; commonly a harmless sign of dehydration.",
                NormalNote = "Strong circulating protein reserves and liver synthetic function."
            },

            // Lipid Profile (Heart & Cardiovascular)
            new ReferenceEntry
            {
                Keywords = new string[] { "cholesterol", "total cholesterol" },
                DisplayName = "Total Cholesterol",
                Category = "Lipid Profile",
                Description = "Overall measure of all fatty cholesterol particles circulating in your bloodstream.",
                NormalMin = 120.0,
                NormalMax = 200.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 200 mg/dL",
                LowNote = "Very low cholesterol; typically benign.",
                HighNote = "High total cholesterol; can gradually contribute to arterial buildup. Diet review advised.",
                NormalNote = "Desirable cardiovascular cholesterol balance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "triglyceride", "triglycerides" },
                DisplayName = "Triglycerides",
                Category = "Lipid Profile",
                Description = "Blood fats stored from excess calories, refined sugars, or carbohydrates.",
                NormalMin = 50.0,
                NormalMax = 150.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 150 mg/dL",
                LowNote = "Desirable low fat level.",
                HighNote = "Elevated triglycerides; linked to heart risk. Limiting sweets and refined carbs helps quickly.",
                NormalNote = "Healthy blood fat levels within optimal cardiovascular range."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "ldl", "ldl cholesterol" },
                DisplayName = "LDL Cholesterol ('Bad')",
                Category = "Lipid Profile",
                Description = "Low-density lipoprotein; excess LDL can form plaque inside blood vessels.",
                NormalMin = 50.0,
                NormalMax = 100.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 100 mg/dL",
                LowNote = "Very low LDL; optimal for cardiovascular protection.",
                HighNote = "Above optimal limit (< 100). Lifestyle and dietary improvements recommended.",
                NormalNote = "Optimal heart-protective LDL concentration."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "hdl", "hdl cholesterol" },
                DisplayName = "HDL Cholesterol ('Good')",
                Category = "Lipid Profile",
                Description = "High-density lipoprotein; scavenges excess cholesterol and returns it to the liver.",
                NormalMin = 40.0,
                NormalMax = 80.0,
                StandardUnit = "mg/dL",
                RangeDisplay = ">= 40 mg/dL",
                LowNote = "HDL below 40; regular aerobic exercise and healthy fats (nuts, olive oil) help raise it.",
                HighNote = "High HDL; provides protective cardiovascular benefits.",
                NormalNote = "Favorable protective HDL levels."
            },

            // Electrolytes & Thyroid
            new ReferenceEntry
            {
                Keywords = new string[] { "tsh", "thyroid stimulating" },
                DisplayName = "TSH (Thyroid Function)",
                Category = "Hormones & Thyroid",
                Description = "Master pituitary hormone governing how fast your body burns energy.",
                NormalMin = 0.4,
                NormalMax = 4.0,
                StandardUnit = "mIU/L",
                RangeDisplay = "0.4 - 4.0 mIU/L",
                LowNote = "Low TSH; suggests overactive thyroid (hyperthyroidism). Discuss with doctor.",
                HighNote = "Elevated TSH; suggests underactive thyroid (hypothyroidism), which can cause lethargy or weight gain.",
                NormalNote = "Balanced thyroid hormone activity and stable metabolism."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "potassium" },
                DisplayName = "Serum Potassium",
                Category = "Electrolytes",
                Description = "Critical electrolyte managing heart rhythm, blood pressure, and muscle nerve signals.",
                NormalMin = 3.5,
                NormalMax = 5.1,
                StandardUnit = "mEq/L",
                RangeDisplay = "3.5 - 5.1 mEq/L",
                LowNote = "Low potassium; can trigger muscle cramps or weakness. Consult your physician.",
                HighNote = "Elevated potassium; can influence heart rhythm. Often linked to blood pressure drugs or kidneys.",
                NormalNote = "Electrolyte balance is in harmony for healthy cardiac rhythm."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "sodium" },
                DisplayName = "Serum Sodium",
                Category = "Electrolytes",
                Description = "Maintains optimal hydration balance, blood pressure, and nerve transmission.",
                NormalMin = 136.0,
                NormalMax = 145.0,
                StandardUnit = "mEq/L",
                RangeDisplay = "136 - 145 mEq/L",
                LowNote = "Mild hyponatremia; can relate to high water intake or specific medications.",
                HighNote = "High sodium; often associated with insufficient fluid intake or dehydration.",
                NormalNote = "Hydration and osmotic balance are well-regulated."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "calcium" },
                DisplayName = "Serum Calcium",
                Category = "Minerals & Bone",
                Description = "Vital mineral required for bone strength, muscle contraction, and heart beats.",
                NormalMin = 8.5,
                NormalMax = 10.5,
                StandardUnit = "mg/dL",
                RangeDisplay = "8.5 - 10.5 mg/dL",
                LowNote = "Below reference; check vitamin D status and dietary dairy/calcium intake.",
                HighNote = "Elevated calcium; discuss with physician to verify parathyroid or vitamin intake.",
                NormalNote = "Healthy circulating bone mineral levels."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "vitamin d", "vit d", "25-oh" },
                DisplayName = "Vitamin D (25-OH)",
                Category = "Vitamins",
                Description = "Essential hormone-vitamin for bone strength, calcium absorption, and immunity.",
                NormalMin = 30.0,
                NormalMax = 100.0,
                StandardUnit = "ng/mL",
                RangeDisplay = "30 - 100 ng/mL",
                LowNote = "Vitamin D insufficiency/deficiency; very common. Ask doctor about sunlight or supplements.",
                HighNote = "Above normal; monitor if you are taking high-dose vitamin D supplements.",
                NormalNote = "Strong immune and skeletal vitamin D protection."
            }
        };

        public static bool IsMedicalReportText(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return false;
            string lower = text.ToLowerInvariant();

            string[] medicalKeywords = new string[]
            {
                "report", "lab", "laboratory", "patient", "blood", "test", "specimen", "reference",
                "result", "doctor", "dr.", "hospital", "clinic", "pathology", "diagnostics",
                "serum", "plasma", "urine", "cbc", "biochemistry", "profile", "sample", "investigation",
                "hemoglobin", "glucose", "platelet", "creatinine", "cholesterol", "wbc", "rbc",
                "normal range", "units", "method", "observed value", "parameter", "clinical"
            };

            int hits = 0;
            foreach (string kw in medicalKeywords)
            {
                if (lower.Contains(kw))
                {
                    hits++;
                    if (hits >= 2) return true;
                }
            }
            return hits >= 2;
        }

        public static int CalculateVisualPercent(double val, double min, double max)
        {
            if (min <= 0 && max <= 0) return 50;

            if (min <= 0 && max > 0)
            {
                // Single threshold like "< 20"
                min = max * 0.3;
            }

            if (val >= min && val <= max)
            {
                double range = max - min;
                if (range <= 0) return 50;
                double ratio = (val - min) / range;
                return (int)Math.Round(35.0 + ratio * 30.0); // 35% - 65% is normal zone
            }
            else if (val < min)
            {
                double diff = min - val;
                double ratio = diff / (min > 0 ? min : 1.0);
                int pct = (int)Math.Round(35.0 - ratio * 30.0);
                if (pct < 6) pct = 6;
                return pct;
            }
            else // val > max
            {
                double diff = val - max;
                double ratio = diff / (max > 0 ? max : 1.0);
                int pct = (int)Math.Round(65.0 + ratio * 30.0);
                if (pct > 94) pct = 94;
                return pct;
            }
        }

        public static LabReportItem AnalyzeMetric(LabMetric m)
        {
            LabReportItem item = new LabReportItem();
            item.TestName = (m.Test ?? "Unknown Test").Trim();
            item.ValueStr = (m.Value ?? "").Trim();
            item.Unit = (m.Unit ?? "").Trim();
            item.Flag = (m.Flag ?? "").ToUpperInvariant();

            // Extract numeric value
            Match num = Regex.Match(item.ValueStr, @"\d+(\.\d+)?");
            if (num.Success)
            {
                double d;
                if (double.TryParse(num.Value, NumberStyles.Any, CultureInfo.InvariantCulture, out d))
                {
                    item.NumericValue = d;
                }
            }

            string testLower = item.TestName.ToLowerInvariant();
            ReferenceEntry matched = null;

            // Pass 1: Exact keyword match
            foreach (ReferenceEntry entry in Entries)
            {
                foreach (string kw in entry.Keywords)
                {
                    if (testLower == kw)
                    {
                        matched = entry;
                        break;
                    }
                }
                if (matched != null) break;
            }

            // Pass 2: Substring matching (checking longer/specific terms first, avoiding short false positives)
            if (matched == null)
            {
                if (testLower.Contains("hba1c") || testLower.Contains("glycated"))
                {
                    foreach (ReferenceEntry entry in Entries)
                    {
                        if (entry.DisplayName.Contains("HbA1c")) { matched = entry; break; }
                    }
                }
            }

            if (matched == null)
            {
                foreach (ReferenceEntry entry in Entries)
                {
                    foreach (string kw in entry.Keywords)
                    {
                        if (kw.Length > 3 && testLower.Contains(kw))
                        {
                            matched = entry;
                            break;
                        }
                    }
                    if (matched != null) break;
                }
            }

            if (matched != null)
            {
                item.TestName = matched.DisplayName;
                item.Category = matched.Category;
                item.PlainExplanation = matched.Description;
                item.NormalMin = matched.NormalMin;
                item.NormalMax = matched.NormalMax;
                item.ReferenceRangeStr = matched.RangeDisplay;
                if (string.IsNullOrWhiteSpace(item.Unit)) item.Unit = matched.StandardUnit;

                // Evaluate status
                if (item.Flag == "H" || (item.NumericValue > matched.NormalMax && matched.NormalMax > 0))
                {
                    item.Status = "High";
                    item.ImpactNote = matched.HighNote;
                }
                else if (item.Flag == "L" || (item.NumericValue < matched.NormalMin && matched.NormalMin > 0))
                {
                    item.Status = "Low";
                    item.ImpactNote = matched.LowNote;
                }
                else
                {
                    item.Status = "Normal";
                    item.ImpactNote = matched.NormalNote;
                }

                item.VisualPercentage = CalculateVisualPercent(item.NumericValue, matched.NormalMin, matched.NormalMax);
            }
            else
            {
                // Fallback for custom lab metrics
                item.Category = "General Biochemistry";
                item.PlainExplanation = "Diagnostic test parameter evaluated by clinical laboratory.";
                item.ReferenceRangeStr = string.IsNullOrWhiteSpace(m.ReferenceRange) ? "Consult Physician" : m.ReferenceRange;

                // Parse reference range if available
                double lo, hi;
                bool hasLo, hasHi;
                if (TryParseRange(item.ReferenceRangeStr, out lo, out hi, out hasLo, out hasHi))
                {
                    item.NormalMin = lo;
                    item.NormalMax = hi;
                    if (hasHi && item.NumericValue > hi)
                    {
                        item.Status = "High";
                        item.ImpactNote = "Value measured higher than standard report reference bounds.";
                    }
                    else if (hasLo && item.NumericValue < lo)
                    {
                        item.Status = "Low";
                        item.ImpactNote = "Value measured lower than standard report reference bounds.";
                    }
                    else
                    {
                        item.Status = "Normal";
                        item.ImpactNote = "Value lies within normal reported reference limits.";
                    }
                    item.VisualPercentage = CalculateVisualPercent(item.NumericValue, lo, hi);
                }
                else
                {
                    item.Status = (item.Flag == "H" ? "High" : (item.Flag == "L" ? "Low" : "Normal"));
                    item.ImpactNote = item.Status == "Normal" ? "Within standard parameters." : "Flagged on laboratory report.";
                    item.VisualPercentage = item.Status == "High" ? 85 : (item.Status == "Low" ? 15 : 50);
                }
            }

            return item;
        }

        private static bool TryParseRange(string r, out double lo, out double hi, out bool hasLo, out bool hasHi)
        {
            lo = 0; hi = 0; hasLo = false; hasHi = false;
            if (string.IsNullOrWhiteSpace(r)) return false;

            Match m = Regex.Match(r, @"<\s*(\d+(?:\.\d+)?)");
            if (m.Success) { hi = double.Parse(m.Groups[1].Value, CultureInfo.InvariantCulture); hasHi = true; return true; }

            m = Regex.Match(r, @">\s*(\d+(?:\.\d+)?)");
            if (m.Success) { lo = double.Parse(m.Groups[1].Value, CultureInfo.InvariantCulture); hasLo = true; return true; }

            m = Regex.Match(r, @"(\d+(?:\.\d+)?)\s*(?:-|to|–)\s*(\d+(?:\.\d+)?)", RegexOptions.IgnoreCase);
            if (m.Success)
            {
                lo = double.Parse(m.Groups[1].Value, CultureInfo.InvariantCulture);
                hi = double.Parse(m.Groups[2].Value, CultureInfo.InvariantCulture);
                hasLo = true; hasHi = true;
                return true;
            }
            return false;
        }

        public static LabReportAnalysisResult AnalyzeReport(string reportName, List<LabMetric> metrics, string rawOcr)
        {
            LabReportAnalysisResult result = new LabReportAnalysisResult();
            result.ReportName = string.IsNullOrWhiteSpace(reportName) ? "Clinical Laboratory Analysis" : reportName;
            result.RawOcrText = rawOcr ?? string.Empty;

            if (metrics == null || metrics.Count == 0)
            {
                // Check if text has medical keywords
                if (!IsMedicalReportText(rawOcr))
                {
                    result.IsValidReport = false;
                    result.ErrorMessage = "We could not detect medical laboratory parameters in this file. Please make sure to upload a clear clinical report (CBC, Blood Sugar, Thyroid, Lipid, or Liver/Kidney profile).";
                    return result;
                }
            }

            foreach (LabMetric m in metrics)
            {
                LabReportItem item = AnalyzeMetric(m);
                result.Items.Add(item);
            }

            result.TotalParameters = result.Items.Count;
            int normal = 0;
            int flagged = 0;
            List<string> flaggedNames = new List<string>();
            List<string> normalCategories = new List<string>();

            foreach (LabReportItem item in result.Items)
            {
                if (item.Status == "Normal")
                {
                    normal++;
                    if (!normalCategories.Contains(item.Category)) normalCategories.Add(item.Category);
                }
                else
                {
                    flagged++;
                    flaggedNames.Add(item.TestName + " (" + item.ValueStr + " " + item.Unit + " - " + item.Status + ")");
                }
            }

            result.NormalCount = normal;
            result.FlaggedCount = flagged;

            if (result.TotalParameters > 0)
            {
                result.HealthScore = (int)Math.Round((double)normal / result.TotalParameters * 100.0);
            }
            else
            {
                result.HealthScore = 70;
            }

            if (flagged == 0)
            {
                result.OverallStatusText = "All Parameters Normal";
                result.OverallStatusBadgeClass = "badge-status-normal";
                result.ExecutiveSummary = string.Format("Great news! All {0} recognized laboratory parameters are comfortably within optimal reference limits. Your bodily systems appear well-balanced.", result.TotalParameters);
                result.NormalFindingsText = "Every analyzed parameter—including cellular blood counts, metabolic markers, and organ filtration indices—reflects stable, healthy functioning.";
                result.CriticalConcernsText = "No abnormal findings or clinical flags were detected in this analysis.";
                result.ActionPlanText = "Continue maintaining your healthy lifestyle, staying well-hydrated, and following your regular annual health check-up routine.";
                result.DoctorQuestions.Add("Are there any preventative screenings or routine panels I should schedule for the upcoming year?");
                result.DoctorQuestions.Add("Do my dietary and physical activity habits match these balanced lab markers?");
            }
            else
            {
                result.OverallStatusText = string.Format("{0} Value(s) Need Review", flagged);
                result.OverallStatusBadgeClass = "badge-status-alert";
                result.ExecutiveSummary = string.Format("Your report has {0} test parameters outside the standard reference range ({1}). The remaining {2} parameters are healthy and normal.", flagged, string.Join(", ", flaggedNames.ToArray()), normal);
                result.NormalFindingsText = string.Format("{0} parameter(s) across {1} remain completely normal and healthy.", normal, string.Join(", ", normalCategories.ToArray()));
                result.CriticalConcernsText = string.Format("The following {0} test(s) showed out-of-range values: {1}. These may be temporary fluctuations, or relate to medication, hydration, or diet.", flagged, string.Join("; ", flaggedNames.ToArray()));
                result.ActionPlanText = "We recommend discussing these flagged values with your primary doctor. Bring a copy of this summary to your appointment for quick review.";
                result.DoctorQuestions.Add("What might be the primary cause of my flagged " + (flaggedNames.Count > 0 ? flaggedNames[0] : "values") + "?");
                result.DoctorQuestions.Add("Would you suggest a re-test in 4 to 8 weeks, or should we consider dosage/lifestyle adjustments now?");
                result.DoctorQuestions.Add("Are there any specific dietary modifications or supplements that can help stabilize these numbers?");
            }

            return result;
        }

        public static LabReportAnalysisResult GetSampleCbcReport()
        {
            List<LabMetric> sampleMetrics = new List<LabMetric>
            {
                new LabMetric { Test = "Hemoglobin", Value = "14.2", Unit = "g/dL", ReferenceRange = "13.0 - 17.0", Flag = "" },
                new LabMetric { Test = "WBC", Value = "7.8", Unit = "10^3/uL", ReferenceRange = "4.0 - 11.0", Flag = "" },
                new LabMetric { Test = "RBC", Value = "4.9", Unit = "10^6/uL", ReferenceRange = "4.5 - 5.5", Flag = "" },
                new LabMetric { Test = "Platelet", Value = "260", Unit = "10^3/uL", ReferenceRange = "150 - 410", Flag = "" },
                new LabMetric { Test = "Glucose", Value = "112", Unit = "mg/dL", ReferenceRange = "70 - 100", Flag = "H" },
                new LabMetric { Test = "HbA1c", Value = "5.9", Unit = "%", ReferenceRange = "< 5.7", Flag = "H" },
                new LabMetric { Test = "Creatinine", Value = "0.9", Unit = "mg/dL", ReferenceRange = "0.6 - 1.3", Flag = "" },
                new LabMetric { Test = "Cholesterol", Value = "188", Unit = "mg/dL", ReferenceRange = "< 200", Flag = "" },
                new LabMetric { Test = "SGPT", Value = "28", Unit = "U/L", ReferenceRange = "< 41", Flag = "" },
                new LabMetric { Test = "Potassium", Value = "4.3", Unit = "mEq/L", ReferenceRange = "3.5 - 5.1", Flag = "" },
                new LabMetric { Test = "Vitamin D", Value = "24.5", Unit = "ng/mL", ReferenceRange = "30.0 - 100.0", Flag = "L" }
            };

            string sampleOcr = "DR. PATHOLOGY CLINICAL LABORATORY REPORT\nPatient Name: John Doe (Demo)\nDate: " + DateTime.Now.ToString("dd MMM yyyy") + "\nTest: Complete Blood Count & Metabolic Panel\nHemoglobin: 14.2 g/dL\nWBC Count: 7.8 10^3/uL\nRBC: 4.9 10^6/uL\nPlatelet Count: 260 10^3/uL\nFasting Blood Glucose: 112 mg/dL (H)\nHbA1c: 5.9 % (H)\nSerum Creatinine: 0.9 mg/dL\nTotal Cholesterol: 188 mg/dL\nSGPT / ALT: 28 U/L\nPotassium: 4.3 mEq/L\nVitamin D: 24.5 ng/mL (L)";

            return AnalyzeReport("Sample Comprehensive Health Panel", sampleMetrics, sampleOcr);
        }
    }
}
