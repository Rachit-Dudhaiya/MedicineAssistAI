using System;
using System.Collections.Generic;
using System.Linq;

namespace MedicineAssistAI.Services.Collections
{
    public class MedicineCatalogItem
    {
        public string Name { get; set; }
        public string GenericName { get; set; }
        public string Category { get; set; }
        public string StandardDosage { get; set; }
        public string UsageIndication { get; set; }
        public List<string> Warnings { get; set; }

        public MedicineCatalogItem(string name, string genericName, string category, string dosage, string indication)
        {
            Name = name;
            GenericName = genericName;
            Category = category;
            StandardDosage = dosage;
            UsageIndication = indication;
            Warnings = new List<string>();
        }
    }

    public class LabReferenceRange
    {
        public string TestName { get; set; }
        public string Unit { get; set; }
        public decimal MinNormal { get; set; }
        public decimal MaxNormal { get; set; }
        public string ClinicalSignificance { get; set; }

        public LabReferenceRange(string testName, string unit, decimal min, decimal max, string significance)
        {
            TestName = testName;
            Unit = unit;
            MinNormal = min;
            MaxNormal = max;
            ClinicalSignificance = significance;
        }

        public bool IsNormal(decimal value)
        {
            return value >= MinNormal && value <= MaxNormal;
        }
    }

    /// <summary>
    /// Demonstrates extensive Collection usage:
    /// - Dictionary for O(1) key lookups (Medicines, Lab Ranges)
    /// - HashSet for uniqueness (Allergies, Disease Categories)
    /// - List with LINQ filtering, sorting, and grouping
    /// </summary>
    public static class MedicalKnowledgeCollection
    {
        // 1. Dictionary Collection for fast drug lookup
        private static readonly Dictionary<string, MedicineCatalogItem> _medicines =
            new Dictionary<string, MedicineCatalogItem>(StringComparer.OrdinalIgnoreCase);

        // 2. Dictionary Collection for clinical laboratory reference intervals
        private static readonly Dictionary<string, LabReferenceRange> _labRanges =
            new Dictionary<string, LabReferenceRange>(StringComparer.OrdinalIgnoreCase);

        // 3. HashSet Collection for unique allergy tracking
        private static readonly HashSet<string> _knownAllergens =
            new HashSet<string>(StringComparer.OrdinalIgnoreCase);

        static MedicalKnowledgeCollection()
        {
            // Seed Medicines Dictionary
            AddMedicine(new MedicineCatalogItem("Paracetamol", "Acetaminophen", "Analgesic", "500mg - 650mg", "Fever, Mild-to-moderate pain"));
            AddMedicine(new MedicineCatalogItem("Amoxicillin", "Amoxicillin Trihydrate", "Antibiotic", "250mg - 500mg", "Bacterial respiratory infections"));
            AddMedicine(new MedicineCatalogItem("Metformin", "Metformin Hydrochloride", "Antidiabetic", "500mg - 1000mg", "Type 2 Diabetes Mellitus"));
            AddMedicine(new MedicineCatalogItem("Atorvastatin", "Atorvastatin Calcium", "Statin / Lipid-Lowering", "10mg - 40mg", "Hypercholesterolemia"));
            AddMedicine(new MedicineCatalogItem("Amlodipine", "Amlodipine Besylate", "Antihypertensive", "5mg - 10mg", "Hypertension & Angina"));
            AddMedicine(new MedicineCatalogItem("Omeprazole", "Omeprazole", "Proton Pump Inhibitor", "20mg - 40mg", "GERD & Acid Reflux"));
            AddMedicine(new MedicineCatalogItem("Cetirizine", "Cetirizine Dihydrochloride", "Antihistamine", "10mg", "Allergic Rhinitis & Urticaria"));
            AddMedicine(new MedicineCatalogItem("Azithromycin", "Azithromycin Dihydrate", "Macrolide Antibiotic", "500mg", "Bacterial throat/chest infections"));

            // Seed Lab Reference Ranges Dictionary
            AddLabRange(new LabReferenceRange("Hemoglobin", "g/dL", 13.0m, 17.5m, "Oxygen-carrying capacity in RBCs"));
            AddLabRange(new LabReferenceRange("Fasting Blood Glucose", "mg/dL", 70.0m, 99.0m, "Blood sugar regulation"));
            AddLabRange(new LabReferenceRange("HbA1c", "%", 4.0m, 5.6m, "3-month glycemic average"));
            AddLabRange(new LabReferenceRange("Total Cholesterol", "mg/dL", 125.0m, 200.0m, "Cardiovascular lipid health"));
            AddLabRange(new LabReferenceRange("Serum Creatinine", "mg/dL", 0.7m, 1.3m, "Renal filtration function"));
            AddLabRange(new LabReferenceRange("WBC Count", "cells/mcL", 4500m, 11000m, "Immune system activity"));
            AddLabRange(new LabReferenceRange("Platelet Count", "cells/mcL", 150000m, 450000m, "Blood coagulation"));

            // Seed HashSet Allergens
            _knownAllergens.Add("Penicillin");
            _knownAllergens.Add("Sulfa Drugs");
            _knownAllergens.Add("Aspirin");
            _knownAllergens.Add("Ibuprofen");
            _knownAllergens.Add("Peanuts");
            _knownAllergens.Add("Latex");
        }

        private static void AddMedicine(MedicineCatalogItem item)
        {
            _medicines[item.Name] = item;
            if (!string.IsNullOrWhiteSpace(item.GenericName) && !_medicines.ContainsKey(item.GenericName))
            {
                _medicines[item.GenericName] = item;
            }
        }

        private static void AddLabRange(LabReferenceRange range)
        {
            _labRanges[range.TestName] = range;
        }

        /// <summary>
        /// O(1) Dictionary Lookup for medicine specifications.
        /// </summary>
        public static MedicineCatalogItem FindMedicine(string name)
        {
            if (string.IsNullOrWhiteSpace(name)) return null;

            MedicineCatalogItem item;
            if (_medicines.TryGetValue(name.Trim(), out item))
            {
                return item;
            }
            return null;
        }

        /// <summary>
        /// O(1) Dictionary Lookup for reference ranges.
        /// </summary>
        public static LabReferenceRange FindLabRange(string testName)
        {
            if (string.IsNullOrWhiteSpace(testName)) return null;

            LabReferenceRange range;
            if (_labRanges.TryGetValue(testName.Trim(), out range))
            {
                return range;
            }
            return null;
        }

        /// <summary>
        /// LINQ search on List of medicines.
        /// Demonstrates LINQ Where and OrderBy.
        /// </summary>
        public static List<MedicineCatalogItem> SearchMedicines(string query)
        {
            if (string.IsNullOrWhiteSpace(query))
                return _medicines.Values.Distinct().ToList();

            string q = query.Trim().ToLowerInvariant();
            return _medicines.Values.Distinct()
                .Where(m => m.Name.ToLowerInvariant().Contains(q) ||
                            m.GenericName.ToLowerInvariant().Contains(q) ||
                            m.Category.ToLowerInvariant().Contains(q))
                .OrderBy(m => m.Name)
                .ToList();
        }

        /// <summary>
        /// Groups medicines by clinical therapeutic category.
        /// Demonstrates LINQ GroupBy and Collections.
        /// </summary>
        public static Dictionary<string, List<MedicineCatalogItem>> GroupByCategory()
        {
            return _medicines.Values.Distinct()
                .GroupBy(m => m.Category)
                .ToDictionary(g => g.Key, g => g.ToList());
        }

        /// <summary>
        /// Checks if an allergen exists using O(1) HashSet lookup.
        /// </summary>
        public static bool IsKnownAllergen(string substance)
        {
            return !string.IsNullOrWhiteSpace(substance) && _knownAllergens.Contains(substance.Trim());
        }

        public static List<string> GetAllAllergens()
        {
            return _knownAllergens.OrderBy(a => a).ToList();
        }
    }
}
