using System;

namespace MedicineAssistAI.Models.Users
{
    /// <summary>
    /// Represents a patient user entity.
    /// Demonstrates Inheritance (inherits UserBase), Encapsulation (health telemetry calculations),
    /// and Polymorphism (overrides GetDashboardUrl and GetDisplayBadgeClass).
    /// </summary>
    public class PatientUser : UserBase
    {
        // Encapsulated patient profile fields
        private DateTime? _dateOfBirth;
        private string _bloodGroup;
        private decimal? _heightCm;
        private decimal? _weightKg;

        public DateTime? DateOfBirth
        {
            get { return _dateOfBirth; }
            set { _dateOfBirth = value; }
        }

        public string BloodGroup
        {
            get { return _bloodGroup ?? string.Empty; }
            set { _bloodGroup = value != null ? value.Trim() : string.Empty; }
        }

        public decimal? HeightCm
        {
            get { return _heightCm; }
            set
            {
                if (value.HasValue && (value < 30 || value > 300))
                    throw new ArgumentOutOfRangeException("HeightCm", "Height must be between 30 and 300 cm.");
                _heightCm = value;
            }
        }

        public decimal? WeightKg
        {
            get { return _weightKg; }
            set
            {
                if (value.HasValue && (value < 2 || value > 400))
                    throw new ArgumentOutOfRangeException("WeightKg", "Weight must be between 2 and 400 kg.");
                _weightKg = value;
            }
        }

        public string EmergencyContactName { get; set; }
        public string EmergencyContactPhone { get; set; }
        public string Address { get; set; }
        public string MedicalHistorySummary { get; set; }

        // Constructors (Overloading)
        public PatientUser() : base()
        {
            Role = "Patient";
        }

        public PatientUser(int id, string email, string fullName) 
            : base(id, email, fullName, "Patient")
        {
        }

        public PatientUser(int id, string email, string fullName, string passwordHash, string phoneNumber, DateTime createdAt, bool isActive)
            : base(id, email, fullName, passwordHash, phoneNumber, "Patient", createdAt, isActive)
        {
        }

        /// <summary>
        /// Calculates the patient's age in years.
        /// Encapsulates clinical business logic.
        /// </summary>
        public int? CalculateAge()
        {
            if (!_dateOfBirth.HasValue)
                return null;

            DateTime today = DateTime.Today;
            int age = today.Year - _dateOfBirth.Value.Year;
            if (_dateOfBirth.Value.Date > today.AddYears(-age))
                age--;

            return age >= 0 ? (int?)age : null;
        }

        /// <summary>
        /// Calculates the patient's Body Mass Index (BMI).
        /// BMI = weight (kg) / (height (m) ^ 2)
        /// </summary>
        public decimal? CalculateBmi()
        {
            if (!_heightCm.HasValue || !_weightKg.HasValue || _heightCm.Value <= 0)
                return null;

            decimal heightM = _heightCm.Value / 100.0m;
            decimal bmi = _weightKg.Value / (heightM * heightM);
            return Math.Round(bmi, 1);
        }

        /// <summary>
        /// Returns WHO clinical category based on BMI.
        /// </summary>
        public string GetBmiCategory()
        {
            decimal? bmi = CalculateBmi();
            if (!bmi.HasValue) return "Not Available";

            if (bmi.Value < 18.5m) return "Underweight";
            if (bmi.Value < 25.0m) return "Normal weight";
            if (bmi.Value < 30.0m) return "Overweight";
            return "Obese";
        }

        /// <summary>
        /// Polymorphic implementation of GetDashboardUrl.
        /// </summary>
        public override string GetDashboardUrl()
        {
            return "~/Patient/Dashboard.aspx";
        }

        public override string GetDisplayBadgeClass()
        {
            return "badge-patient";
        }

        public override string GetWelcomeGreeting()
        {
            return string.Format("Welcome back to your health portal, {0}!", FullName);
        }

        public override bool CanAccess(string featureName)
        {
            // Patients can access patient features but not administrative ones
            if (string.Equals(featureName, "AdminPanel", StringComparison.OrdinalIgnoreCase) ||
                string.Equals(featureName, "UserManagement", StringComparison.OrdinalIgnoreCase))
            {
                return false;
            }
            return base.CanAccess(featureName);
        }
    }
}
