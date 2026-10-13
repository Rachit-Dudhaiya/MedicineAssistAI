# Dynamic Data Pattern — Replace Hardcoded Data with Database

## The Rule (use on every page)

Anything the user sees must come from the database, and anything the user
does must go back into the database. Four steps, same on all pages:

```
1. SAVE  → INSERT with UserID (Session["UserID"]) + parameterized query
2. LOAD  → SELECT ... WHERE UserID = @UserID (never show other users' rows)
3. BIND  → Repeater / GridView / Label in Page_Load (!IsPostBack)
4. RELOAD → after every button action, call the Load method again
```

Working examples in this project: `Patient/MedicineReminder.aspx.cs`
(save + list + delete), `Patient/Dashboard.aspx.cs` (full dashboard),
`Patient/MedicineScan.aspx.cs` + `Patient/ReportScan.aspx.cs` (upload + OCR save).

## What Is Already Live (DB-driven)

| Page | Live section | Table(s) |
|------|--------------|----------|
| Patient Dashboard | greeting, counts, upcoming meds, insights, recent reports, timeline, health score | `MedicineReminders`, `MedicineScans`, `ReportScans`, `DoseLogs` |
| Medicine Reminder | add / list / delete schedule | `MedicineReminders` |
| Medicine Scan | upload + OCR text + detected name | `MedicineScans` (`ParsedText`) |
| Report Scan | upload + OCR text + lab metrics | `ReportScans` (`ExtractedMetrics`) |
| Take Now / Skip / Confirm Intake | dose logging | `DoseLogs` (`Taken`/`Skipped`, `TakenAt`) |
| Admin Dashboard | active user count | `Users` |

## Still Hardcoded (convert next, same pattern)

| Page | Hardcoded now | Do this |
|------|---------------|---------|
| Patient Health Record | sample records | `INSERT/SELECT HealthRecords WHERE UserID` + Repeater |
| Patient Health Analytics | sample vitals/chart | `INSERT/SELECT HealthAnalytics WHERE UserID`, bind chart values |
| Patient Profile | view + edit all details (hero, vitals, BMI) | `Users` + `PatientProfiles` |
| Admin Profile | view + edit all details (fixed `OR Role` bug, real errors) | `Users` + `PatientProfiles` |
| Patient Near Clinic | sample clinics | `SELECT Clinics` (+ city filter), Repeater |
| Patient Chat Bot | canned replies | store chat in new `ChatHistory` table, or call an API |
| Admin User Management | check it binds `Users` table live | keep `WHERE Role` filter forнамика patient/doctor lists |
| Admin Clinical / Contact Mgmt | check live binding | `SELECT Clinics` / `SELECT ContactInquiries` |

## Dose Flow (how activity reflects + stores)

```
Login → Session["UserID"] set
Dashboard Page_Load → LoadDashboard() reads 4 tables for THIS user
Take Now click → ItemCommand → INSERT INTO DoseLogs (Taken) → LoadDashboard()
Timeline + health score + message update instantly from the new row
```

## Conditions / Rules

1. Every user-data query MUST have `WHERE UserID = @UserID` (privacy).
2. Every query MUST use `SqlParameter` (no string concatenation — SQL injection).
3. New tables go in `Data/DBHelper.cs → EnsureSchema()` (auto-created on first run).
4. Never trust `alert()`-only buttons — each action needs an `INSERT/UPDATE`.
5. Empty states: show "No X yet — do Y" instead of fake sample rows.

## Faculty Q&A

| Question | Answer |
|----------|--------|
| How does login reflect on dashboard? | `SignIn` sets `Session["UserID"/"UserName"/"Role"]`; Dashboard `Page_Load` reads all sections with `WHERE UserID = @UserID` |
| How is an activity stored? | e.g. Take Now → `INSERT INTO DoseLogs (UserID, ReminderID, MedicineName, Status, TakenAt)` |
| How does it reflect immediately? | After insert, `LoadDashboard()` re-queries and re-binds Repeaters/Labels |
| How is health score calculated? | Last-7-day adherence: `Taken ÷ Total DoseLogs × 100`; ring offset = `314 × (1 − score/100)` |
| No data yet? | Counts show 0, lists show "No X yet" guidance — never another user's data |
| SQL injection? | All queries parameterized via `DBHelper` + `SqlParameter` |
