-- =====================================================================
-- MedicineAssist AI - Visual Studio Table Script (App_Data\Database1.mdf)
-- File: App_Data/schema_sqlserver.sql
-- Compatible with both IDENTITY and non-IDENTITY Id column schemas
-- =====================================================================

-- 1. Safely drop foreign keys referencing Users to allow dropping and recreating Users table
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_PatientProfiles_Users')
    ALTER TABLE [dbo].[PatientProfiles] DROP CONSTRAINT [FK_PatientProfiles_Users];
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_HealthRecords_Users')
    ALTER TABLE [dbo].[HealthRecords] DROP CONSTRAINT [FK_HealthRecords_Users];
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_MedicineReminders_Users')
    ALTER TABLE [dbo].[MedicineReminders] DROP CONSTRAINT [FK_MedicineReminders_Users];
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_MedicineScans_Users')
    ALTER TABLE [dbo].[MedicineScans] DROP CONSTRAINT [FK_MedicineScans_Users];
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_ReportScans_Users')
    ALTER TABLE [dbo].[ReportScans] DROP CONSTRAINT [FK_ReportScans_Users];
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_HealthAnalytics_Users')
    ALTER TABLE [dbo].[HealthAnalytics] DROP CONSTRAINT [FK_HealthAnalytics_Users];
IF EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_PasswordResets_Users')
    ALTER TABLE [dbo].[PasswordResets] DROP CONSTRAINT [FK_PasswordResets_Users];
GO

-- 2. Drop existing incomplete Users table if it exists
IF EXISTS (SELECT * FROM sys.tables WHERE name = 'Users')
    DROP TABLE [dbo].[Users];
GO

-- 3. Create Users Table with IDENTITY(1,1) Primary Key
CREATE TABLE [dbo].[Users]
(
    [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [FullName] VARCHAR(50) NOT NULL,
    [Email] VARCHAR(50) NOT NULL UNIQUE,
    [PasswordHash] VARCHAR(255) NOT NULL,
    [PhoneNumber] VARCHAR(20) NULL DEFAULT '',
    [Role] VARCHAR(50) NOT NULL DEFAULT 'Patient',
    [IsActive] BIT NOT NULL DEFAULT 1,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
);
GO

-- 4. Extended Patient Profiles Table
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

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_PatientProfiles_Users')
    ALTER TABLE [dbo].[PatientProfiles] ADD CONSTRAINT [FK_PatientProfiles_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE;
GO

-- 5. Digital Health Records Vault Table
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

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_HealthRecords_Users')
    ALTER TABLE [dbo].[HealthRecords] ADD CONSTRAINT [FK_HealthRecords_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE;
GO

-- 6. Medicine Reminders Schedule Table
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
        [IsActive] BIT NOT NULL DEFAULT 1,
        [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_MedicineReminders_Users')
    ALTER TABLE [dbo].[MedicineReminders] ADD CONSTRAINT [FK_MedicineReminders_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE;
GO

-- 7. AI Medicine Scans Table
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

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_MedicineScans_Users')
    ALTER TABLE [dbo].[MedicineScans] ADD CONSTRAINT [FK_MedicineScans_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE;
GO

-- 8. Lab Diagnostic Report Scans Table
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

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_ReportScans_Users')
    ALTER TABLE [dbo].[ReportScans] ADD CONSTRAINT [FK_ReportScans_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE;
GO

-- 9. Health Analytics / Vitals Telemetry Table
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

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_HealthAnalytics_Users')
    ALTER TABLE [dbo].[HealthAnalytics] ADD CONSTRAINT [FK_HealthAnalytics_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE;
GO

-- 10. Nearby Clinics & Healthcare Facilities Registry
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
GO

-- 11. Contact Inquiries & Feedback Table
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
GO

-- 12. Password Resets Table
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = 'PasswordResets')
BEGIN
    CREATE TABLE [dbo].[PasswordResets]
    (
        [ResetID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
        [UserID] INT NOT NULL,
        [ResetToken] VARCHAR(255) NOT NULL UNIQUE,
        [ExpirationTime] DATETIME NOT NULL,
        [IsUsed] BIT NOT NULL DEFAULT 0,
        [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
    );
END

IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_PasswordResets_Users')
    ALTER TABLE [dbo].[PasswordResets] ADD CONSTRAINT [FK_PasswordResets_Users] FOREIGN KEY ([UserID]) REFERENCES [dbo].[Users]([Id]) ON DELETE CASCADE;
GO

-- =====================================================================
-- Seed Initial Sample Data into Users Table
-- =====================================================================

IF COLUMNPROPERTY(OBJECT_ID('Users'), 'Id', 'IsIdentity') = 1
BEGIN
    IF NOT EXISTS (SELECT * FROM [dbo].[Users] WHERE [Email] = 'admin@medicineassist.com')
        INSERT INTO [dbo].[Users] ([FullName], [Email], [PasswordHash], [PhoneNumber], [Role])
        VALUES ('System Administrator', 'admin@medicineassist.com', 'password123', '+1-800-555-0199', 'Admin');

    IF NOT EXISTS (SELECT * FROM [dbo].[Users] WHERE [Email] = 'rachit@gmail.com')
        INSERT INTO [dbo].[Users] ([FullName], [Email], [PasswordHash], [PhoneNumber], [Role])
        VALUES ('Rachit Dudhaiya', 'rachit@gmail.com', 'password123', '+91 9876543210', 'Patient');
END
ELSE
BEGIN
    IF NOT EXISTS (SELECT * FROM [dbo].[Users] WHERE [Email] = 'admin@medicineassist.com')
    BEGIN
        DECLARE @AdminId INT = ISNULL((SELECT MAX(Id) FROM Users), 0) + 1;
        INSERT INTO [dbo].[Users] ([Id], [FullName], [Email], [PasswordHash], [PhoneNumber], [Role])
        VALUES (@AdminId, 'System Administrator', 'admin@medicineassist.com', 'password123', '+1-800-555-0199', 'Admin');
    END

    IF NOT EXISTS (SELECT * FROM [dbo].[Users] WHERE [Email] = 'rachit@gmail.com')
    BEGIN
        DECLARE @RachitId INT = ISNULL((SELECT MAX(Id) FROM Users), 0) + 1;
        INSERT INTO [dbo].[Users] ([Id], [FullName], [Email], [PasswordHash], [PhoneNumber], [Role])
        VALUES (@RachitId, 'Rachit Dudhaiya', 'rachit@gmail.com', 'password123', '+91 9876543210', 'Patient');
    END
END

INSERT INTO [dbo].[MedicineReminders] ([UserID], [MedicineName], [Dosage], [Frequency], [ReminderTime])
VALUES 
((SELECT [Id] FROM [dbo].[Users] WHERE [Email] = 'rachit@gmail.com'), 'Amoxicillin 500mg', '1 Tablet', 'Twice Daily', '08:00 AM'),
((SELECT [Id] FROM [dbo].[Users] WHERE [Email] = 'rachit@gmail.com'), 'Metformin 850mg', '1 Tablet', 'Once Daily', '02:00 PM'),
((SELECT [Id] FROM [dbo].[Users] WHERE [Email] = 'rachit@gmail.com'), 'Atorvastatin 10mg', '1 Tablet', 'Bedtime', '09:00 PM');

INSERT INTO [dbo].[Clinics] ([ClinicName], [Category], [Address], [City], [State], [ZipCode], [Phone], [Email], [Latitude], [Longitude], [DistanceKM], [OperatingHours])
VALUES 
('Apollo Specialty Hospital', 'Hospital', 'Near SG Highway, Bodakdev', 'Ahmedabad', 'Gujarat', '380054', '+91 79 6670 1800', 'info@apolloahmedabad.com', 23.0225, 72.5714, 1.2, '24/7 Open'),
('Sterling Cancer & Multispeciality Hospital', 'Hospital', 'Drive-In Road, Memnagar', 'Ahmedabad', 'Gujarat', '380052', '+91 79 4001 1111', 'contact@sterlinghospitals.com', 23.0450, 72.5320, 2.5, '24/7 Open');
GO
