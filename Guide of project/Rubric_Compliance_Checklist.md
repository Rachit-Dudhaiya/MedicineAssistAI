# MedicineAssist AI — CE545 Rubric Compliance & Completion Checklist

> **Course:** CE545 — Enterprise Computing Through .NET Frameworks
> **Project:** MedicineAssist AI (ASP.NET Web Forms + SQL Server + Tesseract OCR)
> **Branch audited:** `master` (55 commits, 3 branches)
> **Purpose of this file:** map every rubric parameter to what already exists in the repo, what is still missing, and the exact deliverable needed to score in the **Excellent (81–100%)** band.

---

## 0. How to use this document

| Symbol | Meaning |
| :--- | :--- |
| ✅ | Already implemented and demonstrable in the repo |
| 🟡 | Partially done — evidence exists but the rubric's top band needs one more artifact |
| ❌ | Not in the repo yet — must be created before submission |
| 🔴 | **Critical** — fix before viva, can cost marks or invite awkward questions |

Work top-to-bottom. Every ❌ / 🟡 row has a **"Do this"** action with the exact file to create or edit.

### Score snapshot (internal estimate, not official)

| Component | Max | Current estimate | After completing this checklist |
| :--- | ---: | ---: | ---: |
| TCIE-1 | 20 | ~12 | 18–20 |
| TCIE-2 | 20 | ~15 | 18–20 |
| TSEE | 50 | ~40 | 46–50 |
| PCIE | 50 | attendance + files needed | 40–50 |
| **CIE total** | **50** | ~27 | 44–48 |

---

## 1. Component map

| Component | Sub-parameter | Marks | Status |
| :--- | :--- | ---: | :--- |
| **TCIE-1** | Project Definition Exploration | 5 | 🟡 |
| | Wireframes & UI | 10 | 🟡 |
| | Voice-Viva | 5 | 🟡 |
| **TCIE-2** | Layout Creation | 10 | ✅ |
| | Database Design | 5 | 🟡 |
| | Voice-Viva | 5 | 🟡 |
| **TSEE** | Implementation of Layouts | 20 | ✅ |
| | Database Connectivity | 10 | 🟡 |
| | OOP Concepts & Collections | 5 | 🟡 |
| | State Management | 5 | 🟡 |
| | Version Control (GitHub) | 5 | 🟡 |
| | Voice-Viva | 5 | 🟡 |
| **PCIE** | Practical Assignment / Tutorial 1 | 20 | ❌ |
| | Practical Assignment / Tutorial 2 | 20 | ❌ |
| | Attendance | 10 | — |

---

## 2. TCIE-1 — Project Definition, Wireframes & Viva (20)

### 2.1 Project Definition Exploration — 5 marks 🟡

**Rubric top band:** *"Learner has explored sufficient numbers of resources for project exploration and done sufficient analysis."*

**What already exists**
- `README.md` — overview, objectives, modules, tech stack, screenshots.
- `Guide of project/OverView.md` — screen-by-screen documentation.
- `Guide of project/Technology_Feature_Map.md` — full technology + feature map.

**What is missing**
- No formal problem statement, stakeholder/persona analysis, competitor/literature review, feasibility study, scope (in/out), or SDLC justification. The README is a showcase, not an analysis document.

**Do this — create `Guide of project/Project_Definition.md`** with these sections:

1. **Problem statement** — medication non-adherence, hard-to-read lab reports, no single patient health vault, language/ literacy barriers. Quantify with 3–5 cited statistics.
2. **Stakeholders & personas** — Patient, Admin/Clinician, Guest visitor. One paragraph each + pain points.
3. **Existing solutions comparison** — table of 5 products (Medisafe, Practo, 1mg, Google Lens OCR, hospital portals) × features × gap this project fills.
4. **Literature / resource review** — 6–8 references (WHO adherence report, Tesseract docs, ASP.NET Web Forms docs, Chart.js, Leaflet, a paper on OCR in healthcare). Add links + 1-line takeaway each.
5. **Proposed solution** — what the system does, module list, differentiators (offline OCR, no paid AI API, role-based portals).
6. **Scope** — In-scope / Out-of-scope (e.g. no real doctor booking, no payment, no cloud OCR).
7. **Feasibility** — technical (installed stack), economic (free/open-source), operational (LocalDB + IIS Express), schedule.
8. **SDLC model** — incremental/iterative with justification; map to TCIE-1 → TCIE-2 → TSEE milestones.
9. **Risk register** — OCR accuracy, Tesseract dependency on host, SMTP app-password expiry, LocalDB limits — with mitigation.
10. **Expected outcomes** — measurable (e.g. "scan-to-result under 10 s", "100% DB-backed dashboards").

**Acceptance check**
- [ ] 8–12 pages, diagrams included
- [ ] At least 5 external references cited
- [ ] Every claim links to a feature that exists in the repo
- [ ] Exported to PDF for submission

---

### 2.2 Wireframes & UI — 10 marks 🟡

**Rubric top band:** *"System functionalities are defined properly and well displayed in wireframes."*

**What already exists**
- `All Pages/` contains **23 final UI screenshots** (Home, Sign In, Sign Up, Forgot, About, Features, How It Works, Contact, Patient Dashboard, Medicine Scan, Report Scan, Health Record, Health Analytics, Medicine Reminder, Chat Bot, Near Clinic, Profile, Admin Dashboard, User Management, Clinical, Contact Manage, Admin Profile).
- Implemented UI uses a consistent design system: Plus Jakarta Sans, Material Symbols, blue `#0b63e5` primary, 8/12/16 px radius cards, responsive breakpoints 576/768/992/1200 px.

**What is missing**
- These are **final screens, not wireframes**. The rubric explicitly asks for wireframes submitted at an earlier stage, with the final project matching them. Without low-fidelity wireframes + a traceability table, this caps at "Good".

**Do this**
1. Create `Guide of project/Wireframes/` with **low-fidelity wireframes** for at least 7 core screens:
   - Home (hero + timeline + FAQ)
   - Sign In / Sign Up / Forgot Password (wizard steps)
   - Patient Dashboard (stats + reminders + timeline)
   - Medicine Scan (camera/upload + result card)
   - Report Scan (upload + lab table + AI insight cards)
   - Admin Dashboard (stats + charts + Module Health)
   - Contact Management (filters + table + status pills)
2. Use Figma / Balsamiq / draw.io (or even clean hand sketches photographed) — grey boxes are fine; label every region, button, and data field.
3. Add `Guide of project/Wireframes/README.md` with a **traceability matrix**:

   | Wireframe | Implemented page | Final screenshot | Match |
   | :--- | :--- | :--- | :--- |
   | `WF-01-home.png` | `Guest/Home.aspx` | `All Pages/Home.png` | ✅ |
   | `WF-04-patient-dashboard.png` | `Patient/Dashboard.aspx` | `All Pages/Patient-Dashborad.png` | ✅ |
   | … | … | … | … |

4. Add a **design system sheet** (colors, typography scale, spacing, button states, responsive breakpoints) — one page.
5. Add a **navigation flow diagram** (Guest → Auth → Patient / Admin) — Mermaid or image.

**Acceptance check**
- [ ] ≥ 7 wireframes, each labelled
- [ ] Traceability table maps wireframe → page → screenshot
- [ ] Design system sheet + navigation diagram included
- [ ] Final screenshots visibly match the wireframes

---

### 2.3 Voice-Viva — 5 marks 🟡

Use the **Viva Q&A bank** in §8. Rehearse:
- 60-second project pitch
- Problem → solution → demo flow
- "Why Web Forms and not MVC?" (course constraint + master pages + server controls + ViewState)
- "Why Tesseract and not a cloud OCR API?" (offline, free, privacy, no key management)

---

## 3. TCIE-2 — Layout Creation & Database Design (20)

### 3.1 Layout Creation — 10 marks ✅

**Rubric top band:** *"Layouts are connected and properly arranged."*

**Evidence**
- Two master pages: `Site.Master` (guest + patient) and `Site1.Master` (admin) — shared header, footer, sidebar, toast system.
- **24 `.aspx` pages** across Guest / Patient / Admin, all wired to a master page.
- Full-width header/footer, active-state sidebar highlighting, responsive grids, mobile breakpoints.
- Consistent component classes in `Content/site.css` and `Content/authenticated.css`.

**To make it airtight for the report**
- [ ] Add a **sitemap diagram** (site tree with roles) to the report.
- [ ] Add a **page inventory table**: page → role → master page → purpose → DB tables used.
- [ ] Capture **desktop + mobile** screenshots of 4 key pages (proves responsiveness).

---

### 3.2 Database Design — 5 marks 🟡

**Rubric top band:** *"Normalized database with complete CRUD planning."*

**What already exists**
- **10 tables** auto-created by `Data/DBHelper.cs`:
  `Users`, `PatientProfiles`, `HealthRecords`, `MedicineReminders`, `DoseLogs`, `MedicineScans`, `ReportScans`, `HealthAnalytics`, `Clinics`, `ContactInquiries`.
- Primary keys (`IDENTITY`) on all 10; `UNIQUE` on `Users.Email`; 1:1 `Users ↔ PatientProfiles`; 1:N child tables keyed by `UserID`.
- `Guide of project/Database_Schema.md` has an ER section + screen-to-table matrix.
- Full CRUD exists in code for profiles, records, reminders, dose logs, scans, analytics, clinics, inquiries, users.

**Gaps**
1. 🔴 **No `FOREIGN KEY` constraints** in the live schema — relationships exist only logically via `UserID`. Rubric's "keys and relationships properly defined" needs real FKs.
2. 🔴 **Two conflicting schemas**: `Database_Setup.sql` (older: `Users.Name`, `Phone`, 5 tables) vs `Data/DBHelper.cs` (live: `FullName`, `PhoneNumber`, 10 tables). A viva question will expose this.
3. `Database_Schema.md` references a `PasswordResets` table that **does not exist** — OTP state lives in `Session`.
4. No indexes documented beyond PK/UNIQUE.

**Do this**
1. **Single source of truth**: make `Data/DBHelper.cs` the authoritative schema and rewrite `Database_Setup.sql` to match it exactly (10 tables + FKs + indexes).
2. Add FKs with explicit actions, e.g.:
   ```sql
   ALTER TABLE PatientProfiles
     ADD CONSTRAINT FK_PatientProfiles_Users
     FOREIGN KEY (UserID) REFERENCES Users(Id) ON DELETE CASCADE;
   ```
   Repeat for `HealthRecords`, `MedicineReminders`, `DoseLogs`, `MedicineScans`, `ReportScans`, `HealthAnalytics`.
3. Add indexes: `IX_MedicineScans_UserID_ScanDate`, `IX_ReportScans_UserID_ScanDate`, `IX_DoseLogs_UserID_LogDate`, `IX_ContactInquiries_Status`.
4. Fix `Database_Schema.md`: remove `PasswordResets`, list the real 10 tables, add the ER diagram (Mermaid `erDiagram`), and add a **CRUD matrix** (table × Create/Read/Update/Delete × page).
5. Add a **normalization paragraph** for the report: 1NF (atomic columns), 2NF (no partial dependency — surrogate PKs), 3NF (no transitive dependency; profile fields split out of `Users`).
6. Export a `.bak` or runnable `.sql` + screenshot of the SSMS/LocalDB table list for the report.

**Acceptance check**
- [ ] `Database_Setup.sql` runs clean on an empty LocalDB and produces the same 10 tables as the app
- [ ] Every child table has an FK to `Users`
- [ ] ER diagram + CRUD matrix in `Database_Schema.md`
- [ ] No table mentioned in docs that does not exist

---

### 3.3 Voice-Viva — 5 marks 🟡

Be ready to draw the ER diagram from memory and explain:
- Why `PatientProfiles` is separate from `Users` (1:1, optional data, avoids NULLs)
- Why `DoseLogs` is separate from `MedicineReminders` (event history vs schedule)
- How `ON DELETE CASCADE` keeps orphan rows out
- Which page performs which CRUD operation

---

## 4. TSEE — Implementation, DB, OOP, State, Git, Viva (50)

### 4.1 Implementation of Layouts — 20 marks ✅

**Rubric top band:** *"As per wireframe all components are implemented properly."*

**Evidence**
- Every screenshot in `All Pages/` has a corresponding `.aspx` page (23 screens, 24 pages incl. `default.aspx`).
- Shared master pages, role-aware navigation, patient sidebar with active highlighting, admin sidebar, global toast (`showToast()`), responsive layout.
- No `alert()` / `confirm()` popups remain — verified project-wide.

**To secure full marks**
- [ ] Walk the evaluator screen-by-screen against the wireframe traceability table.
- [ ] Keep the app pre-seeded (clinics, demo users) so no screen looks empty during demo.
- [ ] Prepare a 5-minute demo script: Home → Sign Up → Sign In → Patient Dashboard → Medicine Scan (camera + upload) → Report Scan (PDF preview) → Health Record → Admin Dashboard → Contact Management.

---

### 4.2 Database Connectivity — 10 marks 🟡

**Rubric top band:** *"Implementation done as per definition requirement and working properly."*

**What already exists**
- `Data/DBHelper.cs` — `ExecuteNonQuery`, `ExecuteReader` (returns `DataTable`), `ExecuteScalar`, `GetOpenConnection`; all use `using` blocks and `SqlParameter`.
- Auto-schema creation on first run (`EnsureSchema`) — the app self-heals on a fresh LocalDB.
- Connection string in `Web.config`; candidate fallback list for LocalDB instances.
- Verified: **no SQL string concatenation of user input** anywhere (grep of all `.cs` files).
- All patient queries scoped by `UserID`; admin queries role-guarded by `AdminBasePage`.

**Gaps**
1. 🔴 **Error messages leak internals** — e.g. `SignIn.aspx.cs` shows `"Database Error: " + ex.Message`, `MedicineReminder.aspx.cs` shows `"Delete failed: " + ex.Message`. Replace with friendly text + log to `App_Data`.
2. No transaction usage for multi-statement writes (e.g. profile upsert across `Users` + `PatientProfiles`).
3. No connection-retry/health page; a stopped LocalDB surfaces as a raw error.

**Do this**
1. Replace all `ex.Message` UI strings with a generic message; log details to `App_Data/Error_Log.txt` (reuse the pattern from `EmailHelper`).
2. Wrap the profile save (Users + PatientProfiles) and "Add to Cabinet" (scan + reminder) in `SqlTransaction`.
3. Add a tiny `DBHelper.TestConnection()` and show a friendly banner if the DB is unavailable.
4. Document the connection flow in the report: `Web.config` → `DBHelper.GetCandidateConnectionStrings()` → `SqlConnection` → parameterized command → `DataTable` → Repeater/GridView.

---

### 4.3 OOP Concepts & Collections — 5 marks 🟡

**Rubric top band:** *"Effective use of inheritance, polymorphism, and abstraction."*

**What already exists**
- **Inheritance**: `BasePage : Page` → `AdminBasePage : BasePage`; every patient page inherits `BasePage`, every admin page inherits `AdminBasePage`.
- **Polymorphism (limited)**: `protected override void OnInit(EventArgs e)` in both base pages.
- **Encapsulation**: auto-properties on `MedicineProfile`, `LabReportItem`, `LabReportAnalysisResult`, `ContactItem`, `AnalysisLogItem`; private fields + public methods in helpers.
- **Collections**: `List<T>` used heavily (`List<LabMetric>`, `List<ContactItem>`, `List<AnalysisLogItem>`, catalog/reference lists), `DataTable` for query results.
- **Static helper/service layer**: `DBHelper`, `OcrHelper`, `EmailHelper`, `MedicineKnowledgeHelper`, `LabKnowledgeHelper`.

**Gaps (what "Excellent" needs)**
- No `interface`, no `abstract` class, no `enum`, no `Dictionary<K,V>` — so "abstraction" and "polymorphism" are only demonstrated at the `override OnInit` level.

**Do this (small, safe refactors)**
1. **Interface + polymorphism**: add `Helpers/IScanAnalyzer.cs`
   ```csharp
   public interface IScanAnalyzer
   {
       string ScanType { get; }
       object Analyze(string ocrText, string userHint);
   }
   ```
   Implement it in two adapter classes (`MedicineScanAnalyzer`, `LabScanAnalyzer`) that call the existing static helpers. Demonstrate: `IScanAnalyzer analyzer = scanType == "medicine" ? new MedicineScanAnalyzer() : new LabScanAnalyzer();`
2. **Abstract class**: add `Helpers/ScanPageBase.cs : BasePage` with `protected abstract string ScanType { get; }` and a `protected virtual void OnScanCompleted()` hook; derive `MedicineScan` and `ReportScan` from it.
3. **Enum**: add `Models/DoseStatus.cs` (`Taken`, `Skipped`, `Pending`) and `Models/UserRole.cs` (`Admin`, `Patient`); replace magic strings like `"Taken"`, `"Admin"`.
4. **Dictionary**: convert the medicine catalog lookup in `MedicineKnowledgeHelper` from a linear `List<CatalogEntry>` scan to `Dictionary<string, CatalogEntry>` (case-insensitive) — gives a real "collection choice + performance" story.
5. **Models folder**: move `ContactItem`, `AnalysisLogItem`, `FamilyMemberItem` into `Models/` as standalone public classes (currently nested in code-behind/helpers).
6. Update `Technology_Feature_Map.md` with a short "OOP design" subsection listing each concept → file → line.

---

### 4.4 State Management — 5 marks 🟡

**Rubric top band:** *"Appropriate state management with optimized implementation."*

**What already exists**

| Mechanism | Used for | File |
| :--- | :--- | :--- |
| `Session` | `UserID`, `Role`, `UserName`, OTP flow (`ResetEmail`, `ResetOTP`, `ResetExpiry`, `OTPVerified`), `FamilyMembers`, admin profile extras | `Guest/SignIn.aspx.cs`, `Guest/ForgotPassword.aspx.cs`, `Patient/Profile.aspx.cs`, `Admin/Profile.aspx.cs` |
| `ViewState` | Health Analytics timeframe selection | `Patient/HealthAnalytics.aspx.cs` |
| `QueryString` | `reportId` deep-link to a saved report | `Patient/ReportScan.aspx.cs` |
| Cookies | Session cookie cleanup on logout | `Guest/Logout.aspx.cs` |

**Gaps**
- No `Application` state or `Cache` — the "optimized" wording in the rubric expects at least one caching example.
- No documented state matrix (which state lives where and why).

**Do this**
1. Add `Cache` for the clinic list in `Patient/NearClinic.aspx.cs`:
   ```csharp
   DataTable clinics = Cache["Clinics"] as DataTable;
   if (clinics == null) { clinics = DBHelper.ExecuteReader("SELECT * FROM Clinics"); Cache.Insert("Clinics", clinics, null, DateTime.Now.AddMinutes(5), TimeSpan.Zero); }
   ```
2. Add `Application["TotalScans"]` (or a cached counter) on the Admin Dashboard for a global, cross-user metric — demonstrates Application state.
3. Add a **State Management Matrix** to the report:

   | Data | Scope | Mechanism | Lifetime | Why |
   | :--- | :--- | :--- | :--- | :--- |
   | Logged-in user | Per user | Session | 60 min | Survives redirects, cleared on logout |
   | OTP + expiry | Per user | Session | 10 min | Sensitive, never in URL |
   | Analytics timeframe | Per page | ViewState | Page lifecycle | Postback persistence |
   | Report deep-link | Per request | QueryString | Request | Shareable/bookmarkable |
   | Clinic list | All users | Cache | 5 min | Avoid repeated queries |
   | Total scans | All users | Application | App lifetime | Global counter |

4. Explain trade-offs in viva: Session vs ViewState vs Cache vs QueryString; why OTP is **not** in QueryString/Cookie.

---

### 4.5 Version Control Using GitHub — 5 marks 🟡

**Rubric top band:** *"Very well implemented and versioning is done properly."*

**What already exists**
- Git repo with **55 commits** on `master`, plus `Rachit` and `Kanhai` branches (local + `origin`).
- `.gitignore` (Visual Studio–aware), `.gitattributes`.
- Two GitHub Actions:
  - `.github/workflows/sync-branches.yml` — auto-merges `master` → `Rachit` / `Kanhai` on every push.
  - `.github/workflows/deploy-azure.yml` — deployment pipeline.
- Feature-style commit messages present (e.g. `feat(home): …`, `fix(db): …`).

**Gaps**
- **No tags / releases** — "versioning is done properly" usually expects at least one tagged release.
- No `CONTRIBUTING.md` / branch strategy note; no PR template; history has some WIP-style messages.
- No evidence artifact (network graph / branch list screenshot) prepared for the report.

**Do this**
1. Tag the submission:
   ```bash
   git tag -a v1.0 -m "CE545 final submission - MedicineAssist AI"
   git push origin v1.0
   ```
2. Create a GitHub **Release** for `v1.0` with the feature list + screenshots.
3. Add `CONTRIBUTING.md`: branch naming (`feature/*`, `fix/*`), commit convention (Conventional Commits), PR → review → merge to `master`.
4. Add `.github/pull_request_template.md` (summary, screenshots, test steps, checklist).
5. Enable **branch protection** on `master` (require PR review, no direct pushes).
6. For the report, capture: `git log --oneline --graph --all` screenshot, branch list, Actions runs, and the release page.

---

### 4.6 Voice-Viva — 5 marks 🟡

See §8. Each member must be able to explain **their own module** plus the shared architecture.

---

## 5. PCIE — Practical Assignments / Tutorials (50)

**Rubric:** two practical assignments/tutorial evaluations (20 + 20) + attendance (10).

**What is missing**
- No lab/practical file in the repo mapping course practicals to this project.

**Do this — create `Guide of project/Practical_File.md`** with 8 experiments, each containing: aim, theory (5–8 lines), steps, code snippet from the repo, output screenshot, conclusion.

Suggested experiments (all directly supported by the project):

| # | Experiment | Evidence in repo |
| ---: | :--- | :--- |
| 1 | Build a Web Forms page with a Master Page | `Site.Master`, `Guest/Home.aspx` |
| 2 | Server controls + validation controls | `Guest/SignUp.aspx` (`RequiredFieldValidator`, `RegularExpressionValidator`, `CompareValidator`, `ValidationSummary`) |
| 3 | ADO.NET CRUD with parameterized queries | `Data/DBHelper.cs`, `Patient/MedicineReminder.aspx.cs` |
| 4 | Session-based authentication + role authorization | `Helpers/BasePage.cs`, `Helpers/AdminBasePage.cs`, `Guest/SignIn.aspx.cs` |
| 5 | State management (Session / ViewState / QueryString / Cache) | `HealthAnalytics.aspx.cs`, `ReportScan.aspx.cs`, `NearClinic.aspx.cs` |
| 6 | Data binding with Repeater / GridView | `Patient/Dashboard.aspx`, `Admin/UserManagement.aspx` |
| 7 | File upload + external process integration (Tesseract OCR) | `Patient/MedicineScan.aspx.cs`, `Helpers/OcrHelper.cs` |
| 8 | Email via SMTP + OTP workflow | `Helpers/EmailHelper.cs`, `Guest/ForgotPassword.aspx.cs` |

Also add:
- [ ] Assignment 1 write-up (Experiments 1–4) as PDF
- [ ] Assignment 2 write-up (Experiments 5–8) as PDF
- [ ] Attendance record screenshot (10 marks)

---

## 6. 🔴 Critical fixes before viva (security & credibility)

These are not separate rubric rows, but they undermine "Database Connectivity", "State Management", and the viva. Fix them first.

| # | Issue | Location | Fix |
| ---: | :--- | :--- | :--- |
| 1 | 🔴 **Passwords stored in plaintext** (`PasswordHash` column holds the raw password) | `Guest/SignUp.aspx.cs:37`, `Guest/SignIn.aspx.cs:62` | Hash with PBKDF2 (`Rfc2898DeriveBytes`, 100k iterations, per-user salt) or `BCrypt`; store `salt.hash`; verify with constant-time compare. If you must keep it simple for the demo, at least use `SHA256(salt + password)`. |
| 2 | 🔴 **Any 8-character password is accepted** (`inputPass.Length == 8`) | `Guest/SignIn.aspx.cs:69` | Delete this clause and the hardcoded password list on lines 63–68. |
| 3 | 🔴 **Hardcoded demo logins bypass the DB** (email containing `dudhaiya`/`kanhai`/`apixgamer` → instant session) | `Guest/SignIn.aspx.cs:85–111` | Delete the whole fallback block. Seed demo users in the DB instead (see `DBHelper` seed logic). |
| 4 | 🔴 **Raw exception text shown to users** | `Guest/SignIn.aspx.cs:119`, `Patient/MedicineReminder.aspx.cs:181` | Friendly message + log to `App_Data/Error_Log.txt`. |
| 5 | 🟡 `compilation debug="true"` in `Web.config` | `Web.config` | Set `debug="false"` for the final demo/report build (keep true while developing). |
| 6 | 🟡 No CSRF protection on state-changing LinkButtons | Admin/Patient actions | Mention as future work, or add a simple `ViewStateUserKey` + token check in `BasePage.OnInit`. |
| 7 | 🟡 `Guide of project/OverView.md` says **MySQL** | `OverView.md` | Change to **SQL Server (LocalDB)** — a factual mismatch in a submitted document. |

> Fixing #1–#3 alone turns the weakest viva area into a strength: "we hash passwords with salt, we never trust client input, and we removed all demo bypasses."

---

## 7. Deliverables checklist (what to actually submit)

### Documents
- [ ] `Project_Definition.md` → PDF (problem, research, feasibility, scope, SDLC)
- [ ] `Wireframes/` + traceability matrix → PDF
- [ ] `Database_Schema.md` updated (ER diagram, 10 tables, FKs, CRUD matrix) → PDF
- [ ] `Technology_Feature_Map.md` → PDF
- [ ] `Practical_File.md` → PDF (2 assignments)
- [ ] Final project report (use the standard format; include all above + screenshots)
- [ ] Presentation deck (12–15 slides): problem → solution → architecture → demo → DB → OOP/state → Git → future work

### Code & data
- [ ] `Database_Setup.sql` reconciled with `DBHelper` (10 tables + FKs + indexes)
- [ ] Source zip (exclude `bin/`, `obj/`, `.vs/`, `packages/` — `.gitignore` already covers these)
- [ ] Seed data script (demo users, clinics, sample reminders)
- [ ] `README.md` updated with setup steps + demo credentials
- [ ] Git tag `v1.0` + GitHub Release

### Demo readiness
- [ ] LocalDB running, schema created, demo data seeded
- [ ] Tesseract installed at the path in `Web.config`
- [ ] Gmail app password valid (send one test OTP the morning of the viva)
- [ ] Camera permission works on the demo laptop
- [ ] Fallback: pre-uploaded sample medicine photo + lab PDF in case camera/OCR fails
- [ ] No console errors; icons load (`display=block` already set)

---

## 8. Viva Q&A bank

**Architecture**
1. Why Web Forms instead of MVC? → Course constraint; master pages, server controls, ViewState, event-driven postback model; simpler for a 3-person team.
2. What does `BasePage` do? → `OnInit` checks `Session["UserID"]`, redirects to Sign In; exposes `GetCurrentUserID/Name/Role`. `AdminBasePage` extends it and enforces `Role == "Admin"`.
3. How is the header/footer shared? → Two master pages (`Site.Master`, `Site1.Master`) + content placeholders.

**Database**
4. How do you prevent SQL injection? → Every query uses `SqlParameter`; no concatenation of user input; verified project-wide.
5. Show a relationship. → `Users.Id` 1:1 `PatientProfiles.UserID`; 1:N to `MedicineScans`, `ReportScans`, `DoseLogs`; `ON DELETE CASCADE`.
6. Why a separate `DoseLogs` table? → Schedule (`MedicineReminders`) vs adherence events (`DoseLogs`); enables the 7-day adherence score.
7. What is 3NF here? → No repeating groups; every non-key column depends on the key only; profile attributes split out of `Users`.

**OOP**
8. Where is inheritance? → `BasePage → AdminBasePage → Admin pages`; `BasePage → Patient pages`.
9. Where is polymorphism? → `override OnInit`; (after refactor) `IScanAnalyzer` implementations selected at runtime.
10. Where is abstraction? → Interface + abstract `ScanPageBase`; static helper services hide Tesseract/SMTP complexity.
11. Which collections and why? → `List<T>` for ordered results, `Dictionary<K,V>` for O(1) catalog lookup, `DataTable` for tabular binding.

**State**
12. Session vs ViewState vs Cache? → Per-user across requests vs per-page across postbacks vs app-wide shared with expiry.
13. Why is the OTP not in a cookie or URL? → Sensitive; Session keeps it server-side, expires in 10 minutes, cleared after verification.

**Feature-specific**
14. How does OCR work? → `OcrHelper` writes the upload to a temp file, runs `tesseract.exe` via `Process`, reads stdout, parses candidates/metrics; failure never blocks the upload.
15. How does Report Scan read any lab test? → Generic line parser extracts name/value/unit/range/H-L, then `LabKnowledgeHelper` merges 20+ reference ranges and the report's own printed ranges.
16. How is the health score computed? → `DoseLogs` over the last 7 days: taken vs skipped → percentage + ring.
17. How does Forgot Password work? → Email lookup → 6-digit OTP via Gmail SMTP (10-min expiry, resend) → verify → update password → redirect.
18. How is the dashboard live? → Every count/card is a `SELECT` scoped by `Session["UserID"]`; no hardcoded arrays.

**Git**
19. Show your branching. → `master` (protected) + `Rachit` + `Kanhai`; Actions auto-sync master into both; PR-based merges; tag `v1.0`.
20. How do you avoid conflicts? → Feature branches, small commits, sync workflow, PR review before merge.

---

## 9. Suggested 3-member work split (rubric requires 3 students)

| Member | Primary ownership | Rubric rows they defend |
| :--- | :--- | :--- |
| **Member 1 (Rachit)** | Admin portal, auth/OTP, GitHub/CI, deployment | Version Control, State Management, Admin layout, Viva on auth |
| **Member 2 (Kanhai)** | Patient portal, OCR (medicine + report), dashboard | Database Connectivity, OOP/Collections, Report Scan demo |
| **Member 3** | Database design, wireframes, documentation, PCIE file | Database Design, Wireframes & UI, Project Definition, Practical File |

> Every member must still be able to run the full demo — the rubric's viva is individual.

---

## 10. 10-day completion plan

| Day | Task | Output |
| ---: | :--- | :--- |
| 1 | Fix 🔴 security items #1–#4 | Updated `SignIn`/`SignUp`/error handling, build passes |
| 2 | Reconcile DB schema + add FKs/indexes | `Database_Setup.sql`, `DBHelper` FKs, clean LocalDB rebuild |
| 3 | OOP refactor: interface, abstract base, enums, dictionary | `IScanAnalyzer`, `ScanPageBase`, `Models/`, build passes |
| 4 | State management: Cache + Application + matrix | `NearClinic` cache, admin counter, report matrix |
| 5 | Wireframes (7 screens) + traceability | `Guide of project/Wireframes/` |
| 6 | Project Definition doc | `Project_Definition.md` → PDF |
| 7 | Update `Database_Schema.md` + `OverView.md` fix | ER diagram, CRUD matrix, MySQL→SQL Server |
| 8 | Practical file (8 experiments) | `Practical_File.md` → PDF |
| 9 | Git tag `v1.0`, release, PR template, branch protection | GitHub release page |
| 10 | Full demo rehearsal + report/PPT assembly | Submission package |

---

## 11. Evidence index (file → rubric row)

| Evidence file / folder | Rubric row it supports |
| :--- | :--- |
| `README.md` | Project Definition (partial), Layout, Tech stack |
| `Guide of project/OverView.md` | Layout Creation, screen documentation |
| `Guide of project/Technology_Feature_Map.md` | Project Definition, OOP, State, DB (summary) |
| `Guide of project/Database_Schema.md` | Database Design, DB Connectivity |
| `Guide of project/DynamicData_Pattern.md` | DB Connectivity (data-binding pattern) |
| `Guide of project/Developer1_Tasks.md`, `Developer2_Tasks.md` | Work distribution (group guidelines) |
| `All Pages/*.png` (23 screens) | Layout Creation, Layout Implementation, Wireframe match |
| `Site.Master`, `Site1.Master` | Layout Creation, shared UI |
| `Data/DBHelper.cs` | Database Design, DB Connectivity |
| `Helpers/BasePage.cs`, `Helpers/AdminBasePage.cs` | OOP (inheritance), State (Session), security |
| `Helpers/OcrHelper.cs`, `MedicineKnowledgeHelper.cs`, `LabKnowledgeHelper.cs` | OOP (abstraction/collections), feature depth |
| `Patient/HealthAnalytics.aspx.cs` | State (ViewState) |
| `Patient/ReportScan.aspx.cs` | State (QueryString) |
| `Patient/NearClinic.aspx.cs` | State (Cache — after fix) |
| `.github/workflows/*.yml` | Version Control |
| `Web.config` | DB Connectivity, session state, globalization |

---

## 12. Final pass/fail self-check

Before you walk into the viva, every line below must be **YES**:

- [ ] I can explain the problem, users, and scope without reading notes.
- [ ] I can draw the ER diagram (10 tables + relationships) on a whiteboard.
- [ ] I can show a wireframe and point to the matching live screen.
- [ ] I can add a record from the UI and show the new row in the database.
- [ ] I can name 3 OOP concepts and point to the exact files.
- [ ] I can name 4 state mechanisms and justify each.
- [ ] I can show the GitHub branch graph, Actions runs, and the `v1.0` tag.
- [ ] No screen shows a raw exception, and no login bypass exists.
- [ ] The app runs from a clean clone + `Database_Setup.sql` + Tesseract installed.
- [ ] All 3 members have rehearsed the full demo at least twice.

---

*Generated as part of the CE545 submission package. Keep this file updated as items are completed — tick the checkboxes so the remaining work is always visible.*
