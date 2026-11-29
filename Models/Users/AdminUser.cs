using System;

namespace MedicineAssistAI.Models.Users
{
    /// <summary>
    /// Represents an administrative user entity.
    /// Demonstrates Inheritance (inherits UserBase) and Polymorphism (overrides GetDashboardUrl,
    /// GetDisplayBadgeClass, and CanAccess with admin security policies).
    /// </summary>
    public class AdminUser : UserBase
    {
        public string Department { get; set; }
        public int AdminLevel { get; set; }
        public bool CanManageUsers { get; set; }
        public bool CanBroadcastAlerts { get; set; }

        // Constructors (Overloading)
        public AdminUser() : base()
        {
            Role = "Admin";
            AdminLevel = 1;
            CanManageUsers = true;
            CanBroadcastAlerts = true;
            Department = "Clinical Administration";
        }

        public AdminUser(int id, string email, string fullName) 
            : base(id, email, fullName, "Admin")
        {
            AdminLevel = 1;
            CanManageUsers = true;
            CanBroadcastAlerts = true;
            Department = "Clinical Administration";
        }

        public AdminUser(int id, string email, string fullName, string passwordHash, string phoneNumber, DateTime createdAt, bool isActive)
            : base(id, email, fullName, passwordHash, phoneNumber, "Admin", createdAt, isActive)
        {
            AdminLevel = 1;
            CanManageUsers = true;
            CanBroadcastAlerts = true;
            Department = "Clinical Administration";
        }

        /// <summary>
        /// Polymorphic implementation of GetDashboardUrl.
        /// </summary>
        public override string GetDashboardUrl()
        {
            return "~/Admin/Dashboard.aspx";
        }

        public override string GetDisplayBadgeClass()
        {
            return "badge-admin";
        }

        public override string GetWelcomeGreeting()
        {
            return string.Format("Administrator Portal: {0} ({1})", FullName, Department);
        }

        public override bool CanAccess(string featureName)
        {
            if (!IsActive) return false;

            if (string.Equals(featureName, "UserManagement", StringComparison.OrdinalIgnoreCase))
                return CanManageUsers;

            if (string.Equals(featureName, "SystemBroadcast", StringComparison.OrdinalIgnoreCase))
                return CanBroadcastAlerts;

            return true;
        }
    }
}
