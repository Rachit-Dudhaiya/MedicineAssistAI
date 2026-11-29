using System;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Models.Clinical
{
    /// <summary>
    /// Represents a patient diagnostic health record or prescription vault entry.
    /// Demonstrates Inheritance, Encapsulation, and Overloading.
    /// </summary>
    public class HealthRecordEntry : EntityBase
    {
        public int UserId { get; set; }
        public string ConditionName { get; set; }
        public string RecordCategory { get; set; }
        public string DoctorName { get; set; }
        public string HospitalClinicName { get; set; }
        public DateTime? RecordDate { get; set; }
        public string FilePath { get; set; }
        public string Notes { get; set; }

        public HealthRecordEntry() : base()
        {
            RecordCategory = "Prescription";
            RecordDate = DateTime.Today;
        }

        public HealthRecordEntry(int id, int userId, string conditionName, string recordCategory) : base(id)
        {
            UserId = userId;
            ConditionName = conditionName;
            RecordCategory = recordCategory ?? "Prescription";
            RecordDate = DateTime.Today;
        }

        public HealthRecordEntry(int id, int userId, string conditionName, string recordCategory, string doctorName, string hospitalName, DateTime? recordDate, string filePath, string notes, DateTime createdAt, bool isActive)
            : base(id, createdAt, isActive)
        {
            UserId = userId;
            ConditionName = conditionName;
            RecordCategory = recordCategory;
            DoctorName = doctorName;
            HospitalClinicName = hospitalName;
            RecordDate = recordDate;
            FilePath = filePath;
            Notes = notes;
        }

        public string GetFormattedSummary()
        {
            return string.Format("{0} ({1}) - {2}", 
                ConditionName ?? "Clinical Checkup", 
                RecordCategory ?? "General", 
                DoctorName ?? "Consulting Physician");
        }

        public bool IsRecent(int withinDays = 30)
        {
            DateTime refDate = RecordDate ?? CreatedAt;
            return (DateTime.Today - refDate.Date).TotalDays <= withinDays;
        }
    }
}
