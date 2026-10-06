# MedicineAssist AI — Database Documentation & Schema Specification

## 1. Document Overview

This document defines the complete **MySQL Database Schema** and **Entity-Relationship (ER) Specifications** for **MedicineAssist AI**. 

It serves as the authoritative database reference for all modules including **Authentication**, **Patient Portal**, **Digital Health Records**, **AI Scans**, **Health Analytics**, **Medication Reminders**, **Nearby Clinics**, and the **Admin Dashboard**.

---

## 2. Technical Constraints & Architecture

- **Database Engine:** MySQL Server (v8.0+ / MariaDB)
- **Data Access Layer:** Parameterized MySQL queries (`MySqlCommand`, `MySqlDataReader`, `MySqlDataAdapter`)
- **Connector Library:** `MySql.Data` (MySQL Connector/NET)
- **ASP.NET Integration:** `.NET Framework 4.7.2 Web Forms` via `Web.config` connection strings

---

## 3. Entity-Relationship (ER) Diagram

```mermaid
erDiagram
    USERS {
        int UserID PK
        string FullName
        string Email UK
        string PasswordHash
        string Role "Patient, Admin"
        string PhoneNumber
        boolean IsActive
        datetime LastLoginDate
        datetime CreatedAt
    }

    PATIENT_PROFILES {
        int ProfileID PK
        int UserID FK
        date DateOfBirth
        string Gender
        string BloodGroup
        string EmergencyContactName
        string EmergencyContactPhone
        string Address
        text MedicalHistorySummary
    }

    HEALTH_RECORDS {
        int RecordID PK
        int UserID FK
        string RecordTitle
        string RecordCategory "Prescription, Lab Result, Doctor Note..."
        string DoctorName
        string HospitalClinicName
        date RecordDate
        string FilePath
        text Notes
        datetime UploadedAt
    }

    PASSWORD_RESETS {
        int ResetID PK
        int UserID FK
        string ResetToken UK
        datetime ExpirationTime
        boolean IsUsed
        datetime CreatedAt
    }

    MEDICINE_SCANS {
        int ScanID PK
        int UserID FK
        string MedicineName
        text DosageInstruction
        string ImagePath
        text ParsedText
        datetime ScanDate
    }

    REPORT_SCANS {
        int ReportID PK
        int UserID FK
        string ReportTitle
        string ReportType
        string FilePath
        text ExtractedMetrics
        datetime ScanDate
    }

    HEALTH_ANALYTICS {
        int VitalID PK
        int UserID FK
        int SystolicBP
        int DiastolicBP
        decimal BloodGlucose
        decimal WeightKg
        int HeartRate
        datetime RecordedDate
    }

    MEDICINE_REMINDERS {
        int ReminderID PK
        int UserID FK
        string MedicineName
        string Dosage
        string Frequency
        time ReminderTime
        boolean IsActive
        datetime CreatedAt
    }

    CLINICS {
        int ClinicID PK
        string ClinicName
        string Category
        text Address
        string City
        string State
        string ZipCode
        string ContactNumber
        string Email
        decimal Latitude
        decimal Longitude
        string OperatingHours
        boolean IsVerified
    }

    CONTACT_INQUIRIES {
        int InquiryID PK
        string SenderName
        string SenderEmail
        string PhoneNumber
        string Subject
        text Message
        string Status "Pending, In Progress, Resolved"
        text AdminNotes
        datetime SubmittedAt
        datetime ResolvedAt
    }

    USERS ||--o| PATIENT_PROFILES : "has profile (1:1)"
    USERS ||--o{ HEALTH_RECORDS : "stores records (1:N)"
    USERS ||--o{ PASSWORD_RESETS : "generates (1:N)"
    USERS ||--o{ MEDICINE_SCANS : "scans (1:N)"
    USERS ||--o{ REPORT_SCANS : "uploads (1:N)"
    USERS ||--o{ HEALTH_ANALYTICS : "logs vitals (1:N)"
    USERS ||--o{ MEDICINE_REMINDERS : "schedules (1:N)"
```

---

## 4. Complete SQL DDL Scripts

Run the following SQL script to create the complete database structure in MySQL Workbench or phpMyAdmin:

```sql
-- Create Database
CREATE DATABASE IF NOT EXISTS MedicineAssistDB;
USE MedicineAssistDB;

-- 1. Users Table (Auth & Roles)
CREATE TABLE IF NOT EXISTS Users (
    UserID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(100) NOT NULL,
    Email VARCHAR(150) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Role ENUM('Patient', 'Admin') NOT NULL DEFAULT 'Patient',
    PhoneNumber VARCHAR(20),
    IsActive TINYINT(1) NOT NULL DEFAULT 1,
    LastLoginDate DATETIME NULL,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- 2. Extended Patient Profiles Table
CREATE TABLE IF NOT EXISTS PatientProfiles (
    ProfileID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    DateOfBirth DATE,
    Gender ENUM('Male', 'Female', 'Other'),
    BloodGroup VARCHAR(10),
    EmergencyContactName VARCHAR(100),
    EmergencyContactPhone VARCHAR(20),
    Address TEXT,
    MedicalHistorySummary TEXT,
    UpdatedAt DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 3. Digital Health Records Vault Table
CREATE TABLE IF NOT EXISTS HealthRecords (
    RecordID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    RecordTitle VARCHAR(150) NOT NULL,
    RecordCategory ENUM('Prescription', 'Lab Result', 'Doctor Note', 'Vaccination', 'Discharge Summary', 'Other') NOT NULL DEFAULT 'Prescription',
    DoctorName VARCHAR(100) NULL,
    HospitalClinicName VARCHAR(150) NULL,
    RecordDate DATE NULL,
    FilePath VARCHAR(255) NULL,
    Notes TEXT NULL,
    UploadedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 4. Password Resets Table
CREATE TABLE IF NOT EXISTS PasswordResets (
    ResetID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    ResetToken VARCHAR(255) NOT NULL UNIQUE,
    ExpirationTime DATETIME NOT NULL,
    IsUsed TINYINT(1) NOT NULL DEFAULT 0,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 5. Medicine Scans Table
CREATE TABLE IF NOT EXISTS MedicineScans (
    ScanID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    MedicineName VARCHAR(150),
    DosageInstruction TEXT,
    ImagePath VARCHAR(255),
    ParsedText TEXT,
    ScanDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 6. Lab Report Scans Table
CREATE TABLE IF NOT EXISTS ReportScans (
    ReportID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    ReportTitle VARCHAR(150) NOT NULL,
    ReportType VARCHAR(50),
    FilePath VARCHAR(255),
    ExtractedMetrics TEXT,
    ScanDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 7. Health Analytics / Vitals Telemetry Table
CREATE TABLE IF NOT EXISTS HealthAnalytics (
    VitalID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    SystolicBP INT,
    DiastolicBP INT,
    BloodGlucose DECIMAL(5,2),
    WeightKg DECIMAL(5,2),
    HeartRate INT,
    RecordedDate DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 8. Medicine Reminders Table
CREATE TABLE IF NOT EXISTS MedicineReminders (
    ReminderID INT AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    MedicineName VARCHAR(150) NOT NULL,
    Dosage VARCHAR(50),
    Frequency VARCHAR(50),
    ReminderTime TIME NOT NULL,
    IsActive TINYINT(1) NOT NULL DEFAULT 1,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE
);

-- 9. Clinics & Medical Facilities Registry
CREATE TABLE IF NOT EXISTS Clinics (
    ClinicID INT AUTO_INCREMENT PRIMARY KEY,
    ClinicName VARCHAR(150) NOT NULL,
    Category VARCHAR(50) DEFAULT 'Hospital',
    Address TEXT NOT NULL,
    City VARCHAR(100),
    State VARCHAR(100),
    ZipCode VARCHAR(20),
    ContactNumber VARCHAR(20),
    Email VARCHAR(150),
    Latitude DECIMAL(10, 8),
    Longitude DECIMAL(11, 8),
    OperatingHours VARCHAR(100),
    IsVerified TINYINT(1) NOT NULL DEFAULT 1,
    CreatedAt DATETIME DEFAULT CURRENT_TIMESTAMP
);

-- 10. Contact Inquiries Table
CREATE TABLE IF NOT EXISTS ContactInquiries (
    InquiryID INT AUTO_INCREMENT PRIMARY KEY,
    SenderName VARCHAR(100) NOT NULL,
    SenderEmail VARCHAR(150) NOT NULL,
    PhoneNumber VARCHAR(20),
    Subject VARCHAR(200) NOT NULL,
    Message TEXT NOT NULL,
    Status ENUM('Pending', 'In Progress', 'Resolved') NOT NULL DEFAULT 'Pending',
    AdminNotes TEXT NULL,
    SubmittedAt DATETIME DEFAULT CURRENT_TIMESTAMP,
    ResolvedAt DATETIME NULL
);
```

---

## 5. Screen to Table Mapping Matrix

| Module | Screen / Page | Database Tables Used | Primary Operations |
| :--- | :--- | :--- | :--- |
| **Auth** | `SignIn.aspx` | `Users` | Credentials verification (`Email`, `PasswordHash`, `IsActive`) |
| **Auth** | `SignUp.aspx` | `Users`, `PatientProfiles` | Creates user account & patient profile shell |
| **Auth** | `Forgot.aspx` | `Users`, `PasswordResets` | Generates token & resets password |
| **Patient** | `Dashboard.aspx` | `Users`, `MedicineReminders`, `MedicineScans` | Summary statistics & active reminders |
| **Patient** | `Profile.aspx` | `Users`, `PatientProfiles` | Update patient background & emergency contacts |
| **Patient** | `HealthRecord.aspx` | `HealthRecords` | Central vault for medical documents, prescriptions & doctor notes |
| **Patient** | `MedicineScan.aspx`| `MedicineScans` | Log OCR scan results & identified medicines |
| **Patient** | `ReportScan.aspx` | `ReportScans` | Store lab diagnostic reports & parsed parameters |
| **Patient** | `HealthAnalytics.aspx` | `HealthAnalytics` | Store and plot blood pressure, glucose, weight graphs |
| **Patient** | `MedicineReminder.aspx` | `MedicineReminders` | Add/toggle medication alarms and dosage schedules |
| **Patient** | `NearClinic.aspx` | `Clinics` | Read & filter verified clinic records by location |
| **Admin** | `AdminDashboard.aspx`| `Users`, `Clinics`, `MedicineScans` | High-level system metric counters |
| **Admin** | `UserManage.aspx` | `Users` | Account management, suspend/activate patient accounts |
| **Admin** | `Clinical.aspx` | `Clinics` | Add, update, or remove clinic & hospital listings |
| **Admin** | `ContactManage.aspx`| `ContactInquiries` | Review inquiry messages, add admin notes, update status |
| **Public** | `Contact.aspx` | `ContactInquiries` | Submit user feedback & contact inquiries |

---

## 6. ASP.NET Web Forms Setup Guide

### 1. NuGet Package Requirement
In Visual Studio **Package Manager Console**, install `MySql.Data`:
```powershell
Install-Package MySql.Data
```

### 2. Connection String Configuration (`Web.config`)
Add the MySQL connection string into your `Web.config` file:

```xml
<connectionStrings>
  <add name="MySqlConnection" 
       connectionString="Server=localhost;Database=MedicineAssistDB;Uid=root;Pwd=YourPassword;SSL Mode=None;" 
       providerName="MySql.Data.MySqlClient" />
</connectionStrings>
```

### 3. C# Data Helper Integration (`DBHelper.cs`)
Use `MySqlConnection` and `MySqlCommand` for executing parameterized SQL statements securely.
