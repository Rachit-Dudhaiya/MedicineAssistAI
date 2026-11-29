using System;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Models.Clinical
{
    /// <summary>
    /// Represents a customer/patient support contact inquiry.
    /// Demonstrates Inheritance and State Transition methods.
    /// </summary>
    public class ContactInquiryEntity : EntityBase
    {
        public string Name { get; set; }
        public string Email { get; set; }
        public string PhoneNumber { get; set; }
        public string Subject { get; set; }
        public string Message { get; set; }
        public string Status { get; set; } // 'Pending', 'Active', 'Resolved'
        public string AdminNotes { get; set; }
        public DateTime? ResolvedAt { get; set; }

        public ContactInquiryEntity() : base()
        {
            Status = "Pending";
            Subject = "General Inquiry";
        }

        public ContactInquiryEntity(int id, string name, string email, string subject, string message) : base(id)
        {
            Name = name;
            Email = email;
            Subject = subject;
            Message = message;
            Status = "Pending";
        }

        public void Resolve(string resolutionNotes)
        {
            Status = "Resolved";
            AdminNotes = resolutionNotes;
            ResolvedAt = DateTime.Now;
            UpdatedAt = DateTime.Now;
        }

        public bool IsPending()
        {
            return string.Equals(Status, "Pending", StringComparison.OrdinalIgnoreCase);
        }
    }
}
