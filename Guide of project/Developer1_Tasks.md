# MedicineAssist AI — Developer 1 Task Sheet
### Role: Guest / Public + Authentication + Patient Module

**Platform:** ASP.NET Framework Web Forms | **IDE:** Visual Studio | **DB:** MySQL Server
**Validation:** ASP.NET Web Forms validation controls only (no jQuery validation)
**Layout:** Shared `Site.Master` Master Page

---

## Overall Responsibility

Developer 1 is responsible for **all public-facing (Guest) pages**, **authentication screens**, and the **complete Patient module**.  
Both members integrate through Git branches and test against the same Web Forms project structure.

---

## FIRST HALF — Guest / Public + Authentication

> Screens 1–8 | Source Images: `Home.png`,`Contact.png`,`About.png`, `How It Works.png`, `Features.png`,  `Sign In.png`, `Forgot.png`, `Sign Up.png`

---

### 1. Project & Shared Setup (Do First)

- [ ] Create the ASP.NET Web Forms project: `MedicineAssistAI/`
- [ ] Create `Site.Master` + `Site.Master.cs` for shared navigation, header, footer, and common CSS
- [ ] Set up folder structure:
  ```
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
- [ ] Configure MySQL connection string in `Web.config`
- [ ] Create a reusable DB helper class in `Data/` for parameterized MySQL queries
- [ ] Create `App-Data/Database.df` database file
- [ ] Set up `File Uploading/` folder for medicine scan and report scan file storage

---

### 2. Home Page

| Item | Detail |
|------|--------|
| **File** | `Guest/Home.aspx` + `Guest/Home.aspx.cs` |
| **Source** | `Home.png` |
| **Module** | Guest / Public |
| **Purpose** | Main public landing page |

**Tasks:**
- [ ] Create `Guest/Home.aspx` using `Site.Master`
- [ ] Implement landing UI matching Figma design (`Home.png`)
- [ ] Add navigation links to `Guest/SignIn.aspx`, `Guest/SignUp.aspx`, `Guest/About.aspx`, `Guest/Features.aspx`, `Guest/HowItWorks.aspx`, `Guest/Contact.aspx`

---

### 3. About Page

| Item | Detail |
|------|--------|
| **File** | `Guest/About.aspx` + `Guest/About.aspx.cs` |
| **Source** | `About.png` |
| **Module** | Guest / Public |
| **Purpose** | Product information page |

**Tasks:**
- [ ] Create `Guest/About.aspx` using `Site.Master`
- [ ] Implement static content UI matching `About.png`

---

### 4. Features Page

| Item | Detail |
|------|--------|
| **File** | `Guest/Features.aspx` + `Guest/Features.aspx.cs` |
| **Source** | `Features.png` |
| **Module** | Guest / Public |
| **Purpose** | Feature discovery page |

**Tasks:**
- [ ] Create `Guest/Features.aspx` using `Site.Master`
- [ ] Implement static content UI matching `Features.png`

---

### 5. How It Works Page

| Item | Detail |
|------|--------|
| **File** | `Guest/HowItWorks.aspx` + `Guest/HowItWorks.aspx.cs` |
| **Source** | `How It Works.png` |
| **Module** | Guest / Public |
| **Purpose** | Product workflow explanation |

**Tasks:**
- [ ] Create `Guest/HowItWorks.aspx` using `Site.Master`
- [ ] Implement static content UI matching `How It Works.png`

---

### 6. Contact Page

| Item | Detail |
|------|--------|
| **File** | `Guest/Contact.aspx` + `Guest/Contact.aspx.cs` |
| **Source** | `Contact.png` |
| **Module** | Guest / Public |
| **Purpose** | Public contact / inquiry form |

**Tasks:**
- [ ] Create `Guest/Contact.aspx` using `Site.Master`
- [ ] Add contact form with ASP.NET validation controls:
  - `RequiredFieldValidator` for Name, Email, Message
  - `RegularExpressionValidator` for Email format
  - `ValidationSummary` to display all errors
- [ ] Check `Page.IsValid` before saving to MySQL
- [ ] Use parameterized MySQL command to insert inquiry record

---

### 7. Sign In Page

| Item | Detail |
|------|--------|
| **File** | `Guest/SignIn.aspx` + `Guest/SignIn.aspx.cs` |
| **Source** | `Sign In.png` |
| **Module** | Authentication |
| **Purpose** | Login for existing users |

**Tasks:**
- [ ] Create `Guest/SignIn.aspx` using `Site.Master`
- [ ] Add login form with:
  - `RequiredFieldValidator` for Email and Password
  - `RegularExpressionValidator` for Email format
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before querying DB
- [ ] Use parameterized MySQL query to verify credentials
- [ ] On success: set `Session["UserID"]`, `Session["Role"]`, redirect to `Patient/Dashboard.aspx`
- [ ] On failure: display error message
- [ ] Add links to `Guest/SignUp.aspx` and `Guest/ForgotPassword.aspx`

---

### 8. Sign Up Page

| Item | Detail |
|------|--------|
| **File** | `Guest/SignUp.aspx` + `Guest/SignUp.aspx.cs` |
| **Source** | `Sign Up.png` |
| **Module** | Authentication |
| **Purpose** | New user account registration |

**Tasks:**
- [ ] Create `Guest/SignUp.aspx` using `Site.Master`
- [ ] Add registration form with:
  - `RequiredFieldValidator` for all required fields
  - `RegularExpressionValidator` for Email and Password strength
  - `CompareValidator` for Confirm Password == Password
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before processing
- [ ] Use parameterized MySQL INSERT to create user record
- [ ] Redirect to `Guest/SignIn.aspx` on success

---

### 9. Forgot Password Page

| Item | Detail |
|------|--------|
| **File** | `Guest/ForgotPassword.aspx` + `Guest/ForgotPassword.aspx.cs` |
| **Source** | `Forgot.png` |
| **Module** | Authentication |
| **Purpose** | Password recovery flow |

**Tasks:**
- [ ] Create `Guest/ForgotPassword.aspx` using `Site.Master`
- [ ] Add email input with:
  - `RequiredFieldValidator`
  - `RegularExpressionValidator` for Email format
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before DB lookup
- [ ] Use parameterized MySQL query to check if email exists
- [ ] Show appropriate success/error feedback

---

## SECOND HALF — Patient Module

> Screens 9–17 | Source Images: `Dashborad.png`, `medicine scan.png`, `Report Scan.png`, `Health record.png`, `health analytic.png`, `chat bot.png`, `Profile.png`, `Near Clinic.png`, `medicine reminder.png`

---

### 10. Patient Dashboard

| Item | Detail |
|------|--------|
| **File** | `Patient/Dashboard.aspx` + `Patient/Dashboard.aspx.cs` |
| **Source** | `Dashborad.png` |
| **Module** | Patient |
| **Purpose** | Main authenticated entry point for patient features |

**Tasks:**
- [ ] Create `Patient/Dashboard.aspx` using `Site.Master`
- [ ] Implement session/auth guard — redirect to `Guest/SignIn.aspx` if not logged in
- [ ] Display patient overview data via parameterized MySQL SELECT
- [ ] Add navigation links to all Patient module pages

---

### 11. Medicine Scan

| Item | Detail |
|------|--------|
| **File** | `Patient/MedicineScan.aspx` + `Patient/MedicineScan.aspx.cs` |
| **Source** | `medicine scan.png` |
| **Module** | Patient |
| **Purpose** | Medicine-scanning workflow |

**Tasks:**
- [ ] Create `Patient/MedicineScan.aspx` using `Site.Master`
- [ ] Implement session/auth guard — redirect to `Guest/SignIn.aspx` if not logged in
- [ ] Implement file upload / scan UI matching `medicine scan.png`
- [ ] Use ASP.NET `FileUpload` control + `CustomValidator`
- [ ] Save uploaded files to the `File Uploading/` folder
- [ ] Check `Page.IsValid` before processing
- [ ] Store scan metadata via parameterized MySQL command

---

### 12. Report Scan

| Item | Detail |
|------|--------|
| **File** | `Patient/ReportScan.aspx` + `Patient/ReportScan.aspx.cs` |
| **Source** | `Report Scan.png` |
| **Module** | Patient |
| **Purpose** | Medical-report scanning workflow |

**Tasks:**
- [ ] Create `Patient/ReportScan.aspx` using `Site.Master`
- [ ] Implement session/auth guard — redirect to `Guest/SignIn.aspx` if not logged in
- [ ] Implement report scan UI matching `Report Scan.png`
- [ ] Use ASP.NET `FileUpload` control + validation
- [ ] Save uploaded files to the `File Uploading/` folder
- [ ] Check `Page.IsValid` before processing
- [ ] Store scan metadata via parameterized MySQL command

---

### 13. Health Record

| Item | Detail |
|------|--------|
| **File** | `Patient/HealthRecord.aspx` + `Patient/HealthRecord.aspx.cs` |
| **Source** | `Health record.png` |
| **Module** | Patient |
| **Purpose** | View and manage patient health records |

**Tasks:**
- [ ] Create `Patient/HealthRecord.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Fetch and display records via parameterized MySQL SELECT
- [ ] Add/edit records with ASP.NET validation controls
- [ ] Check `Page.IsValid` before any write operation

---

### 14. Health Analytics

| Item | Detail |
|------|--------|
| **File** | `Patient/HealthAnalytics.aspx` + `Patient/HealthAnalytics.aspx.cs` |
| **Source** | `health analytic.png` |
| **Module** | Patient |
| **Purpose** | Analytical/dashboard view of patient health data |

**Tasks:**
- [ ] Create `Patient/HealthAnalytics.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Retrieve analytics data via parameterized MySQL queries
- [ ] Display charts/stats matching `health analytic.png`

---

### 15. Chat Bot

| Item | Detail |
|------|--------|
| **File** | `Patient/ChatBot.aspx` + `Patient/ChatBot.aspx.cs` |
| **Source** | `chat bot.png` |
| **Module** | Patient |
| **Purpose** | Patient-facing AI chatbot experience |

**Tasks:**
- [ ] Create `Patient/ChatBot.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Build chat UI matching `chat bot.png`
- [ ] Handle message input with `RequiredFieldValidator`
- [ ] Check `Page.IsValid` before processing message
- [ ] Implement chatbot response logic in code-behind or `Services/` layer

---

### 16. Profile

| Item | Detail |
|------|--------|
| **File** | `Patient/Profile.aspx` + `Patient/Profile.aspx.cs` |
| **Source** | `Profile.png` |
| **Module** | Patient |
| **Purpose** | View and manage patient profile |

**Tasks:**
- [ ] Create `Patient/Profile.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Load profile data via parameterized MySQL SELECT using `Session["UserID"]`
- [ ] Allow profile update with ASP.NET validation controls
- [ ] Check `Page.IsValid` before parameterized MySQL UPDATE

---

### 17. Near Clinic

| Item | Detail |
|------|--------|
| **File** | `Patient/NearClinic.aspx` + `Patient/NearClinic.aspx.cs` |
| **Source** | `Near Clinic.png` |
| **Module** | Patient |
| **Purpose** | Nearby clinic discovery |

**Tasks:**
- [ ] Create `Patient/NearClinic.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Display clinic list/map UI matching `Near Clinic.png`
- [ ] Retrieve clinic data via parameterized MySQL queries

---

### 18. Medicine Reminder

| Item | Detail |
|------|--------|
| **File** | `Patient/MedicineReminder.aspx` + `Patient/MedicineReminder.aspx.cs` |
| **Source** | `medicine reminder.png` |
| **Module** | Patient |
| **Purpose** | Medicine reminder / medication scheduling |

**Tasks:**
- [ ] Create `Patient/MedicineReminder.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Display and manage reminders matching `medicine reminder.png`
- [ ] Add/edit reminders with:
  - `RequiredFieldValidator` for medicine name and time
  - `RangeValidator` for valid time/date ranges
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before parameterized MySQL INSERT/UPDATE
- [ ] List existing reminders via parameterized MySQL SELECT

---

## General Rules (All Pages)

| Rule | Requirement |
|------|------------|
| Master Page | All `.aspx` pages must use `Site.Master` |
| Validation | ASP.NET Web Forms controls only — NO jQuery validation |
| DB access | All MySQL operations must use parameterized queries |
| Form processing | Always check `Page.IsValid` before any DB or business operation |
| Auth guard | All Patient pages must check Session and redirect to `Guest/SignIn.aspx` if not logged in |
| Code organization | Business logic in `Services/`, DB code in `Data/`, utilities in `Helpers/` |
| Collaboration | Use Git branches; coordinate with Developer 2 on shared `Site.Master` and DB schema |

---

## Pages Owned by Developer 1

| Page | ASPX File | Module | Half |
|------|-----------|--------|------|
| Home | `Guest/Home.aspx` | Guest | First |
| About | `Guest/About.aspx` | Guest | First |
| Features | `Guest/Features.aspx` | Guest | First |
| How It Works | `Guest/HowItWorks.aspx` | Guest | First |
| Contact | `Guest/Contact.aspx` | Guest | First |
| Sign In | `Guest/SignIn.aspx` | Auth | First |
| Sign Up | `Guest/SignUp.aspx` | Auth | First |
| Forgot Password | `Guest/ForgotPassword.aspx` | Auth | First |
| Patient Dashboard | `Patient/Dashboard.aspx` | Patient | Second |
| Medicine Scan | `Patient/MedicineScan.aspx` | Patient | Second |
| Report Scan | `Patient/ReportScan.aspx` | Patient | Second |
| Health Record | `Patient/HealthRecord.aspx` | Patient | Second |
| Health Analytics | `Patient/HealthAnalytics.aspx` | Patient | Second |
| Chat Bot | `Patient/ChatBot.aspx` | Patient | Second |
| Profile | `Patient/Profile.aspx` | Patient | Second |
| Near Clinic | `Patient/NearClinic.aspx` | Patient | Second |
| Medicine Reminder | `Patient/MedicineReminder.aspx` | Patient | Second |
