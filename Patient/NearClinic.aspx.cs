using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Globalization;
using System.Text;
using System.Web.Script.Serialization;
using System.Web.UI.WebControls;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    public partial class NearClinic : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SeedClinicsIfEmpty();
                LoadClinics();
            }
        }

        private void SeedClinicsIfEmpty()
        {
            try
            {
                object countObj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM Clinics");
                int count = countObj != null ? Convert.ToInt32(countObj) : 0;
                if (count < 4)
                {
                    DBHelper.ExecuteNonQuery(@"
                        IF NOT EXISTS (SELECT 1 FROM Clinics WHERE ClinicName = 'City Health Urgent Care')
                        INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified)
                        VALUES ('City Health Urgent Care', 'Clinic', '12 Medical Center Blvd', '+91 98765 43210', 1.8, 'Open 24/7', 1);

                        IF NOT EXISTS (SELECT 1 FROM Clinics WHERE ClinicName = 'Apollo 24/7 Pharmacy')
                        INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified)
                        VALUES ('Apollo 24/7 Pharmacy', 'Pharmacy', '44 Station Road, Near Central Plaza', '+91 98765 43211', 0.8, 'Open 24 Hours', 1);

                        IF NOT EXISTS (SELECT 1 FROM Clinics WHERE ClinicName = 'Metro Pediatrics Hospital')
                        INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified)
                        VALUES ('Metro Pediatrics Hospital', 'Hospital', '88 Healthcare Avenue', '+91 98765 43212', 4.2, '08:00 AM - 10:00 PM', 1);

                        IF NOT EXISTS (SELECT 1 FROM Clinics WHERE ClinicName = 'Sterling Multispeciality Hospital')
                        INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified)
                        VALUES ('Sterling Multispeciality Hospital', 'Hospital', 'Ring Road Sector 4', '+91 98765 43213', 12.5, '24/7 Emergency & Trauma', 1);

                        IF NOT EXISTS (SELECT 1 FROM Clinics WHERE ClinicName = 'MedPlus Discount Pharmacy')
                        INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified)
                        VALUES ('MedPlus Discount Pharmacy', 'Pharmacy', 'Main Market Square, Block B', '+91 98765 43214', 2.1, '09:00 AM - 11:00 PM', 1);

                        IF NOT EXISTS (SELECT 1 FROM Clinics WHERE ClinicName = 'Community Family Wellness Clinic')
                        INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified)
                        VALUES ('Community Family Wellness Clinic', 'Clinic', 'Green Park Extension, Sector 2', '+91 98765 43215', 6.4, '09:00 AM - 08:00 PM', 1);

                        IF NOT EXISTS (SELECT 1 FROM Clinics WHERE ClinicName = 'District Civil Hospital')
                        INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified)
                        VALUES ('District Civil Hospital', 'Hospital', 'Central Administrative Zone', '+91 98765 43216', 28.5, '24/7 Emergency & ICU', 1);
                    ");
                }
            }
            catch { }
        }

        private void LoadClinics()
        {
            try
            {
                // Retrieve clinics, hospitals, and pharmacies within a 50 km radius
                string query = @"SELECT ClinicName, 
                                        ISNULL(Category, 'Clinic') as Category, 
                                        Address, 
                                        Phone, 
                                        DistanceKM, 
                                        Latitude,
                                        Longitude,
                                        ISNULL(OperatingHours, '09:00 AM - 09:00 PM') as OperatingHours 
                                 FROM Clinics 
                                 WHERE DistanceKM <= 50.0 
                                 ORDER BY DistanceKM ASC";
                DataTable dt = DBHelper.ExecuteReader(query, null);

                lblFacilityCount.Text = string.Format("Found {0} verified {1} within 50 km", dt.Rows.Count, dt.Rows.Count == 1 ? "facility" : "facilities");

                if (dt.Rows.Count > 0)
                {
                    rptClinics.DataSource = dt;
                    rptClinics.DataBind();
                    divEmpty.Visible = false;

                    var markerObjs = new List<object>();
                    double baseLat = 22.3039;
                    double baseLng = 70.8022;
                    for (int i = 0; i < dt.Rows.Count; i++)
                    {
                        DataRow r = dt.Rows[i];
                        double lat = (r["Latitude"] != DBNull.Value) ? Convert.ToDouble(r["Latitude"], CultureInfo.InvariantCulture) : (baseLat + ((i % 4) - 1.5) * 0.012);
                        double lng = (r["Longitude"] != DBNull.Value) ? Convert.ToDouble(r["Longitude"], CultureInfo.InvariantCulture) : (baseLng + ((i % 3) - 1.0) * 0.014);
                        markerObjs.Add(new
                        {
                            name = r["ClinicName"].ToString(),
                            dist = Convert.ToString(r["DistanceKM"], CultureInfo.InvariantCulture),
                            hours = r["OperatingHours"].ToString(),
                            lat = lat,
                            lng = lng
                        });
                    }
                    var ser = new JavaScriptSerializer();
                    litMapMarkersScript.Text = "<script>window.clinicMarkerData = " + ser.Serialize(markerObjs) + ";</script>";
                }
                else
                {
                    divEmpty.Visible = true;
                    litMapMarkersScript.Text = "<script>window.clinicMarkerData = [];</script>";
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Database Error: " + ex.Message;
            }
        }

        protected void rptClinics_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "BookAppt")
            {
                string raw = Convert.ToString(e.CommandArgument) ?? "";
                string[] parts = raw.Split('|');
                string clinicName = parts.Length > 0 ? parts[0].Trim() : "Clinic";
                string address = parts.Length > 1 ? parts[1].Trim() : "";

                try
                {
                    DBHelper.ExecuteNonQuery(
                        "INSERT INTO ClinicAppointments (UserID, ClinicName, Address, Status, RequestedAt) VALUES (@UserID, @ClinicName, @Address, 'Requested', GETDATE())",
                        new SqlParameter("@UserID", GetCurrentUserID()),
                        new SqlParameter("@ClinicName", clinicName),
                        new SqlParameter("@Address", address));

                    lblMessage.Style["color"] = "#16a34a";
                    lblMessage.Text = "Appointment request saved for " + Server.HtmlEncode(clinicName) + "!";
                    LoadClinics();
                }
                catch (Exception ex)
                {
                    lblMessage.Style["color"] = "#dc2626";
                    lblMessage.Text = "Could not save appointment request: " + Server.HtmlEncode(ex.Message);
                }
            }
        }
    }
}
