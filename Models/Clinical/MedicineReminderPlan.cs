using System;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Models.Clinical
{
    /// <summary>
    /// Represents an automated patient medication schedule.
    /// Demonstrates Inheritance and Encapsulated scheduling logic.
    /// </summary>
    public class MedicineReminderPlan : EntityBase
    {
        public int UserId { get; set; }
        public string MedicineName { get; set; }
        public string Dosage { get; set; }
        public string Frequency { get; set; }
        public string ReminderTime { get; set; }

        public MedicineReminderPlan() : base()
        {
            Frequency = "Daily";
            ReminderTime = "08:00 AM";
        }

        public MedicineReminderPlan(int id, int userId, string medicineName, string dosage, string reminderTime, string frequency = "Daily") 
            : base(id)
        {
            UserId = userId;
            MedicineName = medicineName;
            Dosage = dosage;
            ReminderTime = reminderTime;
            Frequency = frequency;
        }

        public MedicineReminderPlan(int id, int userId, string medicineName, string dosage, string frequency, string reminderTime, DateTime createdAt, bool isActive)
            : base(id, createdAt, isActive)
        {
            UserId = userId;
            MedicineName = medicineName;
            Dosage = dosage;
            Frequency = frequency;
            ReminderTime = reminderTime;
        }

        public string GetDoseSummary()
        {
            return string.Format("{0} - {1} at {2} ({3})", MedicineName, Dosage, ReminderTime, Frequency);
        }

        public bool IsScheduledForToday()
        {
            return IsActive;
        }
    }
}
