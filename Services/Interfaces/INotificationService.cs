namespace MedicineAssistAI.Services.Interfaces
{
    /// <summary>
    /// Contract for system and clinical notifications.
    /// Demonstrates Abstraction.
    /// </summary>
    public interface INotificationService
    {
        bool SendNotification(string recipient, string subject, string message);
        string ServiceProviderName { get; }
    }
}
