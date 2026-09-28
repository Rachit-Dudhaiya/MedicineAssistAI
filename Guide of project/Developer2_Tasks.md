# MedicineAssist AI — Developer 2 Task Sheet
### Role: Admin Module + Shared Infrastructure + Integration

**Platform:** ASP.NET Framework Web Forms | **IDE:** Visual Studio | **DB:** MySQL
**Validation:** ASP.NET Web Forms validation controls only (no jQuery validation)
**Layout:** Shared `Site.Master` Master Page

---

## Overall Responsibility

Developer 2 is responsible for the **entire Admin module**, the **shared Master Page and common infrastructure**, **MySQL database integration layer**, and **authentication/authorization support**.  
Both members integrate through Git branches and test against the same Web Forms project structure.

---

## FIRST HALF — Shared Infrastructure + Admin Dashboard & User Management

> Screens: Admin Dashboard (both), User Management | Source Images: `Admin-Dashborad.png`, `Dashborad-1.png`, `User Manage.png`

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
- [ ] Create `App-Data/Database.df` — project database file
- [ ] Create `File Uploading/` folder — used by MedicineScan and ReportScan pages (Developer 1)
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
  - If `Session["Role"] == "Admin"` → allow access to `Admin/` pages
  - If `Session["Role"] == "Patient"` → allow access to `Patient/` pages
  - Otherwise → redirect to `Guest/SignIn.aspx`
- [ ] Create a `BasePage.cs` in `Helpers/` that all authenticated pages can inherit to enforce session checks:
  ```csharp
  protected override void OnInit(EventArgs e) {
      if (Session["UserID"] == null) Response.Redirect("~/Guest/SignIn.aspx");
  }
  ```
- [ ] Create `AdminBasePage.cs` for admin-only access enforcement
- [ ] Test session flow end-to-end with Developer 1's Sign In page

---

### 3. Admin Dashboard (Main)

| Item | Detail |
|------|--------|
| **File** | `Admin/Dashboard.aspx` + `Admin/Dashboard.aspx.cs` |
| **Source** | `Admin-Dashborad.png` |
| **Module** | Admin |
| **Purpose** | Main authenticated entry point for administration |

**Tasks:**
- [ ] Create `Admin/Dashboard.aspx` using `Site.Master`
- [ ] Implement admin auth guard using `AdminBasePage.cs` — redirect non-admins
- [ ] Display admin overview / summary statistics via parameterized MySQL SELECTs
  - e.g., total users, recent activity, pending inquiries
- [ ] Add navigation links to all Admin module pages

---

### 4. Admin Dashboard (Alternate)

| Item | Detail |
|------|--------|
| **File** | `Admin/DashboardAlt.aspx` + `Admin/DashboardAlt.aspx.cs` |
| **Source** | `Dashborad-1.png` |
| **Module** | Admin |
| **Purpose** | Additional/alternate administration overview screen |

**Tasks:**
- [ ] Create `Admin/DashboardAlt.aspx` using `Site.Master`
- [ ] Implement admin auth guard
- [ ] Implement UI matching `Dashborad-1.png` — may show different analytics or a different view of admin data
- [ ] Fetch data via parameterized MySQL queries

---

### 5. User Management

| Item | Detail |
|------|--------|
| **File** | `Admin/UserManagement.aspx` + `Admin/UserManagement.aspx.cs` |
| **Source** | `User Manage.png` |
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

## SECOND HALF — Clinical, Contact Management + Final Integration

> Screens: Clinical, Contact Management | Source Images: `Clinical.png`, `Contact manage.png`
> Plus: end-to-end integration, reference screens, and project finalization

---

### 6. Clinical (Admin)

| Item | Detail |
|------|--------|
| **File** | `Admin/Clinical.aspx` + `Admin/Clinical.aspx.cs` |
| **Source** | `Clinical.png` |
| **Module** | Admin |
| **Purpose** | Clinical administration area |

**Tasks:**
- [ ] Create `Admin/Clinical.aspx` using `Site.Master`
- [ ] Implement admin auth guard
- [ ] Implement clinical management UI matching `Clinical.png`
- [ ] Display clinical records/data via parameterized MySQL SELECT
- [ ] Allow adding/editing clinical entries with:
  - `RequiredFieldValidator` for all required fields
  - `RangeValidator` for numeric/date fields as applicable
  - `ValidationSummary`
- [ ] Check `Page.IsValid` before parameterized MySQL INSERT/UPDATE

---

### 7. Contact Management (Admin)

| Item | Detail |
|------|--------|
| **File** | `Admin/ContactManagement.aspx` + `Admin/ContactManagement.aspx.cs` |
| **Source** | `Contact manage.png` |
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

### 8. Reference / Role Label Screens

> These screens (`Guest User.png`, `Patient User.png`, `Admin User.png`, `Frame 28.png`) are reference/labeling images, not functional pages.  
> Implement them as informational or role-overview pages if the Figma design contains actual UI content.

| Screen | File (if needed) | Note |
|--------|-----------------|------|
| Guest User | `GuestUser.aspx` | Role reference — implement if design shows actual UI |
| Patient User | `PatientUser.aspx` | Role reference — implement if design shows actual UI |
| Admin User | `AdminUser.aspx` | Role reference — implement if design shows actual UI |
| Frame 28 | `Frame28.aspx` | Additional design frame — implement based on actual image content |

**Tasks:**
- [ ] Review each source image (`Guest User.png`, `Patient User.png`, `Admin User.png`, `Frame 28.png`)
- [ ] If image contains a real UI screen: create the corresponding `.aspx` page using `Site.Master`
- [ ] If image is only a label/reference: document it as a design reference — no page required

---

### 9. Shared MySQL Integration Layer (Finalize)

> Ensure all DB operations across the project follow the same pattern.

- [ ] Finalize `Data/DBHelper.cs`:
  - `GetConnection()` — returns open `MySqlConnection`
  - `ExecuteNonQuery(string sql, params MySqlParameter[] parameters)` — for INSERT/UPDATE/DELETE
  - `ExecuteReader(string sql, params MySqlParameter[] parameters)` — for SELECT
  - `ExecuteScalar(string sql, params MySqlParameter[] parameters)` — for single value returns
- [ ] Verify all pages (Developer 1 and Developer 2) use parameterized queries — no string concatenation
- [ ] Ensure `Page.IsValid` is checked on every form-processing event

---

### 10. Integration & Final Testing

- [ ] Merge all branches from Developer 1 and Developer 2 into `main`
- [ ] Test the full user flow:
  - Guest → `Guest/SignUp.aspx` → `Guest/SignIn.aspx` → `Patient/Dashboard.aspx` → all Patient pages → Sign Out
  - Admin `Guest/SignIn.aspx` → `Admin/Dashboard.aspx` → User Management → Clinical → Contact Management → Sign Out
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
| Admin auth guard | All Admin pages must check `Session["Role"] == "Admin"` and redirect to `Guest/SignIn.aspx` otherwise |
| Code organization | Business logic in `Services/`, DB code in `Data/`, utilities in `Helpers/` |
| Collaboration | Use Git branches; coordinate with Developer 1 on shared `Site.Master` and DB schema |

---

## Pages Owned by Developer 2

| Page | ASPX File | Module | Half |
|------|-----------|--------|------|
| Site.Master (shared) | `Site.Master` | Shared | First |
| DB Helper (shared) | `Data/DBHelper.cs` | Shared | First |
| Auth Service (shared) | `Services/AuthService.cs` | Shared | First |
| Admin Dashboard | `Admin/Dashboard.aspx` | Admin | First |
| Admin Dashboard Alt | `Admin/DashboardAlt.aspx` | Admin | First |
| User Management | `Admin/UserManagement.aspx` | Admin | First |
| Clinical | `Admin/Clinical.aspx` | Admin | Second |
| Contact Management | `Admin/ContactManagement.aspx` | Admin | Second |
| Guest User (ref) | `GuestUser.aspx` (if needed) | Reference | Second |
| Patient User (ref) | `PatientUser.aspx` (if needed) | Reference | Second |
| Admin User (ref) | `AdminUser.aspx` (if needed) | Reference | Second |
| Frame 28 (ref) | `Frame28.aspx` (if needed) | Reference | Second |
| Integration & Testing | — | Shared | Second |
