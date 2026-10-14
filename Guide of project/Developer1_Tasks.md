# MedicineAssist AI — Developer 1 Task Sheet
### Role: Guest / Public + Authentication + Patient Module (Core)

**Platform:** ASP.NET Framework Web Forms | **IDE:** Visual Studio | **DB:** MySQL Server
**Validation:** ASP.NET Web Forms validation controls only (no jQuery validation)
**Layout:** Shared `Site.Master` Master Page

---

## Overall Responsibility

Developer 1 is responsible for **all public-facing (Guest) pages**, **authentication screens**, and **4 core Patient pages** (Dashboard, Health Record, Profile, Health Analytics).
The remaining 5 Patient pages (MedicineScan, ReportScan, ChatBot, NearClinic, MedicineReminder) are owned by Developer 2.
Both members integrate through Git branches and test against the same Web Forms project structure.

---

## FIRST HALF — Guest / Public + Authentication

> Screens 1-8 | Source Images: `All Pages/Guest/Home.png`, `All Pages/Guest/Contact.png`, `All Pages/Guest/About.png`, `All Pages/Guest/How It Works.png`, `All Pages/Guest/Features.png`, `All Pages/Guest/Sign In.png`, `All Pages/Guest/Forgot.png`, `All Pages/Guest/Sign Up.png`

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
  │   ├── Dashboard.aspx          ← Dev 1
  │   ├── HealthRecord.aspx       ← Dev 1
  │   ├── Profile.aspx            ← Dev 1
  │   ├── HealthAnalytics.aspx    ← Dev 1
  │   ├── MedicineScan.aspx       ← Dev 2
  │   ├── ReportScan.aspx         ← Dev 2
  │   ├── ChatBot.aspx            ← Dev 2
  │   ├── NearClinic.aspx         ← Dev 2
  │   └── MedicineReminder.aspx   ← Dev 2
  ├── Admin/
  │   ├── Dashboard.aspx
  │   ├── Profile.aspx
  │   ├── UserManagement.aspx
  │   ├── Clinical.aspx
  │   └── ContactManagement.aspx
  ├── All Pages/
  │   ├── Admin/
  │   ├── Guest/
  │   └── Patient/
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
| **Source** | `All Pages/Guest/Home.png` |
| **Module** | Guest / Public |
| **Purpose** | Main public landing page |

**Tasks:**
- [ ] Create `Guest/Home.aspx` using `Site.Master`
- [ ] Implement landing UI matching `All Pages/Guest/Home.png`
- [ ] Add navigation links to `Guest/SignIn.aspx`, `Guest/SignUp.aspx`, `Guest/About.aspx`, `Guest/Features.aspx`, `Guest/HowItWorks.aspx`, `Guest/Contact.aspx`

---

### 3. About Page

| Item | Detail |
|------|--------|
| **File** | `Guest/About.aspx` + `Guest/About.aspx.cs` |
| **Source** | `All Pages/Guest/About.png` |
| **Module** | Guest / Public |
| **Purpose** | Product information page |

**Tasks:**
- [ ] Create `Guest/About.aspx` using `Site.Master`
- [ ] Implement static content UI matching `All Pages/Guest/About.png`

---

### 4. Features Page

| Item | Detail |
|------|--------|
| **File** | `Guest/Features.aspx` + `Guest/Features.aspx.cs` |
| **Source** | `All Pages/Guest/Features.png` |
| **Module** | Guest / Public |
| **Purpose** | Feature discovery page |

**Tasks:**
- [ ] Create `Guest/Features.aspx` using `Site.Master`
- [ ] Implement static content UI matching `All Pages/Guest/Features.png`

---

### 5. How It Works Page

| Item | Detail |
|------|--------|
| **File** | `Guest/HowItWorks.aspx` + `Guest/HowItWorks.aspx.cs` |
| **Source** | `All Pages/Guest/How It Works.png` |
| **Module** | Guest / Public |
| **Purpose** | Product workflow explanation |

**Tasks:**
- [ ] Create `Guest/HowItWorks.aspx` using `Site.Master`
- [ ] Implement static content UI matching `All Pages/Guest/How It Works.png`

---

### 6. Contact Page

| Item | Detail |
|------|--------|
| **File** | `Guest/Contact.aspx` + `Guest/Contact.aspx.cs` |
| **Source** | `All Pages/Guest/Contact.png` |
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
| **Source** | `All Pages/Guest/Sign In.png` |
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
| **Source** | `All Pages/Guest/Sign Up.png` |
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
| **Source** | `All Pages/Guest/Forgot.png` |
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

## SECOND HALF — Patient Module (Core Pages)

> Screens 10-13 | Source Images: `All Pages/Patient/Patient-Dashborad.png`, `All Pages/Patient/Health record.png`, `All Pages/Patient/Profile.png`, `All Pages/Patient/health analytic.png`
> Note: MedicineScan, ReportScan, ChatBot, NearClinic, MedicineReminder are owned by Developer 2

---

### 10. Patient Dashboard

| Item | Detail |
|------|--------|
| **File** | `Patient/Dashboard.aspx` + `Patient/Dashboard.aspx.cs` |
| **Source** | `All Pages/Patient/Patient-Dashborad.png` |
| **Module** | Patient |
| **Purpose** | Main authenticated entry point for patient features |

**Tasks:**
- [ ] Create `Patient/Dashboard.aspx` using `Site.Master`
- [ ] Implement session/auth guard — redirect to `Guest/SignIn.aspx` if not logged in
- [ ] Display patient overview data via parameterized MySQL SELECT
- [ ] Add navigation links to all Patient module pages

---

### 11. Health Record

| Item | Detail |
|------|--------|
| **File** | `Patient/HealthRecord.aspx` + `Patient/HealthRecord.aspx.cs` |
| **Source** | `All Pages/Patient/Health record.png` |
| **Module** | Patient |
| **Purpose** | View and manage patient health records |

**Tasks:**
- [ ] Create `Patient/HealthRecord.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Fetch and display records via parameterized MySQL SELECT
- [ ] Add/edit records with ASP.NET validation controls
- [ ] Check `Page.IsValid` before any write operation

---

### 12. Profile

| Item | Detail |
|------|--------|
| **File** | `Patient/Profile.aspx` + `Patient/Profile.aspx.cs` |
| **Source** | `All Pages/Patient/Profile.png` |
| **Module** | Patient |
| **Purpose** | View and manage patient profile |

**Tasks:**
- [ ] Create `Patient/Profile.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Load profile data via parameterized MySQL SELECT using `Session["UserID"]`
- [ ] Allow profile update with ASP.NET validation controls
- [ ] Check `Page.IsValid` before parameterized MySQL UPDATE

---

### 13. Health Analytics

| Item | Detail |
|------|--------|
| **File** | `Patient/HealthAnalytics.aspx` + `Patient/HealthAnalytics.aspx.cs` |
| **Source** | `All Pages/Patient/health analytic.png` |
| **Module** | Patient |
| **Purpose** | Analytical/dashboard view of patient health data |

**Tasks:**
- [ ] Create `Patient/HealthAnalytics.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Retrieve analytics data via parameterized MySQL queries
- [ ] Display charts/stats matching `All Pages/Patient/health analytic.png`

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

| Page | ASPX File | Source Image | Module | Half |
|------|-----------|--------------|--------|------|
| Home | `Guest/Home.aspx` | `All Pages/Guest/Home.png` | Guest | First |
| About | `Guest/About.aspx` | `All Pages/Guest/About.png` | Guest | First |
| Features | `Guest/Features.aspx` | `All Pages/Guest/Features.png` | Guest | First |
| How It Works | `Guest/HowItWorks.aspx` | `All Pages/Guest/How It Works.png` | Guest | First |
| Contact | `Guest/Contact.aspx` | `All Pages/Guest/Contact.png` | Guest | First |
| Sign In | `Guest/SignIn.aspx` | `All Pages/Guest/Sign In.png` | Auth | First |
| Sign Up | `Guest/SignUp.aspx` | `All Pages/Guest/Sign Up.png` | Auth | First |
| Forgot Password | `Guest/ForgotPassword.aspx` | `All Pages/Guest/Forgot.png` | Auth | First |
| Patient Dashboard | `Patient/Dashboard.aspx` | `All Pages/Patient/Patient-Dashborad.png` | Patient | Second |
| Health Record | `Patient/HealthRecord.aspx` | `All Pages/Patient/Health record.png` | Patient | Second |
| Profile | `Patient/Profile.aspx` | `All Pages/Patient/Profile.png` | Patient | Second |
| Health Analytics | `Patient/HealthAnalytics.aspx` | `All Pages/Patient/health analytic.png` | Patient | Second |
