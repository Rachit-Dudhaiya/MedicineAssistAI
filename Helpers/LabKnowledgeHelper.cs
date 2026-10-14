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
        public bool IsNumeric { get; set; }
        public string Unit { get; set; }
        public string ReferenceRangeStr { get; set; }
        public double NormalMin { get; set; }
        public double NormalMax { get; set; }
        public string Status { get; set; } // "Normal", "High", "Low"
        public string Flag { get; set; }   // "H", "L", or ""
        public int VisualPercentage { get; set; } // 0 - 100
        public string PlainExplanation { get; set; }
        public string ImpactNote { get; set; }

        public LabReportItem()
        {
            IsNumeric = true;
            Flag = "";
            Status = "Normal";
            VisualPercentage = 50;
        }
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

        // Extracted clinical metadata from report headers
        public string PatientName { get; set; }
        public string PatientAgeGender { get; set; }
        public string ReferringDoctor { get; set; }
        public string LabName { get; set; }
        public string ReportDateStr { get; set; }
        public string Department { get; set; }

        public LabReportAnalysisResult()
        {
            Items = new List<LabReportItem>();
            DoctorQuestions = new List<string>();
            ScanDate = DateTime.Now;
            IsValidReport = true;
            ErrorMessage = string.Empty;
            PatientName = string.Empty;
            PatientAgeGender = string.Empty;
            ReferringDoctor = string.Empty;
            LabName = string.Empty;
            ReportDateStr = string.Empty;
            Department = string.Empty;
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
            public bool AllowQualitative;
        }

        private static readonly List<ReferenceEntry> Entries = new List<ReferenceEntry>
        {
            // ==========================================
            // Serology, Infection & Inflammation
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "c-reactive protein", "c reactive protein", "crp", "hs-crp", "hscrp" },
                DisplayName = "C-Reactive Protein (CRP)",
                Category = "Infection & Inflammation (Serology)",
                Description = "Acute-phase protein produced by the liver; clinical marker for infection and systemic inflammation.",
                NormalMin = 0.0,
                NormalMax = 6.0,
                StandardUnit = "mg/L",
                RangeDisplay = "< 6.00 mg/L (Negative)",
                LowNote = "Normal low baseline; indicates absence of active acute inflammation or bacterial infection.",
                HighNote = "Elevated CRP suggests active infection, tissue inflammation, or an autoimmune flare. Discuss with your physician.",
                NormalNote = "Optimal low concentration (< 6.0 mg/L). No acute inflammatory response detected.",
                AllowQualitative = true
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "rheumatoid factor", "ra factor", "rf factor" },
                DisplayName = "Rheumatoid Factor (RA)",
                Category = "Infection & Inflammation (Serology)",
                Description = "Autoantibody screening test for rheumatoid arthritis and connective tissue conditions.",
                NormalMin = 0.0,
                NormalMax = 14.0,
                StandardUnit = "IU/mL",
                RangeDisplay = "< 14.0 IU/mL (Negative)",
                LowNote = "Negative / normal baseline.",
                HighNote = "Positive RA Factor; common in rheumatoid arthritis. Recommend consultation with rheumatologist.",
                NormalNote = "Negative baseline; no autoimmune rheumatoid antibodies detected.",
                AllowQualitative = true
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "widal", "typhoid" },
                DisplayName = "Widal Test (Typhoid)",
                Category = "Infection & Inflammation (Serology)",
                Description = "Serological test screening for Salmonella typhi antibodies.",
                NormalMin = 0.0,
                NormalMax = 1.0,
                StandardUnit = "Titre",
                RangeDisplay = "Negative (< 1:80)",
                LowNote = "Negative; no active typhoid fever detected.",
                HighNote = "Significant antibody titer; suggests current or past Salmonella infection. Doctor consultation required.",
                NormalNote = "Non-reactive for Salmonella antibodies.",
                AllowQualitative = true
            },

            // ==========================================
            // Complete Blood Count (CBC)
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "hemoglobin", "haemoglobin", "hb", "hgb" },
                DisplayName = "Hemoglobin (Hb)",
                Category = "Complete Blood Count",
                Description = "Oxygen-carrying protein inside red blood cells transporting oxygen throughout your body.",
                NormalMin = 13.0,
                NormalMax = 17.0,
                StandardUnit = "g/dL",
                RangeDisplay = "13.0 - 17.0 g/dL",
                LowNote = "Lower than normal; frequently associated with anemia, fatigue, or low dietary iron.",
                HighNote = "Above normal; can indicate dehydration, smoking, or living at higher altitudes.",
                NormalNote = "Optimal oxygen-carrying capacity in your circulation."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "total wbc", "wbc count", "leucocyte count", "leukocyte count", "tlc", "white blood", "wbc" },
                DisplayName = "Total WBC Count (TLC)",
                Category = "Complete Blood Count",
                Description = "Primary immune defense cells fighting off bacterial and viral infections.",
                NormalMin = 4.0,
                NormalMax = 11.0,
                StandardUnit = "10^3/uL",
                RangeDisplay = "4.0 - 11.0 x10^3/uL",
                LowNote = "Slightly low white cell count; can occur following viral recovery or lowered immune reserves.",
                HighNote = "Elevated white cells; commonly indicates your body is actively fighting an infection or inflammation.",
                NormalNote = "Balanced immune defense with normal white cell count."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "total rbc", "rbc count", "erythrocyte count", "red blood", "rbc" },
                DisplayName = "Total RBC Count",
                Category = "Complete Blood Count",
                Description = "The concentration of oxygen-carrying red blood cells in your bloodstream.",
                NormalMin = 4.5,
                NormalMax = 5.5,
                StandardUnit = "10^6/uL",
                RangeDisplay = "4.5 - 5.5 x10^6/uL",
                LowNote = "Red blood cell count below reference; recommend reviewing with doctor.",
                HighNote = "Elevated RBC count; can be linked to hydration or respiratory factors.",
                NormalNote = "Circulating red blood cell volume is in a healthy range."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "platelet count", "platelets", "thrombocyte", "platelet" },
                DisplayName = "Platelet Count",
                Category = "Complete Blood Count",
                Description = "Specialized blood cells that clump together to form clots and stop bleeding.",
                NormalMin = 150.0,
                NormalMax = 410.0,
                StandardUnit = "10^3/uL",
                RangeDisplay = "150 - 410 x10^3/uL",
                LowNote = "Platelet level is below normal; doctor can verify if viral strain, fever, or medication contributed.",
                HighNote = "Platelets above normal range; often a reaction to acute inflammation or recovery.",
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
                LowNote = "Minimal baseline inflammation.",
                HighNote = "Elevated ESR; indicates temporary or chronic inflammatory response.",
                NormalNote = "No elevated inflammatory markers detected."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "hematocrit", "haematocrit", "pcv", "hct" },
                DisplayName = "Hematocrit (PCV)",
                Category = "Complete Blood Count",
                Description = "Percentage proportion of red blood cells in your total blood volume.",
                NormalMin = 40.0,
                NormalMax = 50.0,
                StandardUnit = "%",
                RangeDisplay = "40.0 - 50.0 %",
                LowNote = "Low proportion of red blood cells; often parallels hemoglobin levels.",
                HighNote = "Elevated hematocrit; common when mildly dehydrated.",
                NormalNote = "Well-balanced blood volume composition."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "mcv", "mean corpuscular volume" },
                DisplayName = "MCV (Red Cell Size)",
                Category = "Complete Blood Count",
                Description = "Measures the average physical size of your red blood cells.",
                NormalMin = 80.0,
                NormalMax = 100.0,
                StandardUnit = "fL",
                RangeDisplay = "80 - 100 fL",
                LowNote = "Microcytic (smaller) red cells; classic feature of iron deficiency.",
                HighNote = "Macrocytic (larger) red cells; often points to Vitamin B12 or folate deficiency.",
                NormalNote = "Red blood cells are optimal standard size (normocytic)."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "mch", "mean corpuscular hemoglobin" },
                DisplayName = "MCH",
                Category = "Complete Blood Count",
                Description = "The average weight of hemoglobin inside an individual red blood cell.",
                NormalMin = 27.0,
                NormalMax = 33.0,
                StandardUnit = "pg",
                RangeDisplay = "27 - 33 pg",
                LowNote = "Hypochromic cells; often correlates with iron deficiency.",
                HighNote = "Elevated MCH; parallels macrocytic cells.",
                NormalNote = "Normal hemoglobin content per cell."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "mchc" },
                DisplayName = "MCHC",
                Category = "Complete Blood Count",
                Description = "Average concentration of hemoglobin in a given volume of red blood cells.",
                NormalMin = 32.0,
                NormalMax = 36.0,
                StandardUnit = "g/dL",
                RangeDisplay = "32 - 36 g/dL",
                LowNote = "Below reference range; indicates hypochromia.",
                HighNote = "Above reference bounds; occasionally seen in spherocytosis.",
                NormalNote = "Normal intracellular hemoglobin saturation."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "rdw", "rdw-cv", "red cell distribution" },
                DisplayName = "RDW (Red Cell Variation)",
                Category = "Complete Blood Count",
                Description = "Measures the amount of variation in size of your red blood cells.",
                NormalMin = 11.5,
                NormalMax = 14.5,
                StandardUnit = "%",
                RangeDisplay = "11.5 - 14.5 %",
                LowNote = "Uniform cell size.",
                HighNote = "High RDW (anisocytosis); common in developing iron or nutritional deficiency.",
                NormalNote = "Healthy uniform red blood cell sizing."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "neutrophils", "polymorphs" },
                DisplayName = "Neutrophils (DLC)",
                Category = "Complete Blood Count",
                Description = "Primary white blood cells that respond first to bacterial infections.",
                NormalMin = 40.0,
                NormalMax = 70.0,
                StandardUnit = "%",
                RangeDisplay = "40 - 70 %",
                LowNote = "Neutropenia; may reduce resistance to bacterial strains.",
                HighNote = "Neutrophilia; common with active bacterial infections, stress, or inflammation.",
                NormalNote = "Healthy first-line bacterial defense level."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "lymphocytes" },
                DisplayName = "Lymphocytes (DLC)",
                Category = "Complete Blood Count",
                Description = "White blood cells that produce antibodies and defend against viral infections.",
                NormalMin = 20.0,
                NormalMax = 40.0,
                StandardUnit = "%",
                RangeDisplay = "20 - 40 %",
                LowNote = "Lower lymphocytes; common during acute stress or steroid medication.",
                HighNote = "Lymphocytosis; classic response to common viral infections.",
                NormalNote = "Balanced viral and antibody immune reserves."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "eosinophils" },
                DisplayName = "Eosinophils (DLC)",
                Category = "Complete Blood Count",
                Description = "White blood cells active during allergic reactions and parasitic defenses.",
                NormalMin = 1.0,
                NormalMax = 6.0,
                StandardUnit = "%",
                RangeDisplay = "1 - 6 %",
                LowNote = "Normal low baseline.",
                HighNote = "Eosinophilia; commonly linked to allergies, asthma, skin reactions, or seasonal changes.",
                NormalNote = "No elevated allergic or inflammatory activity."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "monocytes" },
                DisplayName = "Monocytes (DLC)",
                Category = "Complete Blood Count",
                Description = "Large white cells that clean up cellular debris and fight chronic infections.",
                NormalMin = 2.0,
                NormalMax = 8.0,
                StandardUnit = "%",
                RangeDisplay = "2 - 8 %",
                LowNote = "Normal baseline.",
                HighNote = "Elevated monocytes; common in recovering infections or chronic inflammation.",
                NormalNote = "Normal cellular scavenger count."
            },

            // ==========================================
            // Metabolic & Diabetes
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "fasting blood glucose", "fasting glucose", "fasting blood sugar", "fbs" },
                DisplayName = "Fasting Blood Glucose",
                Category = "Metabolic & Diabetes",
                Description = "Energy sugar circulating in your bloodstream after an overnight fast (8-10 hours).",
                NormalMin = 70.0,
                NormalMax = 100.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "70 - 100 mg/dL",
                LowNote = "Mild hypoglycemia; can cause lightheadedness or trembling if symptomatic.",
                HighNote = "100-125 mg/dL indicates prediabetes; 126+ suggests diabetes. Dietary review advised.",
                NormalNote = "Optimal fasting glucose regulation."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "post prandial", "ppbs", "glucose pp", "pp blood sugar" },
                DisplayName = "Post Prandial Glucose (PPBS)",
                Category = "Metabolic & Diabetes",
                Description = "Blood sugar measured 2 hours following a meal.",
                NormalMin = 70.0,
                NormalMax = 140.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "70 - 140 mg/dL",
                LowNote = "Normal low clearance.",
                HighNote = "140-199 mg/dL is impaired glucose tolerance; 200+ indicates diabetic response.",
                NormalNote = "Effective post-meal insulin response and carbohydrate clearance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "random blood sugar", "rbs", "random glucose", "blood glucose", "glucose" },
                DisplayName = "Random Blood Glucose",
                Category = "Metabolic & Diabetes",
                Description = "Blood sugar level taken at any random time without fasting.",
                NormalMin = 70.0,
                NormalMax = 140.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "70 - 140 mg/dL",
                LowNote = "Low random sugar; check with doctor if symptomatic.",
                HighNote = "Elevated sugar level; recommend confirming with fasting glucose and HbA1c.",
                NormalNote = "Balanced circulating glucose."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "hba1c", "glycated hemoglobin", "glycosylated" },
                DisplayName = "HbA1c (3-Month Sugar)",
                Category = "Metabolic & Diabetes",
                Description = "Gold-standard test measuring your average blood sugar over the preceding 90 days.",
                NormalMin = 4.0,
                NormalMax = 5.7,
                StandardUnit = "%",
                RangeDisplay = "< 5.7 %",
                LowNote = "Normal healthy insulin sensitivity.",
                HighNote = "5.7 - 6.4% indicates prediabetes; 6.5%+ indicates diabetes. Lifestyle and dietary consultation recommended.",
                NormalNote = "Excellent 90-day glycemic control within non-diabetic range."
            },

            // ==========================================
            // Kidney Function (KFT / RFT)
            // ==========================================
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
                Keywords = new string[] { "blood urea", "urea" },
                DisplayName = "Blood Urea",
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
                Keywords = new string[] { "bun", "urea nitrogen" },
                DisplayName = "Blood Urea Nitrogen (BUN)",
                Category = "Kidney Function (KFT)",
                Description = "Nitrogen portion of blood urea cleared by renal filtration.",
                NormalMin = 7.0,
                NormalMax = 20.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "7 - 20 mg/dL",
                LowNote = "Normal baseline.",
                HighNote = "Elevated BUN; linked to hydration status or kidney filtration.",
                NormalNote = "Optimal nitrogen clearance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "uric acid", "serum uric acid" },
                DisplayName = "Serum Uric Acid",
                Category = "Kidney Function (KFT)",
                Description = "Byproduct of purine breakdown; high levels can crystallize in joints (gout).",
                NormalMin = 3.5,
                NormalMax = 7.2,
                StandardUnit = "mg/dL",
                RangeDisplay = "3.5 - 7.2 mg/dL",
                LowNote = "Within benign low range.",
                HighNote = "High uric acid; risk of gout or renal stones. Increase daily hydration and limit high-purine foods.",
                NormalNote = "Purine metabolism is well-balanced."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "egfr", "gfr", "glomerular filtration" },
                DisplayName = "eGFR (Filtration Rate)",
                Category = "Kidney Function (KFT)",
                Description = "Calculated estimate of how efficiently kidneys filter waste from the bloodstream.",
                NormalMin = 90.0,
                NormalMax = 130.0,
                StandardUnit = "mL/min/1.73m2",
                RangeDisplay = "> 90 mL/min/1.73m2",
                LowNote = "eGFR below 90 suggests mild to moderate reduction in renal filtering efficiency.",
                HighNote = "Optimal high filtration.",
                NormalNote = "Full, robust kidney filtration capacity."
            },

            // ==========================================
            // Liver Function (LFT)
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "sgpt", "alt", "alanine aminotransferase" },
                DisplayName = "SGPT / ALT (Liver Enzyme)",
                Category = "Liver Function (LFT)",
                Description = "Enzyme inside liver cells that helps convert food into energy.",
                NormalMin = 0.0,
                NormalMax = 41.0,
                StandardUnit = "U/L",
                RangeDisplay = "< 41 U/L",
                LowNote = "Normal baseline enzyme activity.",
                HighNote = "Elevated ALT; signals liver irritation, which may be linked to fatty liver, medication, or alcohol.",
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
                HighNote = "Elevated AST; can occur in liver irritation or following strenuous physical exercise.",
                NormalNote = "Normal cellular enzyme balance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "total bilirubin", "serum bilirubin", "bilirubin total", "bilirubin" },
                DisplayName = "Total Bilirubin",
                Category = "Liver Function (LFT)",
                Description = "Yellow pigment formed by the natural breakdown of older red blood cells.",
                NormalMin = 0.2,
                NormalMax = 1.2,
                StandardUnit = "mg/dL",
                RangeDisplay = "0.2 - 1.2 mg/dL",
                LowNote = "Normal low clearance.",
                HighNote = "Elevated bilirubin; can cause mild jaundice (yellowing of eyes). Clinical evaluation advised.",
                NormalNote = "Smooth bile clearance and liver processing."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "direct bilirubin", "conjugated bilirubin" },
                DisplayName = "Direct Bilirubin",
                Category = "Liver Function (LFT)",
                Description = "Bilirubin converted by the liver into water-soluble form for bile excretion.",
                NormalMin = 0.0,
                NormalMax = 0.3,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 0.3 mg/dL",
                LowNote = "Normal low baseline.",
                HighNote = "Elevated direct bilirubin; may suggest biliary tract congestion or sluggish bile flow.",
                NormalNote = "Optimal biliary drainage."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "alkaline phosphatase", "alp", "alk phos" },
                DisplayName = "Alkaline Phosphatase (ALP)",
                Category = "Liver Function (LFT)",
                Description = "Enzyme related to the bile ducts in the liver and bone metabolism.",
                NormalMin = 30.0,
                NormalMax = 120.0,
                StandardUnit = "U/L",
                RangeDisplay = "30 - 120 U/L",
                LowNote = "Normal baseline.",
                HighNote = "Elevated ALP; can reflect bile flow issues or increased bone turnover.",
                NormalNote = "Normal bile duct and skeletal enzyme activity."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "total protein", "protein total" },
                DisplayName = "Total Protein",
                Category = "Liver Function (LFT)",
                Description = "Total amount of albumin and globulin proteins in your blood plasma.",
                NormalMin = 6.0,
                NormalMax = 8.3,
                StandardUnit = "g/dL",
                RangeDisplay = "6.0 - 8.3 g/dL",
                LowNote = "Low protein; can suggest nutritional deficiency or liver/kidney loss.",
                HighNote = "Elevated protein; commonly due to mild dehydration or chronic immune activity.",
                NormalNote = "Healthy total circulating protein level."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "serum albumin", "albumin" },
                DisplayName = "Serum Albumin",
                Category = "Liver Function (LFT)",
                Description = "Essential protein produced by the liver that keeps fluid inside blood vessels.",
                NormalMin = 3.5,
                NormalMax = 5.5,
                StandardUnit = "g/dL",
                RangeDisplay = "3.5 - 5.5 g/dL",
                LowNote = "Low albumin; can point to dietary protein deficiency or fluid retention.",
                HighNote = "Slightly elevated; harmless sign of dehydration.",
                NormalNote = "Strong circulating protein reserves and liver synthetic function."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "serum globulin", "globulin" },
                DisplayName = "Serum Globulin",
                Category = "Liver Function (LFT)",
                Description = "Group of immune proteins including antibodies produced by immune organs.",
                NormalMin = 2.0,
                NormalMax = 3.5,
                StandardUnit = "g/dL",
                RangeDisplay = "2.0 - 3.5 g/dL",
                LowNote = "Normal baseline.",
                HighNote = "High globulin; can reflect chronic antibody production or inflammatory response.",
                NormalNote = "Healthy immune antibody concentration."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "a/g ratio", "ag ratio", "albumin/globulin" },
                DisplayName = "A/G Ratio",
                Category = "Liver Function (LFT)",
                Description = "Ratio comparing serum albumin to globulin proteins.",
                NormalMin = 1.2,
                NormalMax = 2.2,
                StandardUnit = "Ratio",
                RangeDisplay = "1.2 - 2.2",
                LowNote = "Low A/G ratio; often indicates relatively higher immune globulin or lower albumin.",
                HighNote = "Higher ratio; generally benign.",
                NormalNote = "Balanced protein ratio."
            },

            // ==========================================
            // Lipid Profile (Heart & Cardiovascular)
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "total cholesterol", "serum cholesterol", "cholesterol" },
                DisplayName = "Total Cholesterol",
                Category = "Lipid Profile",
                Description = "Overall measure of all fatty cholesterol particles circulating in your bloodstream.",
                NormalMin = 120.0,
                NormalMax = 200.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 200 mg/dL",
                LowNote = "Very low cholesterol; typically benign.",
                HighNote = "High total cholesterol; can gradually contribute to arterial buildup. Diet and exercise review advised.",
                NormalNote = "Desirable cardiovascular cholesterol balance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "triglycerides", "triglyceride" },
                DisplayName = "Triglycerides",
                Category = "Lipid Profile",
                Description = "Blood fats stored from excess calories, refined sugars, or carbohydrates.",
                NormalMin = 50.0,
                NormalMax = 150.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 150 mg/dL",
                LowNote = "Desirable low fat level.",
                HighNote = "Elevated triglycerides; linked to heart risk. Limiting refined carbs and alcohol helps rapidly.",
                NormalNote = "Healthy blood fat levels within optimal cardiovascular range."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "hdl cholesterol", "hdl" },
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
            new ReferenceEntry
            {
                Keywords = new string[] { "ldl cholesterol", "ldl" },
                DisplayName = "LDL Cholesterol ('Bad')",
                Category = "Lipid Profile",
                Description = "Low-density lipoprotein; excess LDL can form plaque inside blood vessels.",
                NormalMin = 50.0,
                NormalMax = 100.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "< 100 mg/dL",
                LowNote = "Very low LDL; optimal for cardiovascular protection.",
                HighNote = "Above optimal limit (< 100). Lifestyle, dietary adjustments, or medication review recommended.",
                NormalNote = "Optimal heart-protective LDL concentration."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "vldl cholesterol", "vldl" },
                DisplayName = "VLDL Cholesterol",
                Category = "Lipid Profile",
                Description = "Very low-density lipoprotein carrying triglycerides through circulation.",
                NormalMin = 10.0,
                NormalMax = 30.0,
                StandardUnit = "mg/dL",
                RangeDisplay = "10 - 30 mg/dL",
                LowNote = "Normal low baseline.",
                HighNote = "Elevated VLDL; closely parallels high triglyceride levels.",
                NormalNote = "Normal circulating VLDL."
            },

            // ==========================================
            // Hormones & Thyroid
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "tsh", "thyroid stimulating" },
                DisplayName = "TSH (Thyroid Function)",
                Category = "Hormones & Thyroid",
                Description = "Master pituitary hormone governing how fast your body metabolizes energy.",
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
                Keywords = new string[] { "total t3", "triiodothyronine" },
                DisplayName = "Total T3",
                Category = "Hormones & Thyroid",
                Description = "Active thyroid hormone regulating body temperature and metabolism.",
                NormalMin = 0.8,
                NormalMax = 2.0,
                StandardUnit = "ng/mL",
                RangeDisplay = "0.8 - 2.0 ng/mL",
                LowNote = "Low T3; can occur in hypothyroidism or chronic illness.",
                HighNote = "Elevated T3; consistent with hyperthyroid state.",
                NormalNote = "Healthy circulating T3 hormone balance."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "total t4", "thyroxine" },
                DisplayName = "Total T4",
                Category = "Hormones & Thyroid",
                Description = "Primary hormone secreted by the thyroid gland.",
                NormalMin = 4.8,
                NormalMax = 12.0,
                StandardUnit = "ug/dL",
                RangeDisplay = "4.8 - 12.0 ug/dL",
                LowNote = "Low T4; reflects underactive thyroid.",
                HighNote = "Elevated T4; reflects overactive thyroid.",
                NormalNote = "Balanced thyroid gland production."
            },

            // ==========================================
            // Electrolytes & Minerals
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "potassium", "serum potassium" },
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
                Keywords = new string[] { "sodium", "serum sodium" },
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
                Keywords = new string[] { "calcium", "serum calcium" },
                DisplayName = "Serum Calcium",
                Category = "Minerals & Bone",
                Description = "Vital mineral required for bone strength, muscle contraction, and heart beats.",
                NormalMin = 8.5,
                NormalMax = 10.5,
                StandardUnit = "mg/dL",
                RangeDisplay = "8.5 - 10.5 mg/dL",
                LowNote = "Below reference; check vitamin D status and dietary calcium intake.",
                HighNote = "Elevated calcium; discuss with physician to verify parathyroid or vitamin intake.",
                NormalNote = "Healthy circulating bone mineral levels."
            },

            // ==========================================
            // Vitamins & Iron
            // ==========================================
            new ReferenceEntry
            {
                Keywords = new string[] { "vitamin d", "vit d", "25-oh" },
                DisplayName = "Vitamin D (25-OH)",
                Category = "Vitamins & Iron",
                Description = "Essential hormone-vitamin for bone strength, calcium absorption, and immunity.",
                NormalMin = 30.0,
                NormalMax = 100.0,
                StandardUnit = "ng/mL",
                RangeDisplay = "30 - 100 ng/mL",
                LowNote = "Vitamin D insufficiency/deficiency; very common. Ask doctor about sunlight or supplements.",
                HighNote = "Above normal; monitor if you are taking high-dose vitamin D supplements.",
                NormalNote = "Strong immune and skeletal vitamin D protection."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "vitamin b12", "vit b12", "b12", "cyanocobalamin" },
                DisplayName = "Vitamin B12",
                Category = "Vitamins & Iron",
                Description = "Vital for nerve tissue health, brain function, and red blood cell production.",
                NormalMin = 200.0,
                NormalMax = 900.0,
                StandardUnit = "pg/mL",
                RangeDisplay = "200 - 900 pg/mL",
                LowNote = "Vitamin B12 deficiency; can cause numbness, tingling, or fatigue. Discuss supplementation with doctor.",
                HighNote = "Elevated B12; common with multivitamin supplementation.",
                NormalNote = "Adequate neurological and hematologic B12 reserves."
            },
            new ReferenceEntry
            {
                Keywords = new string[] { "ferritin", "serum ferritin" },
                DisplayName = "Serum Ferritin",
                Category = "Vitamins & Iron",
                Description = "Protein that stores iron inside your body's cells for future use.",
                NormalMin = 15.0,
                NormalMax = 300.0,
                StandardUnit = "ng/mL",
                RangeDisplay = "15 - 300 ng/mL",
                LowNote = "Low ferritin; indicates depleted iron stores even if hemoglobin is borderline normal.",
                HighNote = "Elevated ferritin; can occur during acute inflammation or high iron intake.",
                NormalNote = "Healthy iron storage reserves."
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
                "hemoglobin", "glucose", "platelet", "creatinine", "cholesterol", "wbc", "rbc", "crp",
                "normal range", "units", "method", "observed value", "parameter", "clinical", "serology"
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
                // Single threshold like "< 6.00" or "< 200"
                min = max * 0.2;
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
                    item.IsNumeric = true;
                }
            }
            else
            {
                item.IsNumeric = false;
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

            // Pass 2: Substring matching
            if (matched == null)
            {
                foreach (ReferenceEntry entry in Entries)
                {
                    foreach (string kw in entry.Keywords)
                    {
                        if (kw.Length >= 3 && (testLower.Contains(kw) || kw.Contains(testLower)))
                        {
                            matched = entry;
                            break;
                        }
                    }
                    if (matched != null) break;
                }
            }

            string qualitativeUpper = (m.QualitativeResult ?? item.ValueStr ?? "").ToUpperInvariant();

            if (matched != null)
            {
                item.TestName = matched.DisplayName;
                item.Category = matched.Category;
                item.PlainExplanation = matched.Description;
                item.NormalMin = matched.NormalMin;
                item.NormalMax = matched.NormalMax;
                item.ReferenceRangeStr = string.IsNullOrWhiteSpace(m.ReferenceRange) ? matched.RangeDisplay : m.ReferenceRange;
                if (string.IsNullOrWhiteSpace(item.Unit)) item.Unit = matched.StandardUnit;

                // 1. Check qualitative first if applicable
                if (qualitativeUpper.Contains("NEGATIVE") || qualitativeUpper.Contains("NON-REACTIVE") || qualitativeUpper.Contains("NON REACTIVE") || qualitativeUpper.Contains("NIL") || qualitativeUpper.Contains("NORMAL") || qualitativeUpper.Contains("ABSENT") || qualitativeUpper.Contains("CLEAR"))
                {
                    item.Status = "Normal";
                    item.ImpactNote = matched.NormalNote;
                    item.VisualPercentage = item.NumericValue > 0 ? CalculateVisualPercent(item.NumericValue, matched.NormalMin, matched.NormalMax) : 50;
                }
                else if (qualitativeUpper.Contains("POSITIVE") || qualitativeUpper.Contains("REACTIVE"))
                {
                    item.Status = "High";
                    item.ImpactNote = matched.HighNote;
                    item.VisualPercentage = 85;
                }
                // 2. Numeric evaluation
                else if (item.Flag == "H" || (item.NumericValue > matched.NormalMax && matched.NormalMax > 0))
                {
                    item.Status = "High";
                    item.ImpactNote = matched.HighNote;
                    item.VisualPercentage = CalculateVisualPercent(item.NumericValue, matched.NormalMin, matched.NormalMax);
                }
                else if (item.Flag == "L" || (item.NumericValue < matched.NormalMin && matched.NormalMin > 0))
                {
                    item.Status = "Low";
                    item.ImpactNote = matched.LowNote;
                    item.VisualPercentage = CalculateVisualPercent(item.NumericValue, matched.NormalMin, matched.NormalMax);
                }
                else
                {
                    item.Status = "Normal";
                    item.ImpactNote = matched.NormalNote;
                    item.VisualPercentage = CalculateVisualPercent(item.NumericValue, matched.NormalMin, matched.NormalMax);
                }
            }
            else
            {
                // Fallback for custom lab metrics
                item.Category = "General Clinical Chemistry";
                item.PlainExplanation = "Diagnostic parameter evaluated by clinical laboratory.";
                item.ReferenceRangeStr = string.IsNullOrWhiteSpace(m.ReferenceRange) ? "Consult Physician" : m.ReferenceRange;

                if (qualitativeUpper.Contains("NEGATIVE") || qualitativeUpper.Contains("NON-REACTIVE") || qualitativeUpper.Contains("NIL") || qualitativeUpper.Contains("NORMAL"))
                {
                    item.Status = "Normal";
                    item.ImpactNote = "Qualitative measurement reported as negative/normal.";
                    item.VisualPercentage = 50;
                }
                else if (qualitativeUpper.Contains("POSITIVE") || qualitativeUpper.Contains("REACTIVE"))
                {
                    item.Status = "High";
                    item.ImpactNote = "Qualitative measurement reported as reactive/positive.";
                    item.VisualPercentage = 85;
                }
                else
                {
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
                        item.ImpactNote = item.Status == "Normal" ? "Within reported parameters." : "Flagged on laboratory report.";
                        item.VisualPercentage = item.Status == "High" ? 85 : (item.Status == "Low" ? 15 : 50);
                    }
                }
            }

            return item;
        }

        private static bool TryParseRange(string r, out double lo, out double hi, out bool hasLo, out bool hasHi)
        {
            lo = 0; hi = 0; hasLo = false; hasHi = false;
            if (string.IsNullOrWhiteSpace(r)) return false;

            Match m = Regex.Match(r, @"<\s*=?\s*(\d+(?:\.\d+)?)");
            if (m.Success) { hi = double.Parse(m.Groups[1].Value, CultureInfo.InvariantCulture); hasHi = true; return true; }

            m = Regex.Match(r, @">\s*=?\s*(\d+(?:\.\d+)?)");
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
            result.RawOcrText = rawOcr ?? string.Empty;

            // Extract metadata from OCR headers
            ReportMetadata meta = OcrHelper.ExtractReportMetadata(result.RawOcrText);
            result.PatientName = meta.PatientName;
            result.PatientAgeGender = meta.AgeGender;
            result.ReferringDoctor = meta.ReferringDoctor;
            result.LabName = meta.LabName;
            result.ReportDateStr = meta.ReportDate;
            result.Department = meta.Department;

            // Default report title logic
            if (string.IsNullOrWhiteSpace(reportName))
            {
                if (!string.IsNullOrWhiteSpace(result.LabName) && !string.IsNullOrWhiteSpace(result.Department))
                {
                    result.ReportName = result.LabName + " - " + result.Department;
                }
                else if (!string.IsNullOrWhiteSpace(result.PatientName))
                {
                    result.ReportName = result.PatientName + "'s Clinical Report";
                }
                else
                {
                    result.ReportName = "Diagnostic Laboratory Analysis";
                }
            }
            else
            {
                result.ReportName = reportName;
            }

            if (metrics == null || metrics.Count == 0)
            {
                if (!IsMedicalReportText(rawOcr))
                {
                    result.IsValidReport = false;
                    result.ErrorMessage = "We could not detect recognizable medical laboratory parameters in this file. Please make sure to upload a clear clinical report (CBC, Blood Sugar, Serology, Thyroid, Lipid, or Liver/Kidney profile).";
                    return result;
                }

                // Medical text found, but no discrete table rows parsed
                result.TotalParameters = 0;
                result.NormalCount = 0;
                result.FlaggedCount = 0;
                result.HealthScore = 0;
                result.OverallStatusText = "Report Scanned • Review Raw Text Below";
                result.OverallStatusBadgeClass = "badge-status-alert";
                result.ExecutiveSummary = "Text was extracted from your report, but standard tabular lab test rows could not be matched automatically. Expand 'View Raw Extracted Text' below to review all scanned content, or try uploading a closer photo of the test results section.";
                result.NormalFindingsText = "OCR successfully read text lines from your uploaded document.";
                result.CriticalConcernsText = "No structured numerical test values were confirmed automatically.";
                result.ActionPlanText = "Review the raw text box below, or consider testing one of the built-in clinical sample reports.";
                result.DoctorQuestions.Add("Could you help interpret the specific values listed on my physical laboratory printout?");
                return result;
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
                    string displayVal = !string.IsNullOrWhiteSpace(item.ValueStr) ? item.ValueStr : item.Status;
                    flaggedNames.Add(item.TestName + " (" + displayVal + " " + item.Unit + " - " + item.Status + ")");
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
                result.HealthScore = 100;
            }

            if (flagged == 0)
            {
                result.OverallStatusText = "All Parameters Normal";
                result.OverallStatusBadgeClass = "badge-status-normal";
                result.ExecutiveSummary = string.Format("Great news! All {0} recognized clinical parameter(s) fall comfortably within healthy reference boundaries. Your tested biomarkers reflect stable, normal physiological function.", result.TotalParameters);
                result.NormalFindingsText = string.Format("Analyzed parameter(s) across {0} are completely normal, showing healthy balance.", string.Join(", ", normalCategories.ToArray()));
                result.CriticalConcernsText = "No abnormal findings or elevated clinical flags were observed in this analysis.";
                result.ActionPlanText = "Continue maintaining your healthy lifestyle, drinking adequate water, and following your regular routine health check-up schedule.";
                result.DoctorQuestions.Add("Do my healthy results suggest I can maintain my current dietary and activity routine?");
                result.DoctorQuestions.Add("Are there any additional preventative screenings recommended for my age group?");
            }
            else
            {
                result.OverallStatusText = string.Format("{0} Parameter(s) Need Review", flagged);
                result.OverallStatusBadgeClass = "badge-status-alert";
                result.ExecutiveSummary = string.Format("Your report shows {0} test parameter(s) outside standard reference boundaries ({1}). The remaining {2} parameter(s) are completely healthy and normal.", flagged, string.Join(", ", flaggedNames.ToArray()), normal);
                result.NormalFindingsText = string.Format("{0} parameter(s) across {1} remain completely normal and healthy.", normal, string.Join(", ", normalCategories.ToArray()));
                result.CriticalConcernsText = string.Format("Flagged parameter(s): {0}. These out-of-range values may be temporary fluctuations, or relate to medication, hydration, or diet.", string.Join("; ", flaggedNames.ToArray()));
                result.ActionPlanText = "We recommend discussing these specific flagged values with your physician. Bring a copy of this analysis to your appointment for quick consultation.";
                result.DoctorQuestions.Add("What is the most likely cause of my flagged " + (flaggedNames.Count > 0 ? flaggedNames[0] : "values") + "?");
                result.DoctorQuestions.Add("Would you suggest a follow-up test in 4 to 8 weeks, or should we consider dosage/lifestyle adjustments now?");
                result.DoctorQuestions.Add("Are there any specific dietary modifications that can help stabilize these numbers?");
            }

            return result;
        }

        public static LabReportAnalysisResult GetSampleCbcReport()
        {
            List<LabMetric> sampleMetrics = new List<LabMetric>
            {
                new LabMetric { Test = "Hemoglobin (Hb)", Value = "14.2", Unit = "g/dL", ReferenceRange = "13.0 - 17.0", Flag = "" },
                new LabMetric { Test = "Total WBC Count (TLC)", Value = "7.8", Unit = "10^3/uL", ReferenceRange = "4.0 - 11.0", Flag = "" },
                new LabMetric { Test = "Total RBC Count", Value = "4.9", Unit = "10^6/uL", ReferenceRange = "4.5 - 5.5", Flag = "" },
                new LabMetric { Test = "Platelet Count", Value = "260", Unit = "10^3/uL", ReferenceRange = "150 - 410", Flag = "" },
                new LabMetric { Test = "Hematocrit (PCV)", Value = "43.5", Unit = "%", ReferenceRange = "40.0 - 50.0", Flag = "" },
                new LabMetric { Test = "Neutrophils", Value = "62", Unit = "%", ReferenceRange = "40 - 70", Flag = "" },
                new LabMetric { Test = "Lymphocytes", Value = "29", Unit = "%", ReferenceRange = "20 - 40", Flag = "" },
                new LabMetric { Test = "ESR (Sedimentation Rate)", Value = "12", Unit = "mm/hr", ReferenceRange = "< 20", Flag = "" }
            };

            string sampleOcr = "APOLLO DIAGNOSTICS & CLINICAL PATHOLOGY\nPatient Name: John Doe\nAge/Gender: 45Y/M\nRef.By Dr. Rajesh Sharma\nRegistered Date: " + DateTime.Now.ToString("dd-MM-yyyy") + "\nDEPARTMENT: HEMATOLOGY\nCOMPLETE BLOOD COUNT (CBC)\nHemoglobin: 14.2 g/dL (13.0 - 17.0)\nTotal WBC Count: 7.8 10^3/uL (4.0 - 11.0)\nTotal RBC Count: 4.9 10^6/uL (4.5 - 5.5)\nPlatelet Count: 260 10^3/uL (150 - 410)\nPCV: 43.5 % (40.0 - 50.0)\nNeutrophils: 62 % (40 - 70)\nLymphocytes: 29 % (20 - 40)\nESR: 12 mm/hr (< 20)";

            return AnalyzeReport("Sample Complete Blood Count (CBC)", sampleMetrics, sampleOcr);
        }

        public static LabReportAnalysisResult GetSampleCrpReport()
        {
            List<LabMetric> sampleMetrics = new List<LabMetric>
            {
                new LabMetric { Test = "C-Reactive Protein (CRP)", Value = "0.68", Unit = "mg/L", ReferenceRange = "< 6.00 mg/L", Flag = "", QualitativeResult = "NEGATIVE" }
            };

            string sampleOcr = "MEDQUEST DIAGNOSTICS\nPatient Mrs. KOMARAMMA\nAge/Gender: 62Y/F\nRef.By Dr. SAI RAM KUMAR\nRegistered Date: 04-06-2023 / 12:56 PM\nDEPARTMENT: SEROLOGY\nInvestigation: C-REACTIVE PROTEIN (CRP)\nMethod: Nephelometry\nRESULT: 0.68 mg/L <6.00 mg/l NEGATIVE\n>=6.00 mg/l POSITIVE\nInterpretation: CRP levels in the body are used as a marker of infection and acute inflammation.";

            return AnalyzeReport("Serology & C-Reactive Protein Report", sampleMetrics, sampleOcr);
        }

        public static LabReportAnalysisResult GetSampleMetabolicLipidReport()
        {
            List<LabMetric> sampleMetrics = new List<LabMetric>
            {
                new LabMetric { Test = "Fasting Blood Glucose", Value = "114", Unit = "mg/dL", ReferenceRange = "70 - 100", Flag = "H" },
                new LabMetric { Test = "HbA1c (Glycated Hb)", Value = "6.1", Unit = "%", ReferenceRange = "< 5.7", Flag = "H" },
                new LabMetric { Test = "Total Cholesterol", Value = "192", Unit = "mg/dL", ReferenceRange = "< 200", Flag = "" },
                new LabMetric { Test = "Triglycerides", Value = "165", Unit = "mg/dL", ReferenceRange = "< 150", Flag = "H" },
                new LabMetric { Test = "HDL Cholesterol ('Good')", Value = "42", Unit = "mg/dL", ReferenceRange = ">= 40", Flag = "" },
                new LabMetric { Test = "LDL Cholesterol ('Bad')", Value = "118", Unit = "mg/dL", ReferenceRange = "< 100", Flag = "H" }
            };

            string sampleOcr = "DR. LAL PATHLABS CLINICAL BIOCHEMISTRY\nPatient Name: Amit Patel\nAge/Gender: 52Y/M\nRef.By Dr. Priya Desai\nDate: " + DateTime.Now.ToString("dd-MM-yyyy") + "\nDEPARTMENT: BIOCHEMISTRY\nDIABETIC & LIPID PROFILE\nFasting Blood Glucose: 114 mg/dL (H) (70 - 100)\nHbA1c: 6.1 % (H) (< 5.7)\nTotal Cholesterol: 192 mg/dL (< 200)\nTriglycerides: 165 mg/dL (H) (< 150)\nHDL: 42 mg/dL (>= 40)\nLDL: 118 mg/dL (H) (< 100)";

            return AnalyzeReport("Diabetes & Cardiovascular Lipid Panel", sampleMetrics, sampleOcr);
        }

        public static LabReportAnalysisResult GetSampleLiverKidneyReport()
        {
            List<LabMetric> sampleMetrics = new List<LabMetric>
            {
                new LabMetric { Test = "Serum Creatinine", Value = "0.9", Unit = "mg/dL", ReferenceRange = "0.6 - 1.3", Flag = "" },
                new LabMetric { Test = "Blood Urea", Value = "28", Unit = "mg/dL", ReferenceRange = "17 - 43", Flag = "" },
                new LabMetric { Test = "Serum Uric Acid", Value = "5.4", Unit = "mg/dL", ReferenceRange = "3.5 - 7.2", Flag = "" },
                new LabMetric { Test = "Total Bilirubin", Value = "0.8", Unit = "mg/dL", ReferenceRange = "0.2 - 1.2", Flag = "" },
                new LabMetric { Test = "SGPT / ALT", Value = "32", Unit = "U/L", ReferenceRange = "< 41", Flag = "" },
                new LabMetric { Test = "SGOT / AST", Value = "28", Unit = "U/L", ReferenceRange = "< 40", Flag = "" },
                new LabMetric { Test = "Serum Albumin", Value = "4.2", Unit = "g/dL", ReferenceRange = "3.5 - 5.5", Flag = "" },
                new LabMetric { Test = "Serum Potassium", Value = "4.4", Unit = "mEq/L", ReferenceRange = "3.5 - 5.1", Flag = "" }
            };

            string sampleOcr = "METROPOLIS HEALTHCARE\nPatient Name: Sunita Roy\nAge/Gender: 38Y/F\nRef.By Dr. K. N. Rao\nDate: " + DateTime.Now.ToString("dd-MM-yyyy") + "\nDEPARTMENT: BIOCHEMISTRY\nLIVER & KIDNEY FUNCTION PANEL\nSerum Creatinine: 0.9 mg/dL (0.6 - 1.3)\nBlood Urea: 28 mg/dL (17 - 43)\nSerum Uric Acid: 5.4 mg/dL (3.5 - 7.2)\nTotal Bilirubin: 0.8 mg/dL (0.2 - 1.2)\nSGPT: 32 U/L (< 41)\nSGOT: 28 U/L (< 40)\nSerum Albumin: 4.2 g/dL (3.5 - 5.5)\nSerum Potassium: 4.4 mEq/L (3.5 - 5.1)";

            return AnalyzeReport("Comprehensive Liver & Kidney Profile", sampleMetrics, sampleOcr);
        }
    }
}
