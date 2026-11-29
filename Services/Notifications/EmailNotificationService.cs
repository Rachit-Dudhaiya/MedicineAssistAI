using System;
using MedicineAssistAI.Helpers;
using MedicineAssistAI.Services.Interfaces;

namespace MedicineAssistAI.Services.Notifications
{
    /// <summary>
    /// Email dispatch service implementing INotificationService.
    /// Demonstrates Interface Implementation and Polymorphism.
    /// </summary>
    public class EmailNotificationService : INotificationService
    {
        public string ServiceProviderName
        {
            get { return "Gmail SMTP Dispatcher"; }
        }

        public bool SendNotification(string recipient, string subject, string message)
        {
            if (string.IsNullOrWhiteSpace(recipient) || string.IsNullOrWhiteSpace(message))
                return false;

            try
            {
                // Delegates to existing robust EmailHelper
                return EmailHelper.SendEmail(recipient.Trim(), subject ?? "MedicineAssist AI Notification", message);
            }
            catch
            {
                return false;
            }
        }
    }
}
