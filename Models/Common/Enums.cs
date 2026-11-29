namespace MedicineAssistAI.Models.Common
{
    /// <summary>
    /// Strongly-typed role enumeration for system users.
    /// Eliminates magic strings and reinforces compile-time type safety.
    /// </summary>
    public enum UserRole
    {
        Guest = 0,
        Patient = 1,
        Doctor = 2,
        Admin = 3
    }

    /// <summary>
    /// Status enumeration for medication dose logs.
    /// </summary>
    public enum DoseStatus
    {
        Pending = 0,
        Taken = 1,
        Skipped = 2,
        Missed = 3
    }

    /// <summary>
    /// Category classification for clinical health records.
    /// </summary>
    public enum RecordCategory
    {
        Prescription = 0,
        LabReport = 1,
        DoctorNote = 2,
        DischargeSummary = 3,
        Vaccination = 4,
        General = 5
    }
}
