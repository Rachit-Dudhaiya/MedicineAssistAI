# MedicineAssist AI — Technology & Feature Map

> Project: ASP.NET Web Forms clinical assistant (Guest / Patient / Admin roles)
> Purpose: single reference for viva, faculty review, and onboarding.

## PART A — Technologies used

| # | Technology | Version / detail | Where / how used |
|---|---|---|---|
| 1 | **ASP.NET Web Forms** | .NET Framework 4.7.2, C# | Whole app — `.aspx` + code-behind, Master Pages (`Site.Master` guest+patient, `Site1.Master` admin), Repeaters/GridViews, `Page.IsValid` validators |
| 2 | **SQL Server (LocalDB)** + ADO.NET | `System.Data.SqlClient` via `Data/DBHelper.cs` | 10+ tables (Users, PatientProfiles, MedicineScans, ReportScans, MedicineReminders, DoseLogs, HealthRecords, HealthAnalytics, Clinics, ContactInquiries…), auto-created schema, **parameterized queries only** |
| 3 | **Session auth** | 60-min timeout | `Session["UserID"/"Role"/"UserName"]`; `BasePage` forces login, `AdminBasePage` forces Admin role; SignIn redirects by role |
| 4 | **Tesseract-OCR v5** | Local `tesseract.exe`, English | `Helpers/OcrHelper.cs` shells out via `Process` (no NuGet package) — medicine labels + lab reports → text → candidates/lab metrics |
| 5 | **Gmail SMTP** | `System.Net.Mail`, STARTTLS:587, 30s timeout | `Helpers/EmailHelper.cs` sends OTP mail; failures logged to `App_Data/Email_Dispatch_Log.txt` with OTP fallback |
| 6 | **Custom CSS + vanilla JS** | No Bootstrap/jQuery | `site.css`, `authenticated.css`; camera (`getUserMedia`), drag-drop, toasts, countdowns, accordions |
| 7 | **Google Fonts + Material Symbols/Icons** | `display=block` (no text-flash) | Typography (Plus Jakarta Sans) + all UI icons |
| 8 | **jsPDF + html2pdf.js** (CDN) | 2.5.1 / 0.10.1 | Downloadable PDFs: admin system report + profile pass |
| 9 | **qrcodejs** (CDN) | 1.0.0 | QR (name/email/ID/role) embedded in admin profile-pass PDF |
| 10 | **Chart.js** (CDN) | v4 (latest) | Admin dashboard: diagnosis line chart + role donut |
| 11 | **Leaflet + OpenStreetMap** (CDN) | 1.9.4, keyless | NearClinic interactive map, markers, GPS locate |
| 12 | **IIS Express + GitHub Actions** | `https://localhost:44357` | Dev hosting (+ phone over same-network LAN); auto-sync workflow merges `master` → `Rachit`/`Kanhai` |

## PART B — Every feature + how it works

### Guest (public)
- **Home** — hero, 4-step How-It-Works timeline, single-open FAQ accordion (blue active border).
- **About / Features / HowItWorks** — static content pages.
- **Contact** — form saves to `ContactInquiries` (Pending); same Home-style FAQ below.
- **SignUp** — creates `Users` row (Patient role, duplicate-email guarded).
- **SignIn** — credential check → session → Admin goes to admin dashboard, others to patient dashboard.
- **ForgotPassword** — 4-step wizard with live tracker (blue ✓ per step): email → 6-digit OTP (SMTP, 10-min expiry, resend) → new password (validated, must differ from old) → success + auto-redirect countdown.
- **Logout** — abandons session.

### Patient (login required)
- **Dashboard** — 100% live: greeting, reminder/scan/report counts, upcoming meds (**Take Now/Skip writes `DoseLogs`**), latest-scan insights, recent reports, today's timeline with Confirm Intake, 7-day adherence health score + ring.
- **MedicineScan** — live camera (preview/capture/retake/torch) + drag-drop + single Choose Photo → Tesseract OCR → 14-medicine catalog match (else smart fallback: category + detected ingredients + label manufacturer) → saves `MedicineScans` → result card + Add-to-Cabinet creates a reminder.
- **ReportScan** — upload (PDF/images) → OCR → generic row parser reads **any** test (name/value/unit/range/H-L flag) → 20+ reference table + the report's own printed ranges → green/red + H/L badges, gauges, AI Normal/Concerns/Action boxes, file preview (iframe/img), all saved to `ReportScans`.
- **HealthRecord / HealthAnalytics** — CRUD history + vitals (add/delete, DB-backed) with bar/donut visuals.
- **MedicineReminder** — add/list/delete schedules (`MedicineReminders`), toast feedback.
- **ChatBot** — rule-based keyword replies (fever, headache, cold, dose, clinic, scan…) in chat bubbles; no external AI API.
- **NearClinic** — clinics seeded + read from `Clinics` table; Leaflet map + GPS + booking/direction/phone actions.
- **Profile** — edits `Users` + `PatientProfiles` (name, phone, DOB, gender, blood, height/weight, address, emergency contacts); live hero/vitals/auto-BMI.

### Admin (admin role required)
- **Dashboard** — Executive Overview stats (live user count), Chart.js charts, alerts, role donut, Module Health, broadcast + lockdown actions, PDF system report.
- **UserManagement** — live user table: search/filter, activate/deactivate, delete.
- **Clinical** — clinical insights view.
- **ContactManagement** — live inquiry table (real messages, subject/date filters, search), **Complete → Resolved** + delete, status pills.
- **Profile** — same full edit/save as patient, own row only.

### Cross-cutting
- Global `showToast()` replaces all `alert()`/`confirm()` popups.
- Responsive breakpoints (576/768/992/1200px); UTF-8 globalization; full-width header/footer.
- Role-aware footer links; patient sidebar with active highlighting.

## PART C — Object-Oriented Programming (OOP) & Collections Architecture

| OOP Principle | Implementation in Project | Key Classes & Locations |
| :--- | :--- | :--- |
| **Encapsulation** | Private backing fields with validation in property setters, health telemetry calculations, state transition methods | `UserBase.cs`, `PatientUser.cs` (`CalculateBmi`, `CalculateAge`), `EntityBase.cs` |
| **Inheritance** | Multi-tier domain hierarchies deriving common identity and behavior | `EntityBase` ➔ `UserBase` ➔ `PatientUser` / `AdminUser`<br/>`EntityBase` ➔ `MedicalScanBase` ➔ `MedicineScanRecord` / `LabReportScanRecord`<br/>`EntityBase` ➔ `HealthRecordEntry`, `MedicineReminderPlan` |
| **Polymorphism** | Dynamic runtime dispatch via `virtual`/`override`, Interface implementation, Factory pattern | `GetDashboardUrl()` (directs Patient vs Admin to correct portal), `ProcessScan()`, `IRepository<T>`, `IScanProcessor`, `ScanProcessorFactory` |
| **Abstraction** | Abstract base classes and interfaces enforcing contracts while hiding low-level details | `IEntity`, `IRepository<T>`, `IScanProcessor`, `INotificationService`, `EntityBase`, `UserBase`, `MedicalScanBase` |
| **Collections & LINQ** | `List<T>`, `Dictionary<K,V>`, `HashSet<T>`, `Queue<T>` with LINQ queries | `MedicalKnowledgeCollection.cs` (fast $O(1)$ medicine/lab lookups), `SupportInquiryQueue.cs` (FIFO support ticket queue), `UserRepository.GetRoleDistribution()` |

## Viva one-liners
- Stack: *"ASP.NET Web Forms (.NET 4.7.2) + SQL Server + Tesseract OCR, session auth, custom CSS/vanilla JS, with SMTP mail and CDN libraries for PDF/QR/charts/maps."*
- OOP Architecture: *"Built with full OOP rigor: EntityBase and UserBase inheritance hierarchies, polymorphic scan processing with ScanProcessorFactory, generic IRepository<T>, and Dictionary/Queue collections with LINQ."*
- OCR: *"Local Tesseract exe called via Process — no NuGet, no internet; upload never blocked by OCR failure."*
- Security: *"Parameterized queries throughout, role guards on every page, no silent fallback login."*
