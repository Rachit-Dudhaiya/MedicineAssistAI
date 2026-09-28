# MedicineAssist AI --- Screen Documentation

## 1. Document Purpose

This document is based on the screen images supplied in
`MedicineAssist AI (1).zip`. It documents the supplied screens, their
intended module, basic purpose, and implementation guidance for the
MedicineAssist AI project.

The descriptions intentionally stay at a basic level. Where the supplied
filename does not establish an exact behavior, the document does not
invent one.

## 2. Implementation Constraints

-   **Platform:** ASP.NET Framework Web Forms
-   **IDE:** Visual Studio
-   **UI:** ASPX + HTML/CSS/JavaScript, following the supplied screen
    designs
-   **Shared layout:** ASP.NET Web Forms Master Page
-   **Database:** MySQL Server
-   **Database access:** parameterized MySQL queries
-   **Validation:** ASP.NET Web Forms validation controls such as
    `RequiredFieldValidator`, `RegularExpressionValidator`,
    `CompareValidator`, `RangeValidator`, `CustomValidator`, and
    `ValidationSummary`
-   **Server-side validation:** use `Page.IsValid` before processing
    form data
-   **Not allowed for this project:** MVC structure, ASP.NET Core, Razor
    Pages, and jQuery validation
-   **Code organization:** ordinary folders such as `Models`,
    `Services`, `Data`, and `Helpers` may be used for organization, but
    the application remains Web Forms and is not converted into MVC.

## 3. Main Modules

  -----------------------------------------------------------------------
  Module                              Supplied screens
  ----------------------------------- -----------------------------------
  Guest / Public                      Home, About, Features, How It
                                      Works, Contact

  Authentication                      Sign In, Sign Up, Forgot

  Patient                             Dashboard, Medicine Scan, Report
                                      Scan, Health Record, Health
                                      Analytics, Chat Bot, Profile, Near
                                      Clinic, Medicine Reminder

  Admin                               Admin Dashboard, User Management,
                                      Clinical, Contact Management,
                                      additional Admin Dashboard screen

  Reference / Additional              Guest User, Patient User, Admin
                                      User, Frame 28
  -----------------------------------------------------------------------

## 4. Screen-by-Screen Documentation

### 1. Contact

**Source image:** `Contact.png`

**Module:** Guest / Public

**Basic description:** Public Contact page for users who want to
communicate with the project/team.

**Primary purpose:** Contact / inquiry

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 2. How It Works

**Source image:** `How It Works.png`

**Module:** Guest / Public

**Basic description:** Public How It Works page explaining the
application's overall user flow.

**Primary purpose:** Product workflow explanation

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 3. Features

**Source image:** `Features.png`

**Module:** Guest / Public

**Basic description:** Public Features page presenting the capabilities
of MedicineAssist AI.

**Primary purpose:** Feature discovery

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 4. Home

**Source image:** `Home.png`

**Module:** Guest / Public

**Basic description:** Main public landing page for MedicineAssist AI.
It introduces the application and provides the primary entry points into
the public website and authentication flow.

**Primary purpose:** Home / landing experience

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 5. About

**Source image:** `About.png`

**Module:** Guest / Public

**Basic description:** Public About page describing the MedicineAssist
AI product and its purpose.

**Primary purpose:** Product information

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 6. Sign In

**Source image:** `Sign In.png`

**Module:** Authentication

**Basic description:** Sign-in screen for existing users to enter the
application.

**Primary purpose:** Authentication

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 7. Forgot

**Source image:** `Forgot.png`

**Module:** Authentication

**Basic description:** Forgot-password screen for starting the password
recovery flow.

**Primary purpose:** Password recovery

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 8. Sign Up

**Source image:** `Sign Up.png`

**Module:** Authentication

**Basic description:** Sign-up screen for creating a new user account.

**Primary purpose:** Account registration

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 9. Dashborad

**Source image:** `Dashborad.png`

**Module:** Patient

**Basic description:** Patient dashboard screen. It acts as the main
authenticated starting point for patient features.

**Primary purpose:** Patient overview

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 10. medicine scan

**Source image:** `medicine  scan.png`

**Module:** Patient

**Basic description:** Medicine Scan screen for the medicine-scanning
workflow shown in the supplied design.

**Primary purpose:** Medicine scanning

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 11. Report Scan

**Source image:** `Report Scan.png`

**Module:** Patient

**Basic description:** Report Scan screen for the medical-report
scanning workflow shown in the supplied design.

**Primary purpose:** Report scanning

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 12. Health record

**Source image:** `Health record.png`

**Module:** Patient

**Basic description:** Health Record screen for viewing or working with
the patient's health-record information.

**Primary purpose:** Health records

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 13. health analytic

**Source image:** `health analytic.png`

**Module:** Patient

**Basic description:** Health Analytics screen for presenting patient
health information in an analytical/dashboard form.

**Primary purpose:** Health analytics

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 14. chat bot

**Source image:** `chat bot.png`

**Module:** Patient

**Basic description:** Chat Bot screen for the application's
patient-facing chatbot experience.

**Primary purpose:** AI/chat experience

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 15. Profile

**Source image:** `Profile.png`

**Module:** Patient

**Basic description:** Patient Profile screen for viewing and managing
profile-related information.

**Primary purpose:** Profile management

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 16. Admin-Dashborad

**Source image:** `Admin-Dashborad.png`

**Module:** Admin

**Basic description:** Admin dashboard screen providing the main
authenticated entry point for administration.

**Primary purpose:** Administration overview

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 17. Guest User

**Source image:** `Guest User.png`

**Module:** Reference / Role label

**Basic description:** Reference image/label supplied with the Guest
User section.

**Primary purpose:** Role reference

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 18. Patient User

**Source image:** `Patient User.png`

**Module:** Reference / Role label

**Basic description:** Reference image/label supplied with the Patient
User section.

**Primary purpose:** Role reference

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 19. Admin User

**Source image:** `Admin User.png`

**Module:** Reference / Role label

**Basic description:** Reference image/label supplied with the Admin
User section.

**Primary purpose:** Role reference

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 20. Dashborad-1

**Source image:** `Dashborad-1.png`

**Module:** Admin

**Basic description:** Additional admin dashboard screen supplied
separately from the main Admin-Dashborad image.

**Primary purpose:** Administration overview / alternate screen

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 21. User Manage

**Source image:** `User Manage.png`

**Module:** Admin

**Basic description:** Admin User Management screen for administration
of application users.

**Primary purpose:** User management

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 22. Clinical

**Source image:** `Clinical.png`

**Module:** Admin

**Basic description:** Admin Clinical screen for the clinical
administration area shown in the supplied design.

**Primary purpose:** Clinical administration

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 23. Contact manage

**Source image:** `Contact manage.png`

**Module:** Admin

**Basic description:** Admin Contact Management screen for managing
contact/inquiry information.

**Primary purpose:** Contact management

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 24. Near Clinic

**Source image:** `Near Clinic.png`

**Module:** Patient

**Basic description:** Near Clinic screen for the clinic-location
feature shown in the supplied design.

**Primary purpose:** Nearby clinic discovery

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 25. medicine reminder

**Source image:** `medicine reminder.png`

**Module:** Patient

**Basic description:** Medicine Reminder screen for the
medicine-reminder feature shown in the supplied design.

**Primary purpose:** Medication reminders

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

### 26. Frame 28

**Source image:** `Frame 28.png`

**Module:** Reference / Additional screen

**Basic description:** Additional supplied design frame. Its exact
functional purpose is not established from the filename alone, so
implementation should follow the actual UI content in the source image.

**Primary purpose:** Additional design frame

**Web Forms implementation:** - Create the corresponding `.aspx` page
and use the shared Master Page where the design belongs to the
authenticated/public application layout. - Put page-specific server-side
processing in the `.aspx.cs` code-behind. - Use ASP.NET Web Forms
controls where server-side interaction or validation is required. - Use
parameterized MySQL commands for database operations. - For forms,
validate with ASP.NET validation controls and check `Page.IsValid`
before saving or processing data.

## 5. Suggested Web Forms Page Mapping

  Screen              Suggested Web Forms page
  ------------------- ---------------------------------
  Contact             `Guest/Contact.aspx`
  How It Works        `Guest/HowItWorks.aspx`
  Features            `Guest/Features.aspx`
  Home                `Guest/Home.aspx`
  About               `Guest/About.aspx`
  Sign In             `Guest/SignIn.aspx`
  Forgot              `Guest/ForgotPassword.aspx`
  Sign Up             `Guest/SignUp.aspx`
  Dashborad           `Patient/Dashboard.aspx`
  medicine scan       `Patient/MedicineScan.aspx`
  Report Scan         `Patient/ReportScan.aspx`
  Health record       `Patient/HealthRecord.aspx`
  health analytic     `Patient/HealthAnalytics.aspx`
  chat bot            `Patient/ChatBot.aspx`
  Profile             `Patient/Profile.aspx`
  Admin-Dashborad     `Admin/Dashboard.aspx`
  Dashborad-1         `Admin/DashboardAlt.aspx`
  User Manage         `Admin/UserManagement.aspx`
  Clinical            `Admin/Clinical.aspx`
  Contact manage      `Admin/ContactManagement.aspx`
  Near Clinic         `Patient/NearClinic.aspx`
  medicine reminder   `Patient/MedicineReminder.aspx`

These page names are implementation suggestions, not names explicitly
contained in the supplied screen images.

## 6. Master Page Relationship

The project should use an ASP.NET Web Forms Master Page for shared
navigation, header/footer, common styling, and authenticated application
layout where appropriate.

Suggested structure:

``` text
MedicineAssistAI/
├── Site.Master
├── Site.Master.cs
├── Guest/
│   ├── Home.aspx
│   ├── About.aspx
│   ├── Features.aspx
│   ├── HowItWorks.aspx
│   ├── Contact.aspx
│   ├── SignIn.aspx
│   ├── SignUp.aspx
│   └── ForgotPassword.aspx
├── Patient/
│   ├── Dashboard.aspx
│   ├── MedicineScan.aspx
│   ├── ReportScan.aspx
│   ├── HealthRecord.aspx
│   ├── HealthAnalytics.aspx
│   ├── ChatBot.aspx
│   ├── Profile.aspx
│   ├── NearClinic.aspx
│   └── MedicineReminder.aspx
├── Admin/
│   ├── Dashboard.aspx
│   ├── UserManagement.aspx
│   ├── Clinical.aspx
│   └── ContactManagement.aspx
├── App-Data/
│   └── Database.df
└── File Uploading/
```

## 7. Validation Rule

Do not implement form validation using jQuery validation. Use the
standard ASP.NET Web Forms validation controls supplied by the
framework.

Example mapping:

  Requirement                         ASP.NET Web Forms control
  ----------------------------------- ------------------------------
  Required input                      `RequiredFieldValidator`
  Email/password pattern              `RegularExpressionValidator`
  Matching fields                     `CompareValidator`
  Numeric/range restriction           `RangeValidator`
  Custom server-side rule             `CustomValidator`
  Show validation messages together   `ValidationSummary`

Every form-processing event should check `Page.IsValid` before
continuing with database or business operations.

## 8. Database / Integration Rule

The screen designs describe the UI. Database tables, exact columns, API
contracts, and business rules should be implemented separately from the
visual layer.

For MySQL operations: - Use parameterized queries. - Do not concatenate
user input directly into SQL. - Keep reusable database operations in a
data/service layer. - Keep page event handlers focused on Web Forms
interaction and calling the appropriate service/data operation.

## 9. Two-Member Implementation Split

### Member 1 --- Guest, Authentication and Patient

-   Home
-   About
-   Features
-   How It Works
-   Contact
-   Sign In
-   Sign Up
-   Forgot Password
-   Patient Dashboard
-   Medicine Scan
-   Report Scan
-   Health Record
-   Health Analytics
-   Chat Bot
-   Profile
-   Near Clinic
-   Medicine Reminder

### Member 2 --- Admin and Shared Integration

-   Admin Dashboard
-   User Management
-   Clinical
-   Contact Management
-   Additional admin dashboard screen
-   Shared MySQL integration
-   Shared authentication/authorization support
-   Shared Master Page and common components

Both members should integrate through Git branches/commits and test
their pages against the same Web Forms project structure.

## 10. Important Source Boundary

The ZIP provides screen images. It does not, by itself, establish the
complete database schema, exact validation rules, authentication
implementation, API behavior, or detailed business logic. Those items
should be defined in the project's PRD/TRD and then implemented without
changing the supplied UI requirements.
