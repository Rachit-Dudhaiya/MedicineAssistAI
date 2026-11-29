using System;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Models.Clinical
{
    /// <summary>
    /// Represents a patient dose intake confirmation or skip entry.
    /// Demonstrates Inheritance and State Tracking.
    /// </summary>
    public class DoseLogEntry : EntityBase
    {
        public int UserId { get; set; }
        public int? ReminderId { get; set; }
        public string MedicineName { get; set; }
        public string Status { get; set; } // 'Taken', 'Skipped', 'Missed'
        public DateTime TakenAt { get; set; }

        public DoseLogEntry() : base()
        {
            Status = "Taken";
            TakenAt = DateTime.Now;
        }

        public DoseLogEntry(int id, int userId, string medicineName, string status, DateTime takenAt) : base(id)
        {
            UserId = userId;
            MedicineName = medicineName;
            Status = status ?? "Taken";
            TakenAt = takenAt;
        }

        public bool WasTaken()
        {
            return string.Equals(Status, "Taken", StringComparison.OrdinalIgnoreCase);
        }
    }
}
