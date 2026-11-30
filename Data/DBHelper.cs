using System;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;
using System.Collections.Generic;

namespace MedicineAssistAI.Data
{
    public class DBHelper
    {
        private static string _workingConnectionString = null;
        private static readonly object _syncLock = new object();
        private static bool _schemaInitialized = false;

        private static List<string> GetCandidateConnectionStrings()
        {
            var list = new List<string>();

            // 1. Connection string defined in Web.config
            if (ConfigurationManager.ConnectionStrings["SqlConnection"] != null)
            {
                string webConfigCs = ConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;
                if (!string.IsNullOrWhiteSpace(webConfigCs))
                {
                    list.Add(webConfigCs);
                }
            }

            // 2. LocalDB with MedicineAssist database
            list.Add(@"Server=(localdb)\mssqllocaldb;Database=MedicineAssist;Trusted_Connection=True;Connect Timeout=30;");
            list.Add(@"Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=MedicineAssist;Integrated Security=True;Connect Timeout=30;");

            // 3. LocalDB with MedicineAssistDB (alternate name)
            list.Add(@"Server=(localdb)\mssqllocaldb;Database=MedicineAssistDB;Trusted_Connection=True;Connect Timeout=30;");

            // 4. Standalone default SQL Server instance
            list.Add(@"Server=.;Database=MedicineAssist;Trusted_Connection=True;Connect Timeout=15;");

            // 5. SQLEXPRESS local instance
            list.Add(@"Server=localhost\SQLEXPRESS;Database=MedicineAssist;Trusted_Connection=True;Connect Timeout=15;");

            // 6. LocalDB with AttachDbFilename pointing to Database1.mdf in App_Data
            list.Add(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\Database1.mdf;Initial Catalog=MedicineAssist;Integrated Security=True;Connect Timeout=30;");

            return list;
        }

        public static SqlConnection GetOpenConnection()
        {
            lock (_syncLock)
            {
                // Try cached working connection string first
                if (!string.IsNullOrEmpty(_workingConnectionString))
                {
                    try
                    {
                        var conn = new SqlConnection(_workingConnectionString);
                        conn.Open();
                        EnsureSchema(conn);
                        return conn;
                    }
                    catch
                    {
                        _workingConnectionString = null;
                    }
                }

                // Try candidates
                var candidates = GetCandidateConnectionStrings();
                Exception lastEx = null;

                foreach (var cs in candidates)
                {
                    try
                    {
                        var conn = new SqlConnection(cs);
                        conn.Open();
                        _workingConnectionString = cs;
                        EnsureSchema(conn);
                        return conn;
                    }
                    catch (Exception ex)
                    {
                        lastEx = ex;
                    }
                }

                throw new Exception("Unable to establish a database connection. Please ensure SQL Server / LocalDB is installed and accessible. Details: " + (lastEx != null ? lastEx.Message : "No connection candidates succeeded."));
            }
        }

        public static SqlConnection GetConnection()
        {
            if (!string.IsNullOrEmpty(_workingConnectionString))
            {
                return new SqlConnection(_workingConnectionString);
            }
            if (ConfigurationManager.ConnectionStrings["SqlConnection"] != null)
            {
                return new SqlConnection(ConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString);
            }
            return new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;Initial Catalog=MedicineAssist;Integrated Security=True;Connect Timeout=30;");
        }

        private static void EnsureSchema(SqlConnection conn)
        {
            if (_schemaInitialized) return;

            try
            {
                string checkAndInitSql = @"
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
BEGIN
    CREATE TABLE [dbo].[Users]
    (
        [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [FullName] VARCHAR(100) NOT NULL,
        [Email] VARCHAR(100) NOT NULL UNIQUE,
        [PasswordHash] VARCHAR(255) NOT NULL,
        [PhoneNumber] VARCHAR(20) NULL DEFAULT '',
        [Role] VARCHAR(50) NOT NULL DEFAULT 'Patient',
        [IsActive] BIT NOT NULL DEFAULT 1,
        [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'PatientProfiles')
BEGIN
    CREATE TABLE [dbo].[PatientProfiles]
    (
        [ProfileID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [DateOfBirth] DATE NULL,
        [Gender] VARCHAR(20) NULL,
        [BloodGroup] VARCHAR(10) NULL,
        [EmergencyContactName] VARCHAR(100) NULL,
        [EmergencyContactPhone] VARCHAR(20) NULL,
        [Address] NVARCHAR(MAX) NULL,
        [MedicalHistorySummary] NVARCHAR(MAX) NULL,
        [UpdatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

-- Extended profile columns (also used by Admin profile persistence)
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[PatientProfiles]') AND name = 'HeightCm')
    ALTER TABLE [dbo].[PatientProfiles] ADD [HeightCm] DECIMAL(5,2) NULL;
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[PatientProfiles]') AND name = 'WeightKg')
    ALTER TABLE [dbo].[PatientProfiles] ADD [WeightKg] DECIMAL(5,2) NULL;

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'HealthRecords')
BEGIN
    CREATE TABLE [dbo].[HealthRecords]
    (
        [RecordID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [ConditionName] VARCHAR(150) NOT NULL,
        [RecordCategory] VARCHAR(50) NOT NULL DEFAULT 'Prescription',
        [DoctorName] VARCHAR(100) NULL,
        [HospitalClinicName] VARCHAR(150) NULL,
        [RecordDate] DATE NULL,
        [FilePath] VARCHAR(255) NULL,
        [Notes] NVARCHAR(MAX) NULL,
        [UploadedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[HealthRecords]') AND name = 'RecordCategory')
    ALTER TABLE [dbo].[HealthRecords] ADD [RecordCategory] VARCHAR(50) NOT NULL DEFAULT 'Prescription';
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[HealthRecords]') AND name = 'DoctorName')
    ALTER TABLE [dbo].[HealthRecords] ADD [DoctorName] VARCHAR(100) NULL;
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[HealthRecords]') AND name = 'HospitalClinicName')
    ALTER TABLE [dbo].[HealthRecords] ADD [HospitalClinicName] VARCHAR(150) NULL;
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[HealthRecords]') AND name = 'FilePath')
    ALTER TABLE [dbo].[HealthRecords] ADD [FilePath] VARCHAR(255) NULL;

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'MedicineReminders')
BEGIN
    CREATE TABLE [dbo].[MedicineReminders]
    (
        [ReminderID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [MedicineName] VARCHAR(150) NOT NULL,
        [Dosage] VARCHAR(50) NULL,
        [Frequency] VARCHAR(50) NULL,
        [ReminderTime] VARCHAR(50) NOT NULL,
        [Instructions] VARCHAR(100) NULL,
        [StartDate] DATE NULL,
        [EndDate] DATE NULL,
        [IsActive] BIT NOT NULL DEFAULT 1,
        [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[MedicineReminders]') AND name = 'StartDate')
    ALTER TABLE [dbo].[MedicineReminders] ADD [StartDate] DATE NULL;
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[MedicineReminders]') AND name = 'EndDate')
    ALTER TABLE [dbo].[MedicineReminders] ADD [EndDate] DATE NULL;
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[MedicineReminders]') AND name = 'Instructions')
    ALTER TABLE [dbo].[MedicineReminders] ADD [Instructions] VARCHAR(100) NULL;

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'FamilyMembers')
BEGIN
    CREATE TABLE [dbo].[FamilyMembers]
    (
        [MemberID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [FullName] VARCHAR(100) NOT NULL,
        [Relationship] VARCHAR(50) NOT NULL,
        [DateOfBirth] DATE NULL,
        [Notes] NVARCHAR(500) NULL,
        [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'AdminProfiles')
BEGIN
    CREATE TABLE [dbo].[AdminProfiles]
    (
        [AdminProfileID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL UNIQUE,
        [Department] VARCHAR(150) NULL,
        [BadgeID] VARCHAR(50) NULL,
        [SecurityClearance] VARCHAR(50) NULL,
        [EmergencyEscalationPhone] VARCHAR(30) NULL,
        [UpdatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ClinicAppointments')
BEGIN
    CREATE TABLE [dbo].[ClinicAppointments]
    (
        [AppointmentID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [ClinicName] VARCHAR(150) NOT NULL,
        [Address] NVARCHAR(255) NULL,
        [Status] VARCHAR(50) NOT NULL DEFAULT 'Requested',
        [RequestedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'SystemSettings')
BEGIN
    CREATE TABLE [dbo].[SystemSettings]
    (
        [SettingKey] VARCHAR(100) NOT NULL PRIMARY KEY,
        [SettingValue] NVARCHAR(MAX) NULL,
        [UpdatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'DoseLogs')
BEGIN
    CREATE TABLE [dbo].[DoseLogs]
    (
        [LogID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [ReminderID] INT NULL,
        [MedicineName] VARCHAR(150) NOT NULL,
        [Status] VARCHAR(20) NOT NULL DEFAULT 'Taken',
        [TakenAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'MedicineScans')
BEGIN
    CREATE TABLE [dbo].[MedicineScans]
    (
        [ScanID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [MedicineName] VARCHAR(150) NULL,
        [DosageInstruction] NVARCHAR(MAX) NULL,
        [FilePath] VARCHAR(255) NULL,
        [ParsedText] NVARCHAR(MAX) NULL,
        [ScanDate] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ReportScans')
BEGIN
    CREATE TABLE [dbo].[ReportScans]
    (
        [ReportID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [ReportName] VARCHAR(150) NOT NULL,
        [ReportType] VARCHAR(50) NULL,
        [FilePath] VARCHAR(255) NULL,
        [ExtractedMetrics] NVARCHAR(MAX) NULL,
        [ScanDate] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'HealthAnalytics')
BEGIN
    CREATE TABLE [dbo].[HealthAnalytics]
    (
        [VitalID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [SystolicBP] INT NULL,
        [DiastolicBP] INT NULL,
        [BloodGlucose] DECIMAL(5,2) NULL,
        [WeightKg] DECIMAL(5,2) NULL,
        [HeartRate] INT NULL,
        [RecordedDate] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[HealthAnalytics]') AND name = 'MealContext')
    ALTER TABLE [dbo].[HealthAnalytics] ADD [MealContext] VARCHAR(50) NULL;
IF NOT EXISTS (SELECT * FROM sys.columns WHERE object_id = OBJECT_ID(N'[dbo].[HealthAnalytics]') AND name = 'Notes')
    ALTER TABLE [dbo].[HealthAnalytics] ADD [Notes] NVARCHAR(MAX) NULL;

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'Clinics')
BEGIN
    CREATE TABLE [dbo].[Clinics]
    (
        [ClinicID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [ClinicName] VARCHAR(150) NOT NULL,
        [Category] VARCHAR(50) NOT NULL DEFAULT 'Hospital',
        [Address] NVARCHAR(MAX) NULL,
        [City] VARCHAR(100) NULL,
        [State] VARCHAR(100) NULL,
        [ZipCode] VARCHAR(20) NULL,
        [Phone] VARCHAR(20) NULL,
        [Email] VARCHAR(150) NULL,
        [Latitude] DECIMAL(10, 8) NULL,
        [Longitude] DECIMAL(11, 8) NULL,
        [DistanceKM] DECIMAL(5,2) NOT NULL DEFAULT 0.0,
        [OperatingHours] VARCHAR(100) NULL,
        [IsVerified] BIT NOT NULL DEFAULT 1,
        [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'ContactInquiries')
BEGIN
    CREATE TABLE [dbo].[ContactInquiries]
    (
        [InquiryID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [Name] VARCHAR(100) NOT NULL,
        [Email] VARCHAR(150) NOT NULL,
        [PhoneNumber] VARCHAR(20) NULL,
        [Subject] VARCHAR(200) NULL DEFAULT 'General Inquiry',
        [Message] NVARCHAR(MAX) NOT NULL,
        [Status] VARCHAR(50) NOT NULL DEFAULT 'Pending',
        [AdminNotes] NVARCHAR(MAX) NULL,
        [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE(),
        [ResolvedAt] DATETIME NULL
    );
END

-- Seed initial Users if table is empty
IF (SELECT COUNT(*) FROM [dbo].[Users]) = 0
BEGIN
    INSERT INTO [dbo].[Users] ([FullName], [Email], [PasswordHash], [PhoneNumber], [Role], [IsActive], [CreatedAt])
    VALUES 
    ('System Administrator', 'admin@medicineassist.com', 'password123', '+1-800-555-0199', 'ADMIN', 1, DATEADD(month, -3, GETDATE())),
    ('Rachit Dudhaiya', 'rachit@gmail.com', 'password123', '+91 9876543210', 'DOCTOR', 1, DATEADD(day, -45, GETDATE())),
    ('Kanhai Patel', 'kanhai@gmail.com', 'password123', '+91 9825123456', 'PATIENT', 1, DATEADD(day, -30, GETDATE())),
    ('Yash Sharma', 'yash@gmail.com', 'password123', '+91 9898112233', 'DOCTOR', 1, DATEADD(day, -20, GETDATE())),
    ('Rajibul Islam', 'rajibul@gmail.com', 'password123', '+91 9712334455', 'PATIENT', 0, DATEADD(day, -10, GETDATE()));
END

-- Ensure dudhaiyarachit45@gmail.com with password abc123 is verified and active
IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Email] = 'dudhaiyarachit45@gmail.com')
BEGIN
    INSERT INTO [dbo].[Users] ([FullName], [Email], [PasswordHash], [PhoneNumber], [Role], [IsActive], [CreatedAt])
    VALUES ('Rachit Dudhaiya', 'dudhaiyarachit45@gmail.com', 'abc123', '+91 9876543210', 'Admin', 1, GETDATE());
END
ELSE
BEGIN
    UPDATE [dbo].[Users] SET [PasswordHash] = 'abc123', [Role] = 'Admin', [IsActive] = 1 WHERE [Email] = 'dudhaiyarachit45@gmail.com';
END

-- Ensure kanhaimetaliya2@gmail.com with password abc123 is verified and active
IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Email] = 'kanhaimetaliya2@gmail.com')
BEGIN
    INSERT INTO [dbo].[Users] ([FullName], [Email], [PasswordHash], [PhoneNumber], [Role], [IsActive], [CreatedAt])
    VALUES ('Kanhai Metaliya', 'kanhaimetaliya2@gmail.com', 'abc123', '+91 9825123456', 'Patient', 1, GETDATE());
END
ELSE
BEGIN
    UPDATE [dbo].[Users] SET [PasswordHash] = 'abc123', [IsActive] = 1 WHERE [Email] = 'kanhaimetaliya2@gmail.com';
END

-- Ensure apixgamer40@gmail.com with password abc1234 is verified and active
IF NOT EXISTS (SELECT 1 FROM [dbo].[Users] WHERE [Email] = 'apixgamer40@gmail.com')
BEGIN
    INSERT INTO [dbo].[Users] ([FullName], [Email], [PasswordHash], [PhoneNumber], [Role], [IsActive], [CreatedAt])
    VALUES ('Patient User', 'apixgamer40@gmail.com', 'abc1234', '+91 9876543210', 'Patient', 1, GETDATE());
END
ELSE
BEGIN
    UPDATE [dbo].[Users] SET [PasswordHash] = 'abc1234', [Role] = 'Patient', [IsActive] = 1 WHERE [Email] = 'apixgamer40@gmail.com';
END

-- Seed initial ContactInquiries if table is empty
IF (SELECT COUNT(*) FROM [dbo].[ContactInquiries]) = 0
BEGIN
    INSERT INTO [dbo].[ContactInquiries] ([Name], [Email], [PhoneNumber], [Subject], [Message], [Status], [CreatedAt])
    VALUES
    ('Shreya Patel', 'shreya@gmail.com', '+91 9824012345', 'System Navigation', 'Need guidance on navigating the clinical analytics dashboard.', 'Active', DATEADD(day, -5, GETDATE())),
    ('Mayur Reyes', 'mreyes@gmail.com', '+1 555-014-9922', 'System Access Request', 'Requesting clinic administrator verification for Mercy Medical Center.', 'Pending', DATEADD(day, -3, GETDATE())),
    ('Rachit Doctor', 'rachit@gmail.com', '+91 9876543210', 'Prescription OCR Feedback', 'The AI prescription scanner works wonderfully for hand-written notes.', 'Active', DATEADD(day, -1, GETDATE()));
END
";
                using (var cmd = new SqlCommand(checkAndInitSql, conn))
                {
                    cmd.ExecuteNonQuery();
                }
                _schemaInitialized = true;
            }
            catch
            {
                // Ignore schema initialization errors (e.g. read-only user or existing schema)
            }
        }

        public static int ExecuteNonQuery(string query, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetOpenConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null)
                    {
                        foreach (var p in parameters)
                        {
                            cmd.Parameters.Add((SqlParameter)((ICloneable)p).Clone());
                        }
                    }
                    return cmd.ExecuteNonQuery();
                }
            }
        }

        public static DataTable ExecuteReader(string query, params SqlParameter[] parameters)
        {
            DataTable dt = new DataTable();
            using (SqlConnection conn = GetOpenConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null)
                    {
                        foreach (var p in parameters)
                        {
                            cmd.Parameters.Add((SqlParameter)((ICloneable)p).Clone());
                        }
                    }
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        da.Fill(dt);
                    }
                }
            }
            return dt;
        }

        public static object ExecuteScalar(string query, params SqlParameter[] parameters)
        {
            using (SqlConnection conn = GetOpenConnection())
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    if (parameters != null)
                    {
                        foreach (var p in parameters)
                        {
                            cmd.Parameters.Add((SqlParameter)((ICloneable)p).Clone());
                        }
                    }
                    return cmd.ExecuteScalar();
                }
            }
        }
    }
}
