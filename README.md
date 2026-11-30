<div align="center">

# 🏥 MedicineAssist AI

### *Empowering Personal Healthcare Management with AI & ASP.NET Web Forms*

[![Framework](https://img.shields.io/badge/.NET%20Framework-v4.7.2-512BD4?style=for-the-badge&logo=dotnet&logoColor=white)](https://dotnet.microsoft.com/)
[![C#](https://img.shields.io/badge/C%23-ASP.NET%20Web%20Forms-239120?style=for-the-badge&logo=c-sharp&logoColor=white)](https://docs.microsoft.com/en-us/aspnet/)
[![Database](https://img.shields.io/badge/Database-SQL%20Server%20%2F%20LocalDB-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)](https://www.microsoft.com/en-us/sql-server)
[![IDE](https://img.shields.io/badge/IDE-Visual%20Studio-5C2D91?style=for-the-badge&logo=visual-studio&logoColor=white)](https://visualstudio.microsoft.com/)
[![License](https://img.shields.io/badge/License-MIT-green.style=for-the-badge?style=for-the-badge)](#license)

<br />

> **MedicineAssist AI** is a comprehensive, intelligent healthcare assistance web application designed to bridge the gap between patients, medical data, and clinical insights. Built with **ASP.NET Framework Web Forms**, **C#**, **SQL Server / LocalDB**, and **local Tesseract OCR**, it provides offline medicine identification, lab report scanning, health analytics, smart medication reminders, and administrative management.

<br />

[✨ Features](#-key-features) •
[📸 UI Showcase](#-app-showcase) •
[🏗️ Architecture](#%EF%B8%8F-system-architecture) •
[📁 Project Structure](#-project-structure) •
[🚀 Getting Started](#-getting-started) •
[🔒 Security](#-security--validation)

---

</div>

## 📌 Table of Contents

- [🌟 Overview](#-overview)
- [✨ Key Features](#-key-features)
- [📸 App Showcase](#-app-showcase)
- [🏗️ System Architecture](#%EF%B8%8F-system-architecture)
- [🧩 Application Modules](#-application-modules)
  - [🌐 Public / Guest Portal](#1-public--guest-portal)
  - [🔐 Authentication](#2-authentication)
  - [🩺 Patient Portal](#3-patient-portal)
  - [⚙️ Admin Dashboard](#4-admin-dashboard)
- [🛠️ Tech Stack](#%EF%B8%8F-tech-stack)
- [📁 Project Structure](#-project-structure)
- [🚀 Getting Started](#-getting-started)
- [🔒 Security & Validation](#-security--validation)
- [📜 License](#-license)

---

## 🌟 Overview

Modern healthcare management often suffers from fragmented medical records, unclear dosage schedules, and complex lab diagnostic sheets. **MedicineAssist AI** solves these challenges by combining intuitive web interfaces with AI-assisted scanning and smart tracking.

### Core Objectives:
* 🤖 **AI-Assisted Guidance**: Help patients instantly query health concerns via an integrated AI Chatbot.
* 💊 **Smart Prescription & Medicine Recognition**: Identify medications and parse lab reports.
* 📊 **Vitals & Analytics Visualization**: Track historical health trends through interactive charts.
* ⏰ **Medication Adherence**: Timely reminder management to ensure regular dosage compliance.
* 🏥 **Clinic Discovery**: Direct patients to nearby hospitals and clinics based on location.
* 🛡️ **Role-Based Control**: Complete administrative suite for user oversight, clinical data, and inquiry support.

---

## ✨ Key Features

| Feature Category | Capabilities & Highlights |
| :--- | :--- |
| **🤖 AI Healthcare Assistant** | Real-time conversational AI chatbot for instant health inquiries and guidance. |
| **📷 Medicine Recognition** | Image-based scanner to identify medicines, dosages, and usage instructions. |
| **📄 Lab Report OCR Scanner** | Digitizes medical lab test sheets and extracts vital metrics automatically. |
| **📊 Health Analytics** | Interactive graphs displaying key patient health trends and historical telemetry. |
| **⏰ Dosage Reminders** | Custom pill notification schedules with time, frequency, and status tracking. |
| **🏥 Nearby Clinic Finder** | Search and view nearby hospitals and clinics with contact and service details. |
| **📁 Digital Health Records** | Secure central vault for diagnostic reports, doctor notes, and prescriptions. |
| **👑 Admin Control Panel** | Comprehensive platform management including user lists, clinical entities, and contact support. |

---

## 📸 Website Showcase

<div align="center">

### 🩺 Patient Workspace

| Patient Dashboard | AI Health Chatbot |
|:---:|:---:|
| <img src="./All%20Pages/Patient-Dashborad.png" alt="Patient Dashboard" width="400"/> | <img src="./All%20Pages/chat%20bot.png" alt="AI Chatbot" width="400"/> |

| Medicine Recognition | Lab Report Scanner |
|:---:|:---:|
| <img src="./All%20Pages/medicine%20%20scan.png" alt="Medicine Scan" width="400"/> | <img src="./All%20Pages/Report%20Scan.png" alt="Report Scan" width="400"/> |

| Health Analytics | Medicine Reminders |
|:---:|:---:|
| <img src="./All%20Pages/health%20analytic.png" alt="Health Analytics" width="400"/> | <img src="./All%20Pages/medicine%20reminder.png" alt="Medicine Reminders" width="400"/> |

<br/>

### ⚙️ Administrative Portal

| Admin Dashboard | User Management |
|:---:|:---:|
| <img src="./All%20Pages/Admin-Dashborad.png" alt="Admin Dashboard" width="400"/> | <img src="./All%20Pages/User%20Manage.png" alt="User Management" width="400"/> |

| Clinical Management | Contact Inquiries |
|:---:|:---:|
| <img src="./All%20Pages/Clinical.png" alt="Clinical Management" width="400"/> | <img src="./All%20Pages/Contact%20manage.png" alt="Contact Management" width="400"/> |

<br/>

### 🌐 Public & Landing Pages

| Public Home | Features Overview |
|:---:|:---:|
| <img src="./All%20Pages/Home.png" alt="Home Landing Page" width="400"/> | <img src="./All%20Pages/Features.png" alt="Features Page" width="400"/> |

</div>

---

## 🏗️ System Architecture

```mermaid
flowchart TD
    subgraph Public_Layer ["🌐 Public / Guest Layer"]
        A[Guest User] --> B[Landing Page / Home.aspx]
        B --> C[About / Features / How It Works]
        B --> D[Contact Us Form]
    end

    subgraph Auth_Layer ["🔐 Authentication Layer"]
        E[Sign In / Sign Up] --> F{Authentication Guard}
        F -->|Patient Credentials| G[Patient Portal]
        F -->|Admin Credentials| H[Admin Portal]
    end

    subgraph Patient_Layer ["🩺 Patient Workspace"]
        G --> G1[AI Health Chatbot]
        G --> G2[Medicine & Report OCR Scanner]
        G --> G3[Health Analytics & Vitals]
        G --> G4[Medicine Reminders]
        G --> G5[Digital Health Records]
        G --> G6[Nearby Clinic Locator]
    end

    subgraph Admin_Layer ["⚙️ Admin Management"]
        H --> H1[System Analytics Dashboard]
        H --> H2[User Management]
        H --> H3[Clinical & Hospital Registry]
        H --> H4[Contact & Feedback Support]
    end

    subgraph Data_Layer ["💾 Data & Storage Layer"]
        G1 & G2 & G3 & G4 & G5 & G6 & H1 & H2 & H3 & H4 --> DB[(MySQL Database)]
        DB <--> DB_PROC[Parameterized Queries & Stored Procedures]
    end
```

---

## 🧩 Application Modules

### 1. Public / Guest Portal
- **Home (`Home.aspx`)**: Landing page introducing MedicineAssist AI capabilities.
- **About (`About.aspx`)**: Overview of project mission and healthcare objectives.
- **Features (`Features.aspx`)**: Detailed breakdown of system functionality.
- **How It Works (`HowItWorks.aspx`)**: User walkthrough illustrating onboarding to daily health tracking.
- **Contact (`Contact.aspx`)**: Inquiry submission form with validation controls.

### 2. Authentication
- **Sign In (`SignIn.aspx`)**: Secure login page for patients and administrators.
- **Sign Up (`SignUp.aspx`)**: Patient registration with form input validation.
- **Forgot Password (`Forgot.aspx`)**: Password recovery workflow.

### 3. Patient Portal
- **Dashboard**: High-level summary of upcoming reminders, recent scans, and health metrics.
- **Chatbot**: Interactive assistant for quick symptom information and guidance.
- **Medicine Scan**: Upload medicine packaging/labels for AI identification.
- **Report Scan**: Parse PDF or image lab results to store health record parameters.
- **Health Analytics**: Visual representation of blood pressure, glucose, weight, and custom vitals.
- **Health Records**: Central repository for diagnostic documents and medical histories.
- **Medicine Reminder**: Set recurring medication schedules with automated alerts.
- **Near Clinic**: Map view/list of nearby clinics with contact details.
- **Patient Profile**: Update personal details, emergency contacts, and notification preferences.

### 4. Admin Dashboard
- **Admin Dashboard**: Executive statistics on total active patients, clinics, and total scans.
- **User Management**: View, activate, suspend, or manage patient accounts.
- **Clinical Management**: Manage registered clinics, hospital affiliations, and medical contacts.
- **Contact Management**: Review and resolve user inquiry messages.

---

## 🛠️ Tech Stack

* **Frontend & UI**: ASP.NET Web Forms controls (`.aspx`), HTML5, CSS3, JavaScript, Web Forms Master Pages (`Site.Master`, `Site1.Master`).
* **Backend Core**: C# (.NET Framework 4.7.2), Code-behind (`.aspx.cs`).
* **Database**: SQL Server / LocalDB (`System.Data.SqlClient`) with parameterized ADO.NET query execution.
* **Validation**: ASP.NET Web Forms validation suite (`RequiredFieldValidator`, `RegularExpressionValidator`, `CompareValidator`, `CustomValidator`, `ValidationSummary`).
* **IDE & Server**: Visual Studio 2022 / IIS Express.

---

## 📁 Project Structure

```
MedicineAssistAI/
├── 📁 All Pages/                 # High-resolution screenshots of all UI screens
├── 📁 Content/                   # Static assets (site.css, images, styles)
├── 📁 Guest/                     # Guest public web pages (Home.aspx, etc.)
│   ├── Home.aspx
│   ├── Home.aspx.cs
│   └── Home.aspx.designer.cs
├── 📁 Guide of project/          # Project technical documentation & task specs
│   ├── Developer1_Tasks.md
│   ├── Developer2_Tasks.md
│   └── OverView.md
├── 📁 Properties/                # Assembly details & project configurations
├── 📄 MedicineAssistAI.csproj    # Visual Studio Project configuration
├── 📄 MedicineAssistAI.slnx      # Solution index file
├── 📄 Site.Master                # Primary Master Page layout (Authenticated layout)
├── 📄 Site1.Master               # Secondary Master Page layout (Guest layout)
├── 📄 Web.config                 # Application settings, connection strings & HTTP handlers
└── 📄 README.md                  # Project documentation
```

---

## 🚀 Getting Started

### Prerequisites

Ensure you have the following installed on your machine:
1. **[Visual Studio 2019 / 2022](https://visualstudio.microsoft.com/)** with `.NET Desktop Development` and `ASP.NET and web development` workloads.
2. **[.NET Framework 4.7.2 SDK](https://dotnet.microsoft.com/en-us/download/dotnet-framework/net472)**.
3. **[SQL Server Express LocalDB](https://learn.microsoft.com/en-us/sql/database-engine/configure-windows/sql-server-express-localdb)** (included with Visual Studio) and **[Tesseract OCR](https://github.com/UB-Mannheim/tesseract/wiki)** for local scanning.

### Installation & Setup

1. **Clone the Repository**
   ```bash
   git clone https://github.com/Rachit-Dudhaiya/MedicineAssistAI.git
   cd MedicineAssistAI
   ```

2. **Database Setup**
   * `Data/DBHelper.cs` automatically initializes tables and seed data on first run, or you can run `Database_Setup.sql` / `App_Data/schema_sqlserver.sql` in SQL Server Management Studio / LocalDB.

3. **Configure Database Connection**
   * Open `Web.config` in Visual Studio and verify the `SqlConnection` string:
     ```xml
     <connectionStrings>
       <add name="SqlConnection"
            connectionString="Server=(localdb)\mssqllocaldb;Database=MedicineAssist;Trusted_Connection=True;Connect Timeout=30;"
            providerName="System.Data.SqlClient" />
     </connectionStrings>
     ```

4. **Restore NuGet Packages & Build**
   * Open `MedicineAssistAI.slnx` or `MedicineAssistAI.csproj` in Visual Studio.
   * Right-click the Solution in Solution Explorer and select **Restore NuGet Packages**.
   * Press `Ctrl + Shift + B` (or select **Build > Build Solution**).

5. **Run the Application**
   * Press `F5` or click **IIS Express** in Visual Studio to launch the application in your browser.

---

## 🔒 Security & Validation

* **Parameterized SQL Queries**: Prevents SQL Injection vulnerabilities across all form inputs and data adapters.
* **Server-Side Validation Guard**: Every form submission evaluates `Page.IsValid` in the code-behind before executing business logic or database operations.
* **Input Validation Controls**: Built-in ASP.NET controls enforce regex pattern matching, required fields, and type constraints on the client and server.
* **Master Page Architecture**: Uniform layout enforcement and clean separation between Public and Authenticated sessions.

---

<div align="center">

### 📜 License

Distributed under the **MIT License**. See `LICENSE` for more information.

<br />

**Made with ❤️ for Better Healthcare Management**

</div>