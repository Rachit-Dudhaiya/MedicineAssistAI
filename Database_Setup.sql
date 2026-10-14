-- ==============================================
-- MEDICINE ASSIST AI - DATABASE SETUP SCRIPT
-- ==============================================
-- Run this script in SQL Server (LocalDB) to create the tables.

IF NOT EXISTS (SELECT * FROM sys.databases WHERE name = 'MedicineAssist') 
BEGIN
    CREATE DATABASE MedicineAssist;
END
GO

USE MedicineAssist;
GO

IF OBJECT_ID('Users', 'U') IS NULL
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Phone VARCHAR(15) NULL,
    Role VARCHAR(50) NOT NULL,
    CreatedAt DATETIME NOT NULL
);

IF OBJECT_ID('ContactInquiries', 'U') IS NULL
CREATE TABLE ContactInquiries (
    InquiryID INT IDENTITY(1,1) PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL,
    Message NVARCHAR(MAX) NOT NULL,
    CreatedAt DATETIME NOT NULL
);

IF OBJECT_ID('MedicineScans', 'U') IS NULL
CREATE TABLE MedicineScans (
    ScanID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    MedicineName VARCHAR(150) NOT NULL,
    FilePath VARCHAR(255) NOT NULL,
    ScanDate DATETIME NOT NULL
);

IF OBJECT_ID('ReportScans', 'U') IS NULL
CREATE TABLE ReportScans (
    ReportID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    ReportName VARCHAR(150) NOT NULL,
    FilePath VARCHAR(255) NOT NULL,
    ScanDate DATETIME NOT NULL
);

IF OBJECT_ID('HealthRecords', 'U') IS NULL
CREATE TABLE HealthRecords (
    RecordID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    ConditionName VARCHAR(150) NOT NULL,
    RecordDate DATE NOT NULL,
    Notes NVARCHAR(MAX)
);

IF OBJECT_ID('MedicineReminders', 'U') IS NULL
CREATE TABLE MedicineReminders (
    ReminderID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    MedicineName VARCHAR(150) NOT NULL,
    ReminderTime VARCHAR(10) NOT NULL,
    Dosage VARCHAR(50) NOT NULL
);

IF OBJECT_ID('Clinics', 'U') IS NULL
CREATE TABLE Clinics (
    ClinicID INT IDENTITY(1,1) PRIMARY KEY,
    ClinicName VARCHAR(150) NOT NULL,
    Address VARCHAR(255) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    DistanceKM DECIMAL(5,2) NOT NULL
);

IF NOT EXISTS (SELECT * FROM Clinics)
INSERT INTO Clinics (ClinicName, Address, Phone, DistanceKM) VALUES 
('City Central Hospital', '123 Main St, Mumbai', '9876543210', 2.5),
('Sunrise Pharmacy', '45 Elm Street, Delhi', '9123456780', 1.2);
