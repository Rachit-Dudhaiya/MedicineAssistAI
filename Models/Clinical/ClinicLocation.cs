using System;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Models.Clinical
{
    /// <summary>
    /// Represents a hospital, pharmacy, or clinic geographic entity.
    /// Demonstrates Inheritance, Encapsulation, and Geo-distance calculations.
    /// </summary>
    public class ClinicLocation : EntityBase
    {
        public string ClinicName { get; set; }
        public string Category { get; set; }
        public string Address { get; set; }
        public string City { get; set; }
        public string State { get; set; }
        public string ZipCode { get; set; }
        public string Phone { get; set; }
        public string Email { get; set; }
        public decimal? Latitude { get; set; }
        public decimal? Longitude { get; set; }
        public decimal DistanceKm { get; set; }
        public string OperatingHours { get; set; }
        public bool IsVerified { get; set; }

        public ClinicLocation() : base()
        {
            Category = "Hospital";
            IsVerified = true;
        }

        public ClinicLocation(int id, string clinicName, string address, string phone, decimal distanceKm) : base(id)
        {
            ClinicName = clinicName;
            Address = address;
            Phone = phone;
            DistanceKm = distanceKm;
            Category = "Hospital";
            IsVerified = true;
        }

        public string GetFormattedDistance()
        {
            return string.Format("{0:0.0} km away", DistanceKm);
        }

        public bool IsNearby(decimal thresholdKm = 5.0m)
        {
            return DistanceKm <= thresholdKm;
        }
    }
}
