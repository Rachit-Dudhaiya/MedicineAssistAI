using System;

namespace MedicineAssistAI.Models.Common
{
    /// <summary>
    /// Base interface defining core identity and audit contracts for all domain models.
    /// Demonstrates Abstraction in the OOP architecture.
    /// </summary>
    public interface IEntity
    {
        int Id { get; }
        DateTime CreatedAt { get; }
        DateTime? UpdatedAt { get; set; }
        bool IsActive { get; set; }
        bool Validate();
    }
}
