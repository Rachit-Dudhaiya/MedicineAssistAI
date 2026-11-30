-- ==============================================
-- MEDICINE ASSIST AI - DATABASE SETUP SCRIPT
-- ==============================================
-- Run this script in SQL Server / LocalDB to create the database and tables.
-- Note: Data/DBHelper.cs also auto-initializes any missing tables on first connection.

IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'MedicineAssist')
BEGIN
    CREATE DATABASE MedicineAssist;
END
GO

USE MedicineAssist;
GO

IF OBJECT_ID('Users', 'U') IS NULL
CREATE TABLE [dbo].[Users] (
    [Id] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [FullName] VARCHAR(100) NOT NULL,
    [Email] VARCHAR(150) NOT NULL UNIQUE,
    [PasswordHash] VARCHAR(255) NOT NULL,
    [PhoneNumber] VARCHAR(20) NULL DEFAULT '',
    [Role] VARCHAR(50) NOT NULL DEFAULT 'Patient',
    [IsActive] BIT NOT NULL DEFAULT 1,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('PatientProfiles', 'U') IS NULL
CREATE TABLE [dbo].[PatientProfiles] (
    [ProfileID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL,
    [DateOfBirth] DATE NULL,
    [Gender] VARCHAR(20) NULL,
    [BloodGroup] VARCHAR(10) NULL,
    [EmergencyContactName] VARCHAR(100) NULL,
    [EmergencyContactPhone] VARCHAR(20) NULL,
    [Address] NVARCHAR(MAX) NULL,
    [MedicalHistorySummary] NVARCHAR(MAX) NULL,
    [HeightCm] DECIMAL(5,2) NULL,
    [WeightKg] DECIMAL(5,2) NULL,
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('FamilyMembers', 'U') IS NULL
CREATE TABLE [dbo].[FamilyMembers] (
    [MemberID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL,
    [FullName] VARCHAR(100) NOT NULL,
    [Relationship] VARCHAR(50) NOT NULL,
    [DateOfBirth] DATE NULL,
    [Notes] NVARCHAR(500) NULL,
    [CreatedAt] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('AdminProfiles', 'U') IS NULL
CREATE TABLE [dbo].[AdminProfiles] (
    [AdminProfileID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL UNIQUE,
    [Department] VARCHAR(150) NULL,
    [BadgeID] VARCHAR(50) NULL,
    [SecurityClearance] VARCHAR(50) NULL,
    [EmergencyEscalationPhone] VARCHAR(30) NULL,
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('ContactInquiries', 'U') IS NULL
CREATE TABLE [dbo].[ContactInquiries] (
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

IF OBJECT_ID('MedicineScans', 'U') IS NULL
CREATE TABLE [dbo].[MedicineScans] (
    [ScanID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL,
    [MedicineName] VARCHAR(150) NULL,
    [DosageInstruction] NVARCHAR(MAX) NULL,
    [FilePath] VARCHAR(255) NULL,
    [ParsedText] NVARCHAR(MAX) NULL,
    [ScanDate] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('ReportScans', 'U') IS NULL
CREATE TABLE [dbo].[ReportScans] (
    [ReportID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL,
    [ReportName] VARCHAR(150) NOT NULL,
    [ReportType] VARCHAR(50) NULL,
    [FilePath] VARCHAR(255) NULL,
    [ExtractedMetrics] NVARCHAR(MAX) NULL,
    [ScanDate] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('HealthRecords', 'U') IS NULL
CREATE TABLE [dbo].[HealthRecords] (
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

IF OBJECT_ID('MedicineReminders', 'U') IS NULL
CREATE TABLE [dbo].[MedicineReminders] (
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

IF OBJECT_ID('DoseLogs', 'U') IS NULL
CREATE TABLE [dbo].[DoseLogs] (
    [LogID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL,
    [ReminderID] INT NULL,
    [MedicineName] VARCHAR(150) NOT NULL,
    [Status] VARCHAR(20) NOT NULL DEFAULT 'Taken',
    [TakenAt] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('HealthAnalytics', 'U') IS NULL
CREATE TABLE [dbo].[HealthAnalytics] (
    [VitalID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL,
    [SystolicBP] INT NULL,
    [DiastolicBP] INT NULL,
    [BloodGlucose] DECIMAL(5,2) NULL,
    [WeightKg] DECIMAL(5,2) NULL,
    [HeartRate] INT NULL,
    [MealContext] VARCHAR(50) NULL,
    [Notes] NVARCHAR(MAX) NULL,
    [RecordedDate] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('Clinics', 'U') IS NULL
CREATE TABLE [dbo].[Clinics] (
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

IF OBJECT_ID('ClinicAppointments', 'U') IS NULL
CREATE TABLE [dbo].[ClinicAppointments] (
    [AppointmentID] INT IDENTITY(1,1) NOT NULL PRIMARY KEY,
    [UserID] INT NOT NULL,
    [ClinicName] VARCHAR(150) NOT NULL,
    [Address] NVARCHAR(255) NULL,
    [Status] VARCHAR(50) NOT NULL DEFAULT 'Requested',
    [RequestedAt] DATETIME NOT NULL DEFAULT GETDATE()
);

IF OBJECT_ID('SystemSettings', 'U') IS NULL
CREATE TABLE [dbo].[SystemSettings] (
    [SettingKey] VARCHAR(100) NOT NULL PRIMARY KEY,
    [SettingValue] NVARCHAR(MAX) NULL,
    [UpdatedAt] DATETIME NOT NULL DEFAULT GETDATE()
);

IF NOT EXISTS (SELECT * FROM Clinics)
INSERT INTO Clinics (ClinicName, Category, Address, Phone, DistanceKM, OperatingHours, IsVerified) VALUES
('City Central Hospital', 'Hospital', '123 Main St, Mumbai', '9876543210', 2.5, 'Open 24/7', 1),
('Sunrise Pharmacy', 'Pharmacy', '45 Elm Street, Delhi', '9123456780', 1.2, '08:00 AM - 11:00 PM', 1);
GO
