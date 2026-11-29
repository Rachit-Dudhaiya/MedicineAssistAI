using MedicineAssistAI.Models.Scans;

namespace MedicineAssistAI.Services.Interfaces
{
    /// <summary>
    /// Interface for polymorphic scan processing strategies.
    /// Demonstrates Abstraction and Strategy Pattern.
    /// </summary>
    public interface IScanProcessor
    {
        string ProcessorType { get; }
        bool CanHandle(string scanCategory);
        ScanProcessResult Process(MedicalScanBase scan);
    }
}
