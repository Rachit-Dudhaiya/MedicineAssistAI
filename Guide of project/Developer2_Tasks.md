# MedicineAssist AI — Developer 2 Task Sheet
### Role: Admin Module + Patient (Feature Pages) + Shared Infrastructure + Integration

**Platform:** ASP.NET Framework Web Forms | **IDE:** Visual Studio | **DB:** MySQL
**Validation:** ASP.NET Web Forms validation controls only (no jQuery validation)
**Layout:** Shared `Site.Master` Master Page

---

## Overall Responsibility

Developer 2 is responsible for the **entire Admin module**, **5 Patient feature pages** (MedicineScan, ReportScan, ChatBot, NearClinic, MedicineReminder), the **shared Master Page and common infrastructure**, **MySQL database integration layer**, and **authentication/authorization support**.
Both members integrate through Git branches and test against the same Web Forms project structure.

---

## FIRST HALF — Shared Infrastructure + Admin Pages

> Screens: Admin Dashboard, Admin Profile, User Management | Source Images: `All Pages/Admin/Admin-Dashborad.png`, `All Pages/Admin/Admin-Profile.png`, `All Pages/Admin/User Manage.png`

---

### 1. Shared Infrastructure (Do First — Critical)

> These items are shared across the entire project. Coordinate with Developer 1.

- [ ] Create and finalize `Site.Master` + `Site.Master.cs`:
  - Shared navigation bar (public nav for Guest pages, sidebar/topbar for authenticated pages)
  - Header and footer sections
  - Common CSS links and script references
  - `ContentPlaceHolder` controls for page-specific content
- [ ] Define project folder structure — enforce this layout across the team:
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
  │   │   ├── Admin-Dashborad.png
  │   │   ├── Admin-Profile.png
  │   │   ├── Clinical.png
  │   │   ├── Contact manage.png
  │   │   └── User Manage.png
  │   ├── Guest/
  │   │   ├── Home.png
  │   │   ├── About.png
  │   │   ├── Features.png
  │   │   ├── How It Works.png
  │   │   ├── Contact.png
  │   │   ├── Sign In.png
  │   │   ├── Sign Up.png
  │   │   └── Forgot.png
  │   └── Patient/
  │       ├── Patient-Dashborad.png
  │       ├── medicine  scan.png
  │       ├── Report Scan.png
  │       ├── Health record.png
  │       ├── health analytic.png
  │       ├── chat bot.png
  │       ├── Profile.png
  │       ├── Near Clinic.png
  │       ├── medicine reminder.png
  │       └── Create Medicine Reminder.png
  ├── App-Data/
  │   └── Database.df
  └── File Uploading/
  ```
- [ ] Create `App-Data/Database.df` — project database file
- [ ] Create `File Uploading/` folder — used by MedicineScan and ReportScan pages
- [ ] Define MySQL database schema — coordinate with Developer 1 for shared tables:
  - `Users` table (UserID, Name, Email, PasswordHash, Role, CreatedAt)
  - `ContactInquiries` table
  - `HealthRecords` table
  - `MedicineScans` table
  - `ReportScans` table
  - `MedicineReminders` table
  - `Clinics` table
  - `AdminAuditLog` table (optional)
- [ ] Create `Data/DBHelper.cs` — reusable class for opening/closing MySQL connections with parameterized commands
- [ ] Create `Services/AuthService.cs` — session check helper (e.g., `IsAuthenticated()`, `IsAdmin()`, `GetCurrentUserID()`)
- [ ] Create `Web.config` MySQL connection string entry

---

### 2. Authentication / Authorization Support

> These support the login system built by Developer 1.

- [ ] Implement role-based redirect logic in `Site.Master` or a base page class:
  - If `Session["Role"] == "Admin"` — allow access to `Admin/` pages
  - If `Session["Role"] == "Patient"` — allow access to `Patient/` pages
  - Otherwise — redirect to `Guest/SignIn.aspx`
- [ ] Create a `BasePage.cs` in `Helpers/` that all authenticated pages can inherit to enforce session checks
- [ ] Create `AdminBasePage.cs` for admin-only access enforcement
- [ ] Test session flow end-to-end with Developer 1s Sign In page

---

### 3. Admin Dashboard

| Item | Detail |
|------|--------|
| **File** | `Admin/Dashboard.aspx` + `Admin/Dashboard.aspx.cs` |
| **Source** | `All Pages/Admin/Admin-Dashborad.png` |
| **Module** | Admin |
| **Purpose** | Main authenticated entry point for administration |

**Tasks:**
- [ ] Create `Admin/Dashboard.aspx` using `Site.Master`
- [ ] Implement admin auth guard using `AdminBasePage.cs` — redirect non-admins
- [ ] Display admin overview / summary statistics via parameterized MySQL SELECTs
  - e.g., total users, recent activity, pending inquiries
- [ ] Add navigation links to all Admin module pages

---

### 4. Admin Profile

| Item | Detail |
|------|--------|
| **File** | `Admin/Profile.aspx` + `Admin/Profile.aspx.cs` |
| **Source** | `All Pages/Admin/Admin-Profile.png` |
| **Module** | Admin |
| **Purpose** | Admin profile view and management screen |

**Tasks:**
- [ ] Create `Admin/Profile.aspx` using `Site.Master`
- [ ] Implement admin auth guard using `AdminBasePage.cs`
- [ ] Load admin profile data via parameterized MySQL SELECT using `Session["UserID"]`
- [ ] Implement profile UI matching `All Pages/Admin/Admin-Profile.png`
- [ ] Allow profile update with ASP.NET validation controls:
  - `RequiredFieldValidator` for all required fields
  - `RegularExpressionValidator` for Email format
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before parameterized MySQL UPDATE

---

### 5. User Management

| Item | Detail |
|------|--------|
| **File** | `Admin/UserManagement.aspx` + `Admin/UserManagement.aspx.cs` |
| **Source** | `All Pages/Admin/User Manage.png` |
| **Module** | Admin |
| **Purpose** | Administration of application users |

**Tasks:**
- [ ] Create `Admin/UserManagement.aspx` using `Site.Master`
- [ ] Implement admin auth guard
- [ ] Display a list/grid of all users via parameterized MySQL SELECT
  - Use `GridView` or `Repeater` control for tabular display
- [ ] Add search/filter by name or email with `RequiredFieldValidator` as needed
- [ ] Allow admin to:
  - View user details
  - Edit user role or status (with `RequiredFieldValidator`, `CompareValidator` as applicable)
  - Deactivate / delete users (with confirmation)
- [ ] Check `Page.IsValid` before any write operation
- [ ] Use parameterized MySQL UPDATE/DELETE for all data changes

---

## SECOND HALF — Patient Feature Pages + Clinical + Contact Management + Integration

> Screens: Medicine Scan, Report Scan, Chat Bot, Near Clinic, Medicine Reminder, Clinical, Contact Management
> Source Images: `All Pages/Patient/medicine  scan.png`, `All Pages/Patient/Report Scan.png`, `All Pages/Patient/chat bot.png`, `All Pages/Patient/Near Clinic.png`, `All Pages/Patient/medicine reminder.png`, `All Pages/Patient/Create Medicine Reminder.png`, `All Pages/Admin/Clinical.png`, `All Pages/Admin/Contact manage.png`

---

### 6. Medicine Scan

| Item | Detail |
|------|--------|
| **File** | `Patient/MedicineScan.aspx` + `Patient/MedicineScan.aspx.cs` |
| **Source** | `All Pages/Patient/medicine  scan.png` |
| **Module** | Patient |
| **Purpose** | Medicine-scanning workflow |

**Tasks:**
- [ ] Create `Patient/MedicineScan.aspx` using `Site.Master`
- [ ] Implement session/auth guard — redirect to `Guest/SignIn.aspx` if not logged in
- [ ] Implement file upload / scan UI matching `All Pages/Patient/medicine  scan.png`
- [ ] Use ASP.NET `FileUpload` control + `CustomValidator`
- [ ] Save uploaded files to the `File Uploading/` folder
- [ ] Check `Page.IsValid` before processing
- [ ] Store scan metadata via parameterized MySQL command

---

### 7. Report Scan

| Item | Detail |
|------|--------|
| **File** | `Patient/ReportScan.aspx` + `Patient/ReportScan.aspx.cs` |
| **Source** | `All Pages/Patient/Report Scan.png` |
| **Module** | Patient |
| **Purpose** | Medical-report scanning workflow |

**Tasks:**
- [ ] Create `Patient/ReportScan.aspx` using `Site.Master`
- [ ] Implement session/auth guard — redirect to `Guest/SignIn.aspx` if not logged in
- [ ] Implement report scan UI matching `All Pages/Patient/Report Scan.png`
- [ ] Use ASP.NET `FileUpload` control + validation
- [ ] Save uploaded files to the `File Uploading/` folder
- [ ] Check `Page.IsValid` before processing
- [ ] Store scan metadata via parameterized MySQL command

---

### 8. Chat Bot

| Item | Detail |
|------|--------|
| **File** | `Patient/ChatBot.aspx` + `Patient/ChatBot.aspx.cs` |
| **Source** | `All Pages/Patient/chat bot.png` |
| **Module** | Patient |
| **Purpose** | Patient-facing AI chatbot experience |

**Tasks:**
- [ ] Create `Patient/ChatBot.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Build chat UI matching `All Pages/Patient/chat bot.png`
- [ ] Handle message input with `RequiredFieldValidator`
- [ ] Check `Page.IsValid` before processing message
- [ ] Implement chatbot response logic in code-behind or `Services/` layer

---

### 9. Near Clinic

| Item | Detail |
|------|--------|
| **File** | `Patient/NearClinic.aspx` + `Patient/NearClinic.aspx.cs` |
| **Source** | `All Pages/Patient/Near Clinic.png` |
| **Module** | Patient |
| **Purpose** | Nearby clinic discovery |

**Tasks:**
- [ ] Create `Patient/NearClinic.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Display clinic list/map UI matching `All Pages/Patient/Near Clinic.png`
- [ ] Retrieve clinic data via parameterized MySQL queries

---

### 10. Medicine Reminder

| Item | Detail |
|------|--------|
| **File** | `Patient/MedicineReminder.aspx` + `Patient/MedicineReminder.aspx.cs` |
| **Source** | `All Pages/Patient/medicine reminder.png`, `All Pages/Patient/Create Medicine Reminder.png` |
| **Module** | Patient |
| **Purpose** | Medicine reminder / medication scheduling |

**Tasks:**
- [ ] Create `Patient/MedicineReminder.aspx` using `Site.Master`
- [ ] Implement session/auth guard
- [ ] Display reminder list matching `All Pages/Patient/medicine reminder.png`
- [ ] Implement create/edit reminder form matching `All Pages/Patient/Create Medicine Reminder.png`:
  - `RequiredFieldValidator` for medicine name and time
  - `RangeValidator` for valid time/date ranges
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before parameterized MySQL INSERT/UPDATE
- [ ] List existing reminders via parameterized MySQL SELECT

---

### 11. Clinical (Admin)

| Item | Detail |
|------|--------|
| **File** | `Admin/Clinical.aspx` + `Admin/Clinical.aspx.cs` |
| **Source** | `All Pages/Admin/Clinical.png` |
| **Module** | Admin |
| **Purpose** | Clinical administration area |

**Tasks:**
- [ ] Create `Admin/Clinical.aspx` using `Site.Master`
- [ ] Implement admin auth guard
- [ ] Implement clinical management UI matching `All Pages/Admin/Clinical.png`
- [ ] Display clinical records/data via parameterized MySQL SELECT
- [ ] Allow adding/editing clinical entries with:
  - `RequiredFieldValidator` for all required fields
  - `RangeValidator` for numeric/date fields as applicable
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before parameterized MySQL INSERT/UPDATE

---

### 12. Contact Management (Admin)

| Item | Detail |
|------|--------|
| **File** | `Admin/ContactManagement.aspx` + `Admin/ContactManagement.aspx.cs` |
| **Source** | `All Pages/Admin/Contact manage.png` |
| **Module** | Admin |
| **Purpose** | Manage contact/inquiry records submitted by users |

**Tasks:**
- [ ] Create `Admin/ContactManagement.aspx` using `Site.Master`
- [ ] Implement admin auth guard
- [ ] Display all contact inquiries from `ContactInquiries` table via parameterized MySQL SELECT
  - Use `GridView` or `Repeater` with pagination
- [ ] Allow admin to:
  - View full inquiry detail
  - Mark as resolved / delete (with confirmation)
- [ ] Use parameterized MySQL UPDATE/DELETE for status changes
- [ ] Check `Page.IsValid` if any form input is involved

---

### 13. Shared MySQL Integration Layer (Finalize)

> Ensure all DB operations across the project follow the same pattern.

- [ ] Finalize `Data/DBHelper.cs`:
  - `GetConnection()` — returns open `MySqlConnection`
  - `ExecuteNonQuery(string sql, params MySqlParameter[] parameters)` — for INSERT/UPDATE/DELETE
  - `ExecuteReader(string sql, params MySqlParameter[] parameters)` — for SELECT
  - `ExecuteScalar(string sql, params MySqlParameter[] parameters)` — for single value returns
- [ ] Verify all pages (Developer 1 and Developer 2) use parameterized queries — no string concatenation
- [ ] Ensure `Page.IsValid` is checked on every form-processing event

---

### 14. Integration & Final Testing

- [ ] Merge all branches from Developer 1 and Developer 2 into `main`
- [ ] Test the full user flow:
  - Guest — SignUp — SignIn — Patient Dashboard — all Patient pages — Sign Out
  - Admin — SignIn — Admin Dashboard — Admin Profile — User Management — Clinical — Contact Management — Sign Out
- [ ] Verify `Site.Master` renders correctly on all pages
- [ ] Verify session/auth guard on all authenticated pages
- [ ] Verify all form validation works without jQuery (ASP.NET controls only)
- [ ] Verify all MySQL operations use parameterized commands
- [ ] Fix any cross-browser rendering issues

---

## General Rules (All Pages)

| Rule | Requirement |
|------|------------|
| Master Page | All `.aspx` pages must use `Site.Master` |
| Validation | ASP.NET Web Forms controls only — NO jQuery validation |
| DB access | All MySQL operations must use parameterized queries |
| Form processing | Always check `Page.IsValid` before any DB or business operation |
| Admin auth guard | All Admin pages must check Session Role == Admin and redirect to `Guest/SignIn.aspx` otherwise |
| Code organization | Business logic in `Services/`, DB code in `Data/`, utilities in `Helpers/` |
| Collaboration | Use Git branches; coordinate with Developer 1 on shared `Site.Master` and DB schema |

---

## Pages Owned by Developer 2

| Page | ASPX File | Source Image | Module | Half |
|------|-----------|--------------|--------|------|
| Site.Master (shared) | `Site.Master` | — | Shared | First |
| DB Helper (shared) | `Data/DBHelper.cs` | — | Shared | First |
| Auth Service (shared) | `Services/AuthService.cs` | — | Shared | First |
| Admin Dashboard | `Admin/Dashboard.aspx` | `All Pages/Admin/Admin-Dashborad.png` | Admin | First |
| Admin Profile | `Admin/Profile.aspx` | `All Pages/Admin/Admin-Profile.png` | Admin | First |
| User Management | `Admin/UserManagement.aspx` | `All Pages/Admin/User Manage.png` | Admin | First |
| Medicine Scan | `Patient/MedicineScan.aspx` | `All Pages/Patient/medicine  scan.png` | Patient | Second |
| Report Scan | `Patient/ReportScan.aspx` | `All Pages/Patient/Report Scan.png` | Patient | Second |
| Chat Bot | `Patient/ChatBot.aspx` | `All Pages/Patient/chat bot.png` | Patient | Second |
| Near Clinic | `Patient/NearClinic.aspx` | `All Pages/Patient/Near Clinic.png` | Patient | Second |
| Medicine Reminder | `Patient/MedicineReminder.aspx` | `All Pages/Patient/medicine reminder.png` | Patient | Second |
| Clinical | `Admin/Clinical.aspx` | `All Pages/Admin/Clinical.png` | Admin | Second |
| Contact Management | `Admin/ContactManagement.aspx` | `All Pages/Admin/Contact manage.png` | Admin | Second |
| Integration & Testing | — | — | Shared | Second |
