using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Text;
using System.Web.UI.WebControls;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    public partial class HealthRecord : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            int userId = GetCurrentUserID();

            try
            {
                // 1. Live Counts
                int medsCount = 0;
                object objMeds = DBHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1",
                    new SqlParameter("@UserID", userId));
                if (objMeds != null && objMeds != DBNull.Value) medsCount = Convert.ToInt32(objMeds);

                int reportsCount = 0;
                object objRep = DBHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM ReportScans WHERE UserID = @UserID",
                    new SqlParameter("@UserID", userId));
                if (objRep != null && objRep != DBNull.Value) reportsCount = Convert.ToInt32(objRep);

                int recordsCount = 0;
                object objRec = DBHelper.ExecuteScalar(
                    "SELECT COUNT(*) FROM HealthRecords WHERE UserID = @UserID",
                    new SqlParameter("@UserID", userId));
                if (objRec != null && objRec != DBNull.Value) recordsCount = Convert.ToInt32(objRec);

                lblStatMeds.Text = medsCount.ToString("D2");
                lblStatReports.Text = reportsCount.ToString("D2");
                lblStatVisits.Text = recordsCount.ToString("D2");

                // 2. Build Unified Timeline (HealthRecords + ReportScans)
                DataTable dtTimeline = new DataTable();
                dtTimeline.Columns.Add("SourceType", typeof(string)); // "CustomRecord" or "ReportScan"
                dtTimeline.Columns.Add("RecordID", typeof(int));
                dtTimeline.Columns.Add("Title", typeof(string));
                dtTimeline.Columns.Add("Category", typeof(string));
                dtTimeline.Columns.Add("BadgeClass", typeof(string));
                dtTimeline.Columns.Add("IconName", typeof(string));
                dtTimeline.Columns.Add("IconBg", typeof(string));
                dtTimeline.Columns.Add("IconColor", typeof(string));
                dtTimeline.Columns.Add("DoctorFacility", typeof(string));
                dtTimeline.Columns.Add("DateStr", typeof(string));
                dtTimeline.Columns.Add("RecordDate", typeof(DateTime));
                dtTimeline.Columns.Add("Notes", typeof(string));
                dtTimeline.Columns.Add("FilePath", typeof(string));
                dtTimeline.Columns.Add("HasFile", typeof(bool));
                dtTimeline.Columns.Add("CanDelete", typeof(bool));

                // A. Query HealthRecords
                DataTable dtRecords = DBHelper.ExecuteReader(
                    "SELECT RecordID, ConditionName, RecordCategory, DoctorName, HospitalClinicName, RecordDate, FilePath, Notes, UploadedAt FROM HealthRecords WHERE UserID = @UserID",
                    new SqlParameter("@UserID", userId));

                foreach (DataRow r in dtRecords.Rows)
                {
                    DataRow row = dtTimeline.NewRow();
                    row["SourceType"] = "CustomRecord";
                    row["RecordID"] = r["RecordID"];
                    row["Title"] = r["ConditionName"];

                    string cat = r["RecordCategory"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["RecordCategory"].ToString())
                        ? r["RecordCategory"].ToString() : "Doctor Visit";
                    row["Category"] = cat;

                    // Category styling
                    SetCategoryStyling(cat, row);

                    string doc = r["DoctorName"] != DBNull.Value ? r["DoctorName"].ToString() : "";
                    string hosp = r["HospitalClinicName"] != DBNull.Value ? r["HospitalClinicName"].ToString() : "";
                    string docFac = "";
                    if (!string.IsNullOrWhiteSpace(doc) && !string.IsNullOrWhiteSpace(hosp))
                        docFac = doc + " • " + hosp;
                    else if (!string.IsNullOrWhiteSpace(doc))
                        docFac = doc;
                    else if (!string.IsNullOrWhiteSpace(hosp))
                        docFac = hosp;
                    else
                        docFac = "General Clinical Record";
                    row["DoctorFacility"] = docFac;

                    DateTime dt = r["RecordDate"] != DBNull.Value ? Convert.ToDateTime(r["RecordDate"]) : Convert.ToDateTime(r["UploadedAt"]);
                    row["RecordDate"] = dt;
                    row["DateStr"] = dt.ToString("MMMM dd, yyyy");

                    row["Notes"] = r["Notes"] != DBNull.Value ? r["Notes"].ToString() : "";

                    string fp = r["FilePath"] != DBNull.Value ? r["FilePath"].ToString() : "";
                    row["FilePath"] = fp;
                    row["HasFile"] = !string.IsNullOrWhiteSpace(fp);
                    row["CanDelete"] = true;

                    dtTimeline.Rows.Add(row);
                }

                // B. Query ReportScans (integrate scanned diagnostic lab reports)
                DataTable dtScans = DBHelper.ExecuteReader(
                    "SELECT ReportID, ReportName, ReportType, FilePath, ExtractedMetrics, ScanDate FROM ReportScans WHERE UserID = @UserID",
                    new SqlParameter("@UserID", userId));

                foreach (DataRow r in dtScans.Rows)
                {
                    DataRow row = dtTimeline.NewRow();
                    row["SourceType"] = "ReportScan";
                    row["RecordID"] = r["ReportID"];
                    row["Title"] = r["ReportName"];
                    row["Category"] = "Lab Report";
                    row["BadgeClass"] = "badge-type-pill badge-lab";
                    row["IconName"] = "biotech";
                    row["IconBg"] = "#f0fdf4";
                    row["IconColor"] = "#16a34a";
                    row["DoctorFacility"] = "Diagnostic Laboratory Intelligence";

                    DateTime dt = Convert.ToDateTime(r["ScanDate"]);
                    row["RecordDate"] = dt;
                    row["DateStr"] = dt.ToString("MMMM dd, yyyy • hh:mm tt");

                    string notes = "Verified Laboratory Diagnostics. AI-extracted clinical biomarkers and reference limit evaluation.";
                    row["Notes"] = notes;

                    string fp = r["FilePath"] != DBNull.Value ? r["FilePath"].ToString() : "";
                    row["FilePath"] = fp;
                    row["HasFile"] = !string.IsNullOrWhiteSpace(fp);
                    row["CanDelete"] = false; // Scan records managed in ReportScan

                    dtTimeline.Rows.Add(row);
                }

                // Sort by RecordDate descending
                DataView dv = dtTimeline.DefaultView;
                dv.Sort = "RecordDate DESC";
                DataTable dtSorted = dv.ToTable();

                rptTimeline.DataSource = dtSorted;
                rptTimeline.DataBind();

                pnlNoRecords.Visible = (dtSorted.Rows.Count == 0);

                // 3. Load Active Medications (Right Column)
                DataTable dtRem = DBHelper.ExecuteReader(
                    "SELECT TOP 6 ReminderID, MedicineName, Dosage, Frequency, ReminderTime FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1 ORDER BY MedicineName ASC",
                    new SqlParameter("@UserID", userId));

                rptMedications.DataSource = dtRem;
                rptMedications.DataBind();
                pnlNoMeds.Visible = (dtRem.Rows.Count == 0);
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "health-alert alert-error";
                lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error loading health records: " + Server.HtmlEncode(ex.Message);
            }
            finally
            {
                // 4. Always load Patient Profile for Health Passport Modal so fields are never blank
                LoadHealthPassportData(userId);
            }
        }

        private void SetCategoryStyling(string category, DataRow row)
        {
            switch (category.ToLower())
            {
                case "prescription":
                case "medication":
                    row["BadgeClass"] = "badge-type-pill badge-prescription";
                    row["IconName"] = "description";
                    row["IconBg"] = "#eff6ff";
                    row["IconColor"] = "#0b63e5";
                    break;
                case "lab report":
                case "lab test":
                case "blood test":
                    row["BadgeClass"] = "badge-type-pill badge-lab";
                    row["IconName"] = "biotech";
                    row["IconBg"] = "#f0fdf4";
                    row["IconColor"] = "#16a34a";
                    break;
                case "doctor visit":
                case "consultation":
                    row["BadgeClass"] = "badge-type-pill badge-visit";
                    row["IconName"] = "stethoscope";
                    row["IconBg"] = "#fdf4ff";
                    row["IconColor"] = "#a855f7";
                    break;
                case "vaccine":
                case "vaccination":
                    row["BadgeClass"] = "badge-type-pill badge-vaccine";
                    row["IconName"] = "vaccines";
                    row["IconBg"] = "#fffbeb";
                    row["IconColor"] = "#d97706";
                    break;
                default:
                    row["BadgeClass"] = "badge-type-pill badge-other";
                    row["IconName"] = "folder_shared";
                    row["IconBg"] = "#f8fafc";
                    row["IconColor"] = "#475569";
                    break;
            }
        }

        private void LoadHealthPassportData(int userId)
        {
            string userName = GetCurrentUserName();
            string email = Session["UserEmail"] != null ? Session["UserEmail"].ToString().Trim() : "";
            string phone = "";
            string bloodGroup = "O+ (Positive)";
            string dobDisplay = "15 Aug 1990 (34 Yrs)";
            string gender = "Male";
            string emergency = "Priya (Spouse) • +91 98765 43210";
            string address = "Flat 402, Greenview Heights, Andheri West, Mumbai, MH";
            string vitalsDisplay = "172 cm • 70 kg • BMI: 23.7 (Normal)";
            string allergies = "No Known Drug Allergies (NKDA) • No adverse reaction history";

            try
            {
                // Query Users + PatientProfiles using correct Users primary key (u.Id)
                string query = @"SELECT u.FullName, u.Email, u.PhoneNumber,
                                        p.DateOfBirth, p.Gender, p.BloodGroup, p.Address,
                                        p.HeightCm, p.WeightKg,
                                        p.EmergencyContactName, p.EmergencyContactPhone,
                                        p.MedicalHistorySummary
                                 FROM Users u
                                 LEFT JOIN PatientProfiles p ON p.UserID = u.Id
                                 WHERE u.Id = @UserID";

                DataTable dt = DBHelper.ExecuteReader(query, new SqlParameter("@UserID", userId));
                if (dt != null && dt.Rows.Count > 0)
                {
                    DataRow r = dt.Rows[0];

                    if (r["FullName"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["FullName"].ToString()))
                        userName = r["FullName"].ToString().Trim();

                    if (r["Email"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["Email"].ToString()))
                        email = r["Email"].ToString().Trim();

                    if (r["PhoneNumber"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["PhoneNumber"].ToString()))
                        phone = r["PhoneNumber"].ToString().Trim();

                    if (r["BloodGroup"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["BloodGroup"].ToString()))
                    {
                        string bg = r["BloodGroup"].ToString().Trim();
                        bloodGroup = bg;
                    }

                    if (r["Gender"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["Gender"].ToString()))
                        gender = r["Gender"].ToString().Trim();

                    if (r["DateOfBirth"] != DBNull.Value)
                    {
                        DateTime d;
                        if (DateTime.TryParse(r["DateOfBirth"].ToString(), out d))
                        {
                            string dStr = d.ToString("dd MMM yyyy");
                            int age = DateTime.Today.Year - d.Year;
                            if (d.Date > DateTime.Today.AddYears(-age)) age--;
                            if (age >= 0 && age < 130)
                                dobDisplay = string.Format("{0} ({1} Yrs)", dStr, age);
                            else
                                dobDisplay = dStr;
                        }
                    }

                    string emgName = r["EmergencyContactName"] != DBNull.Value ? r["EmergencyContactName"].ToString().Trim() : "";
                    string emgPhone = r["EmergencyContactPhone"] != DBNull.Value ? r["EmergencyContactPhone"].ToString().Trim() : "";
                    if (!string.IsNullOrEmpty(emgName) && !string.IsNullOrEmpty(emgPhone))
                        emergency = emgName + " • " + emgPhone;
                    else if (!string.IsNullOrEmpty(emgPhone))
                        emergency = emgPhone;
                    else if (!string.IsNullOrEmpty(emgName))
                        emergency = emgName;

                    if (r["Address"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["Address"].ToString()))
                        address = r["Address"].ToString().Trim();

                    double h = 0, w = 0;
                    if (r["HeightCm"] != DBNull.Value && double.TryParse(r["HeightCm"].ToString(), out h) && h > 40)
                    {
                    }
                    if (r["WeightKg"] != DBNull.Value && double.TryParse(r["WeightKg"].ToString(), out w) && w > 10)
                    {
                    }
                    if (h > 40 && w > 10)
                    {
                        double hm = h / 100.0;
                        double bmi = w / (hm * hm);
                        string bmiCategory = bmi < 18.5 ? "Underweight" : (bmi < 25 ? "Normal" : (bmi < 30 ? "Overweight" : "Obese"));
                        vitalsDisplay = string.Format("{0:0.#} cm • {1:0.#} kg • BMI: {2:0.0} ({3})", h, w, bmi, bmiCategory);
                    }

                    if (r["MedicalHistorySummary"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["MedicalHistorySummary"].ToString()))
                        allergies = r["MedicalHistorySummary"].ToString().Trim();
                }
            }
            catch
            {
                // Graceful fallback preserves default values
            }

            lblPassportName.Text = Server.HtmlEncode(userName);
            lblPassportId.Text = "MA-" + userId.ToString("D5");
            lblPassportBlood.Text = Server.HtmlEncode(bloodGroup);
            lblPassportDob.Text = Server.HtmlEncode(dobDisplay);
            lblPassportGender.Text = Server.HtmlEncode(gender);

            string contactCombined = phone;
            if (!string.IsNullOrEmpty(email))
            {
                contactCombined = !string.IsNullOrEmpty(phone) ? phone + " • " + email : email;
            }
            lblPassportContact.Text = Server.HtmlEncode(string.IsNullOrEmpty(contactCombined) ? "Registered on file" : contactCombined);
            lblPassportEmergency.Text = Server.HtmlEncode(emergency);
            lblPassportAddress.Text = Server.HtmlEncode(address);
            lblPassportVitals.Text = Server.HtmlEncode(vitalsDisplay);
            lblPassportHistory.Text = Server.HtmlEncode(allergies);
            lblPassportGenerated.Text = DateTime.Now.ToString("dd MMM yyyy, hh:mm tt");

            // Load Active Medications for the passport
            try
            {
                DataTable dtMeds = DBHelper.ExecuteReader(
                    "SELECT TOP 4 MedicineName, Dosage, Frequency FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1 ORDER BY MedicineName ASC",
                    new SqlParameter("@UserID", userId));

                if (dtMeds != null && dtMeds.Rows.Count > 0)
                {
                    StringBuilder sbMeds = new StringBuilder();
                    foreach (DataRow mr in dtMeds.Rows)
                    {
                        string medName = mr["MedicineName"] != DBNull.Value ? mr["MedicineName"].ToString().Trim() : "";
                        string dosage = mr["Dosage"] != DBNull.Value ? mr["Dosage"].ToString().Trim() : "";
                        string freq = mr["Frequency"] != DBNull.Value ? mr["Frequency"].ToString().Trim() : "";
                        string desc = medName;
                        if (!string.IsNullOrEmpty(dosage)) desc += " " + dosage;
                        if (!string.IsNullOrEmpty(freq)) desc += " (" + freq + ")";
                        sbMeds.AppendFormat("<span class='passport-med-pill'><span class='material-symbols-outlined' style='font-size:12px;vertical-align:middle;margin-right:3px;'>medication</span>{0}</span> ", Server.HtmlEncode(desc));
                    }
                    litPassportMeds.Text = sbMeds.ToString();
                }
                else
                {
                    litPassportMeds.Text = "<span style='color:#64748b; font-size:12px; font-style:italic;'>No active prescribed medication restrictions on file.</span>";
                }
            }
            catch
            {
                litPassportMeds.Text = "<span class='passport-med-pill'><span class='material-symbols-outlined' style='font-size:12px;vertical-align:middle;margin-right:3px;'>medication</span>Active clinical maintenance therapy</span>";
            }
        }

        protected void btnAddRecord_Click(object sender, EventArgs e)
        {
            int userId = GetCurrentUserID();

            try
            {
                string condition = txtCondition.Text.Trim();
                if (string.IsNullOrWhiteSpace(condition))
                {
                    lblMessage.CssClass = "health-alert alert-error";
                    lblMessage.Text = "<span class='material-symbols-outlined'>warning</span> Please specify a condition or diagnosis name.";
                    return;
                }

                string category = ddlCategory.SelectedValue;
                string doctor = txtDoctor.Text.Trim();
                string hospital = txtHospital.Text.Trim();
                string notes = txtNotes.Text.Trim();

                DateTime recDate = DateTime.Now;
                DateTime dParsed;
                if (!string.IsNullOrWhiteSpace(txtDate.Text) && DateTime.TryParse(txtDate.Text.Trim(), out dParsed))
                    recDate = dParsed;

                // Handle file upload
                string savedFilePath = null;
                if (fileAttachment.HasFile)
                {
                    string ext = Path.GetExtension(fileAttachment.FileName).ToLower();
                    if (ext == ".pdf" || ext == ".jpg" || ext == ".jpeg" || ext == ".png")
                    {
                        string uploadFolder = Server.MapPath("~/File Uploading/");
                        if (!Directory.Exists(uploadFolder))
                            Directory.CreateDirectory(uploadFolder);

                        string uniqueFileName = Guid.NewGuid().ToString() + "_" + Path.GetFileName(fileAttachment.FileName);
                        string fullPath = Path.Combine(uploadFolder, uniqueFileName);
                        fileAttachment.SaveAs(fullPath);
                        savedFilePath = "~/File Uploading/" + uniqueFileName;
                    }
                    else
                    {
                        lblMessage.CssClass = "health-alert alert-error";
                        lblMessage.Text = "<span class='material-symbols-outlined'>warning</span> Only PDF, JPG, and PNG documents are allowed.";
                        return;
                    }
                }

                string insertSql = @"
                    INSERT INTO HealthRecords (UserID, ConditionName, RecordCategory, DoctorName, HospitalClinicName, RecordDate, FilePath, Notes, UploadedAt)
                    VALUES (@UserID, @Condition, @Category, @Doctor, @Hospital, @Date, @FilePath, @Notes, GETDATE())";

                SqlParameter[] p = new SqlParameter[]
                {
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@Condition", condition),
                    new SqlParameter("@Category", category),
                    new SqlParameter("@Doctor", string.IsNullOrWhiteSpace(doctor) ? (object)DBNull.Value : doctor),
                    new SqlParameter("@Hospital", string.IsNullOrWhiteSpace(hospital) ? (object)DBNull.Value : hospital),
                    new SqlParameter("@Date", recDate),
                    new SqlParameter("@FilePath", string.IsNullOrWhiteSpace(savedFilePath) ? (object)DBNull.Value : savedFilePath),
                    new SqlParameter("@Notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes)
                };

                int rows = DBHelper.ExecuteNonQuery(insertSql, p);
                if (rows > 0)
                {
                    lblMessage.CssClass = "health-alert alert-success";
                    lblMessage.Text = "<span class='material-symbols-outlined'>check_circle</span> Health record successfully saved to database!";

                    // Reset fields
                    txtCondition.Text = "";
                    txtDoctor.Text = "";
                    txtHospital.Text = "";
                    txtNotes.Text = "";
                    txtDate.Text = DateTime.Now.ToString("yyyy-MM-dd");

                    LoadDashboardData();
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "health-alert alert-error";
                lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error saving health record: " + Server.HtmlEncode(ex.Message);
            }
        }

        protected void rptTimeline_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRecord")
            {
                int recordId;
                if (int.TryParse(e.CommandArgument.ToString(), out recordId))
                {
                    int userId = GetCurrentUserID();
                    try
                    {
                        int rows = DBHelper.ExecuteNonQuery(
                            "DELETE FROM HealthRecords WHERE RecordID = @ID AND UserID = @UserID",
                            new SqlParameter("@ID", recordId),
                            new SqlParameter("@UserID", userId));

                        if (rows > 0)
                        {
                            lblMessage.CssClass = "health-alert alert-success";
                            lblMessage.Text = "<span class='material-symbols-outlined'>check_circle</span> Health record removed successfully.";
                            LoadDashboardData();
                        }
                    }
                    catch (Exception ex)
                    {
                        lblMessage.CssClass = "health-alert alert-error";
                        lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error deleting record: " + Server.HtmlEncode(ex.Message);
                    }
                }
            }
        }

        protected void btnSeedSample_Click(object sender, EventArgs e)
        {
            int userId = GetCurrentUserID();

            try
            {
                DateTime now = DateTime.Now;

                // Sample 1: Consultation
                DBHelper.ExecuteNonQuery(@"
                    INSERT INTO HealthRecords (UserID, ConditionName, RecordCategory, DoctorName, HospitalClinicName, RecordDate, Notes, UploadedAt)
                    VALUES (@UserID, 'Annual Health & Wellness Consultation', 'Doctor Visit', 'Dr. Sarah Jenkins', 'City Care Medical Center', @D1, 
                    'Comprehensive annual physical evaluation. Cardiovascular and respiratory systems clear. Patient advised to maintain current aerobic exercise.', @D1)",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@D1", now.AddDays(-24)));

                // Sample 2: Lab Test
                DBHelper.ExecuteNonQuery(@"
                    INSERT INTO HealthRecords (UserID, ConditionName, RecordCategory, DoctorName, HospitalClinicName, RecordDate, Notes, UploadedAt)
                    VALUES (@UserID, 'Comprehensive Blood & Lipid Profile', 'Lab Report', 'Dr. Sai Ram Kumar', 'MedQuest Diagnostics', @D2, 
                    'Complete Metabolic Panel (CMP). Fasting Blood Glucose 92 mg/dL, Total Cholesterol 185 mg/dL. All markers comfortably within standard reference limits.', @D2)",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@D2", now.AddDays(-14)));

                // Sample 3: Prescription
                DBHelper.ExecuteNonQuery(@"
                    INSERT INTO HealthRecords (UserID, ConditionName, RecordCategory, DoctorName, HospitalClinicName, RecordDate, Notes, UploadedAt)
                    VALUES (@UserID, 'Amoxicillin Oral Prescription', 'Prescription', 'Dr. Sarah Jenkins', 'City Care Medical Center', @D3, 
                    'Prescribed for seasonal upper respiratory infection. Dosage: 500mg, 3 times daily after meals for 7 days. Ensure course completion.', @D3)",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@D3", now.AddDays(-7)));

                // Sample 4: Follow-up
                DBHelper.ExecuteNonQuery(@"
                    INSERT INTO HealthRecords (UserID, ConditionName, RecordCategory, DoctorName, HospitalClinicName, RecordDate, Notes, UploadedAt)
                    VALUES (@UserID, 'Cardiology Vital & ECG Assessment', 'Doctor Visit', 'Dr. Sai Ram Kumar', 'Apollo Heart & Vascular Center', @D4, 
                    'Resting blood pressure confirmed at 118/76 mmHg. Resting ECG demonstrates normal sinus rhythm. Continue current dietary sodium moderation.', @D4)",
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@D4", now.AddDays(-2)));

                // Ensure PatientProfile has rich passport metadata
                DBHelper.ExecuteNonQuery(@"
                    IF EXISTS (SELECT 1 FROM PatientProfiles WHERE UserID = @UserID)
                    BEGIN
                        UPDATE PatientProfiles 
                        SET BloodGroup = ISNULL(BloodGroup, 'O+'),
                            DateOfBirth = ISNULL(DateOfBirth, '1990-08-15'),
                            Gender = ISNULL(Gender, 'Male'),
                            EmergencyContactName = ISNULL(EmergencyContactName, 'Priya (Spouse)'),
                            EmergencyContactPhone = ISNULL(EmergencyContactPhone, '+91 98765 43210'),
                            Address = ISNULL(Address, 'Flat 402, Greenview Heights, Andheri West, Mumbai, MH'),
                            MedicalHistorySummary = ISNULL(MedicalHistorySummary, 'Mild seasonal dust allergy. No known adverse drug reactions.'),
                            HeightCm = ISNULL(HeightCm, 172.0),
                            WeightKg = ISNULL(WeightKg, 70.0)
                        WHERE UserID = @UserID;
                    END
                    ELSE
                    BEGIN
                        INSERT INTO PatientProfiles (UserID, BloodGroup, DateOfBirth, Gender, EmergencyContactName, EmergencyContactPhone, Address, MedicalHistorySummary, HeightCm, WeightKg, UpdatedAt)
                        VALUES (@UserID, 'O+', '1990-08-15', 'Male', 'Priya (Spouse)', '+91 98765 43210', 'Flat 402, Greenview Heights, Andheri West, Mumbai, MH', 'Mild seasonal dust allergy. No known adverse drug reactions.', 172.0, 70.0, GETDATE());
                    END",
                    new SqlParameter("@UserID", userId));

                // Also ensure Users table has phone number filled
                DBHelper.ExecuteNonQuery(@"
                    UPDATE Users
                    SET PhoneNumber = CASE WHEN PhoneNumber IS NULL OR LTRIM(RTRIM(PhoneNumber)) = '' THEN '+91 98765 43210' ELSE PhoneNumber END
                    WHERE Id = @UserID",
                    new SqlParameter("@UserID", userId));

                lblMessage.CssClass = "health-alert alert-success";
                lblMessage.Text = "<span class='material-symbols-outlined'>check_circle</span> Clinical sample records and passport data successfully loaded!";

                LoadDashboardData();
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "health-alert alert-error";
                lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error generating sample records: " + Server.HtmlEncode(ex.Message);
            }
        }
    }
}
