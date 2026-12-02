# MedicineAssistAI — Easy Guide to OOP & Delegates

> **Who is this for?** Anyone reviewing or preparing for a **Viva / Presentation** on **MedicineAssistAI**.  
> Every topic is explained in **simple, plain English** with:
> 1. **Simple Meaning** (no heavy jargon)
> 2. **Exact Code Block** from this project + **Clickable Link** (hold `Ctrl` + Click the file link in your editor to jump straight to that line)
> 3. **Why We Used It**
> 4. **Benefit**
> 5. **What Breaks / Problem If You Don't Use It**

---

## Big Picture — How Everything Fits Together

```text
  UI Pages (Web Forms)
  ├── Patient Pages  ──► inherit BasePage        (checks login + syncs DB role)
  └── Admin Pages    ──► inherit AdminBasePage   (also checks Role == "Admin")
           │
           ▼
  Services Layer (Abstraction, Delegates, Factory, Collections)
  ├── IRepository<T> + Func<T,bool>   (UserRepository, HealthRecordRepository, MedicineReminderRepository)
  ├── ScanProcessorFactory            (picks MedicineScanProcessor or LabReportProcessor)
  ├── INotificationService            (EmailNotificationService)
  ├── MedicalKnowledgeCollection      (Dictionary + HashSet + LINQ for fast lookups)
  └── SupportInquiryQueue             (thread-safe Queue for support tickets)
           │
           ▼
  Models Layer (Encapsulation, Inheritance, Polymorphism)
  └── IEntity ➔ EntityBase
                  ├── UserBase ➔ PatientUser / AdminUser
                  ├── MedicalScanBase ➔ MedicineScanRecord / LabReportScanRecord
                  └── HealthRecordEntry, MedicineReminderPlan, DoseLogEntry, ClinicLocation, ContactInquiryEntity
```

---

## 1. Delegates & Events (Passing Functions / Callbacks)

### Simple Meaning
A **Delegate** is like a **phone number for a function**. Instead of passing *data* (like a number or string) into a method, you pass **a piece of code / rule** so C# can run it when needed.

### Where It Is Used in Our Project

#### Example A: Capturing OCR Output Live (Anonymous Delegate)
When a user scans a medicine or lab report, our website launches `tesseract.exe` in the background. We attach two **anonymous delegates** (`delegate (object s, DataReceivedEventArgs e)`) to listen for output text and error messages as soon as Tesseract prints them.

👉 **Open exact code:** [Helpers/OcrHelper.cs (Lines 418–440)](../Helpers/OcrHelper.cs#L418-L440)

```csharp
using (Process p = new Process())
{
    p.StartInfo = psi;
    StringBuilder stdout = new StringBuilder();
    StringBuilder stderr = new StringBuilder();

    // Anonymous Delegates: run automatically whenever Tesseract prints a line
    p.OutputDataReceived += delegate (object s, DataReceivedEventArgs e) { if (e.Data != null) stdout.AppendLine(e.Data); };
    p.ErrorDataReceived  += delegate (object s, DataReceivedEventArgs e) { if (e.Data != null) stderr.AppendLine(e.Data); };

    p.Start();
    p.BeginOutputReadLine();
    p.BeginErrorReadLine();
    bool exited = p.WaitForExit(timeoutMs);
}
```

#### Example B: Passing Any Search Rule (`Func<T, bool>` Delegate + Lambda)
`Func<T, bool>` is a built-in C# delegate meaning *"give me any function that takes an item `T` and returns `true` or `false`"*.

👉 **Open exact code:** [Services/Interfaces/IRepository.cs (Lines 12–20)](../Services/Interfaces/IRepository.cs#L12-L20) | [UserRepository.cs (Lines 63–66)](../Services/Repositories/UserRepository.cs#L63-L66) | [MedicineReminderRepository.cs (Lines 62–68)](../Services/Repositories/MedicineReminderRepository.cs#L62-L68)

```csharp
// In IRepository.cs (Line 16):
List<T> Find(Func<T, bool> predicate);

// In UserRepository.cs (Lines 63-66):
public List<UserBase> Find(Func<UserBase, bool> predicate)
{
    return GetAll().Where(predicate).ToList();
}

// In MedicineReminderRepository.cs (Lines 62-68) — short lambda delegate:
public List<MedicineReminderPlan> GetActiveReminders(int userId)
{
    return GetAll()
        .Where(r => r.UserId == userId && r.IsActive) // <-- lambda delegate
        .OrderBy(r => r.ReminderTime)
        .ToList();
}
```

#### Example C: Button Click Event Delegate
When the user clicks **Sign In**, ASP.NET uses an event delegate to call `btnSignIn_Click`.

👉 **Open exact code:** [Guest/SignIn.aspx.cs (Lines 37–45)](../Guest/SignIn.aspx.cs#L37-L45)

```csharp
protected void btnSignIn_Click(object sender, EventArgs e)
{
    // Runs automatically when the Sign In button fires its Click event
```

### Why We Used It, Benefits & What Breaks Without It
- **Why Used:**
  1. `tesseract.exe` writes text (`stdout`) and warnings (`stderr`) at the same time — delegates collect both simultaneously.
  2. `Find(Func<T, bool>)` lets any page pass a custom search filter without editing the repository class.
- **Benefits:**
  - OCR scanning never freezes.
  - One `Find(...)` method handles 100 different search conditions.
- **Problem If We Don't Use It:**
  - **App Freeze / Deadlock:** If you don't use async delegates and instead write `p.StandardOutput.ReadToEnd()` followed by `p.StandardError.ReadToEnd()`, when Tesseract fills the error pipe buffer while C# is waiting on the output pipe, **both programs freeze forever until timeout**.
  - **Too Many Duplicate Methods:** Without `Func<T, bool>`, you would have to manually write `FindByEmail()`, `FindByRole()`, `FindActivePatients()`, `FindByPhone()`, etc.

---

## 2. Encapsulation (Protecting Data & Keeping Rules Inside the Class)

### Simple Meaning
**Encapsulation** is like a **medicine capsule**: it keeps sensitive data (`private` fields) safely inside the class and only allows controlled access through `public` properties or methods that check rules first.

### Where It Is Used in Our Project

1. **Protecting ID & Creation Date:** Nobody outside can overwrite `Id` or `CreatedAt`.  
   👉 [Models/Common/EntityBase.cs (Lines 12–29)](../Models/Common/EntityBase.cs#L12-L29)
   ```csharp
   private int _id;
   public int Id
   {
       get { return _id; }
       protected set { _id = value; } // Only child classes can set Id
   }
   ```

2. **Blocking Invalid Emails & Hiding Password Logic:**  
   👉 [Models/Users/UserBase.cs (Lines 33–47, 124–127)](../Models/Users/UserBase.cs#L33-L47)
   ```csharp
   public string Email
   {
       get { return _email ?? string.Empty; }
       set
       {
           string trimmed = value.Trim().ToLowerInvariant();
           if (!Regex.IsMatch(trimmed, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
               throw new ArgumentException("Invalid email format.", "Email");
           _email = trimmed;
       }
   }

   public bool VerifyPassword(string inputPassword)
   {
       return MedicineAssistAI.Helpers.PasswordHelper.VerifyPassword(_passwordHash, inputPassword);
   }
   ```

3. **Blocking Impossible Medical Values & Computing BMI in One Place:**  
   👉 [Models/Users/PatientUser.cs (Lines 30–39, 94–102)](../Models/Users/PatientUser.cs#L30-L39)
   ```csharp
   public decimal? HeightCm
   {
       get { return _heightCm; }
       set
       {
           if (value.HasValue && (value < 30 || value > 300))
               throw new ArgumentOutOfRangeException("HeightCm", "Height must be between 30 and 300 cm.");
           _heightCm = value;
       }
   }

   public decimal? CalculateBmi()
   {
       if (!_heightCm.HasValue || !_weightKg.HasValue || _heightCm.Value <= 0) return null;
       decimal heightM = _heightCm.Value / 100.0m;
       return Math.Round(_weightKg.Value / (heightM * heightM), 1);
   }
   ```

4. **Thread-Safe Support Queue:** `_inquiryQueue` is `private` and locked during read/write.  
   👉 [Services/Collections/SupportInquiryQueue.cs (Lines 14–45)](../Services/Collections/SupportInquiryQueue.cs#L14-L45)

### Why, Benefit & Problem If NOT Used
- **Why & Benefit:** Guarantees clean data (valid email, valid height/weight), keeps password hashing private, and keeps BMI/age formulas in one place.
- **Problem If NOT Used:** Any page could accidentally set `HeightCm = -10` or `Email = "abc"`, two users submitting Contact Us at the exact same millisecond could crash `SupportInquiryQueue`, and BMI math would be copy-pasted everywhere.

---

## 3. Inheritance (Write Security & Common Fields Once, Reuse Everywhere)

### Simple Meaning
**Inheritance** is like a **parent passing traits to a child**: you write shared features once in a parent class (`BasePage`, `EntityBase`), and every child class gets them automatically.

### Where It Is Used in Our Project

#### Example A: Page Security (Most Important in This App!)
- Every **Patient page** (e.g., [Patient/Dashboard.aspx.cs (Line 13)](../Patient/Dashboard.aspx.cs#L13)) inherits `BasePage`.
- Every **Admin page** (e.g., [Admin/Dashboard.aspx.cs (Line 10)](../Admin/Dashboard.aspx.cs#L10)) inherits `AdminBasePage` (which itself inherits `BasePage`).

👉 **Open exact code:** [Helpers/BasePage.cs (Lines 9–25)](../Helpers/BasePage.cs#L9-L25) & [Helpers/AdminBasePage.cs (Lines 5–27)](../Helpers/AdminBasePage.cs#L5-L27)

```csharp
// Helpers/BasePage.cs — runs BEFORE every Patient & Admin page loads
protected override void OnInit(EventArgs e)
{
    base.OnInit(e);
    if (Session["UserID"] == null)
    {
        Response.Redirect("~/Guest/SignIn.aspx");
        return;
    }
    SyncUserFromDatabase(); // Reads live Role & IsActive from SQL Server
}

// Helpers/AdminBasePage.cs — adds Admin-only check on top of BasePage
protected override void OnInit(EventArgs e)
{
    base.OnInit(e); // Runs BasePage first!
    string role = Session["Role"] != null ? Session["Role"].ToString().Trim() : string.Empty;
    if (!string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase) &&
        !string.Equals(role, "Administrator", StringComparison.OrdinalIgnoreCase))
    {
        Response.Redirect("~/Patient/Dashboard.aspx");
    }
}
```

#### Example B: Data Model Hierarchy
- `EntityBase` ➔ `UserBase` ➔ `PatientUser` & `AdminUser`
- `EntityBase` ➔ `MedicalScanBase` ➔ `MedicineScanRecord` & `LabReportScanRecord`
- `EntityBase` ➔ `HealthRecordEntry`, `MedicineReminderPlan`, `DoseLogEntry`, `ClinicLocation`, `ContactInquiryEntity`

### Why, Benefit & Problem If NOT Used
- **Why & Benefit:** Security checks and common fields (`Id`, `CreatedAt`, `IsActive`, `UserId`, `FilePath`) live in **one file**. Updating `BasePage.cs` instantly upgrades all Patient & Admin pages.
- **Problem If NOT Used:** You would have to copy-paste login checks and role checks into **14+ pages manually**. If you forget just **1 page**, anyone could type that URL in the browser and open private Admin or Patient records without logging in!

---

## 4. Polymorphism (Same Action Name, Different Behavior)

### Simple Meaning
**Polymorphism** means **"one name, many forms"**. You call the exact same method (like `ProcessScan()` or `GetDashboardUrl()`), and C# automatically runs the right version depending on the object type.

### Where It Is Used in Our Project

#### Example A: Processing Different Medical Scans (`ProcessScan()`)
Both `MedicineScanRecord` and `LabReportScanRecord` inherit `ProcessScan()` from `MedicalScanBase`, but each one runs completely different logic!

👉 **Open exact code:** [MedicalScanBase.cs (Line 59)](../Models/Scans/MedicalScanBase.cs#L59) | [MedicineScanRecord.cs (Lines 35–56)](../Models/Scans/MedicineScanRecord.cs#L35-L56) | [LabReportScanRecord.cs (Lines 35–65)](../Models/Scans/LabReportScanRecord.cs#L35-L65)  
👉 **Used live in pages:** [Patient/MedicineScan.aspx.cs (Lines 139–148)](../Patient/MedicineScan.aspx.cs#L139-L148) & [Patient/ReportScan.aspx.cs (Lines 123–132)](../Patient/ReportScan.aspx.cs#L123-L132)

```csharp
// 1. MedicineScanRecord.ProcessScan() — uses Regex to find mg/ml/tablets
Match dosageMatch = Regex.Match(text, @"(\d+\s*(?:mg|mcg|ml|g|tablets?|capsules?))", RegexOptions.IgnoreCase);

// 2. LabReportScanRecord.ProcessScan() — flags abnormal lab test counts
if (AbnormalMetricsCount > 0)
{
    result.AddTag("Attention Required");
    result.Summary = string.Format("Lab Report: {0} ({1} abnormal findings)", ReportName, AbnormalMetricsCount);
}
```

#### Example B: Routing Users to Different Dashboards (`GetDashboardUrl()`)
👉 **Open exact code:** [Guest/SignIn.aspx.cs (Lines 49–66)](../Guest/SignIn.aspx.cs#L49-L66) | [PatientUser.cs (Lines 121–124)](../Models/Users/PatientUser.cs#L121-L124) | [AdminUser.cs (Lines 48–51)](../Models/Users/AdminUser.cs#L48-L51)

```csharp
// In SignIn.aspx.cs (Lines 50 & 64):
UserBase userModel = userRepo.GetByEmail(inputEmail); // Returns PatientUser OR AdminUser
...
string targetUrl = userModel.GetDashboardUrl();       // Patient -> ~/Patient/Dashboard.aspx
Response.Redirect(targetUrl);                         // Admin   -> ~/Admin/Dashboard.aspx
```

#### Example C: Constructor Overloading (Compile-Time Polymorphism)
Every entity has multiple constructors (empty constructor, short constructor, full database-row constructor).  
👉 **Open exact code:** [Models/Users/UserBase.cs (Lines 68–88)](../Models/Users/UserBase.cs#L68-L88)

### Why, Benefit & Problem If NOT Used
- **Why & Benefit:** Calling code stays clean and simple. To add a new `DoctorUser` or `XRayScanRecord` later, you just create a new class with `override` methods — existing pages barely change.
- **Problem If NOT Used:** Every page gets filled with messy `if (type == "Medicine") ... else if (type == "Lab") ...` blocks duplicated everywhere, making bugs likely whenever a new role or scan type is added.

---

## 5. Abstraction & Interfaces (Contracts Without Implementation Details)

### Simple Meaning
**Abstraction** is like a **TV remote**: you press **Power** or **Volume Up** (the interface/contract) without needing to know how the circuits inside the TV actually work.

### Where It Is Used in Our Project
- **`IEntity`** — Every database entity must have `Id`, `CreatedAt`, `IsActive`, `Validate()`. 👉 [IEntity.cs (Lines 9–16)](../Models/Common/IEntity.cs#L9-L16)
- **`IRepository<T>`** — Every repository must support `GetById`, `GetAll`, `Find`, `Add`, `Update`, `Delete`. 👉 [IRepository.cs (Lines 12–20)](../Services/Interfaces/IRepository.cs#L12-L20)
- **`IScanProcessor`** — Every scan processor must implement `CanHandle()` and `Process()`. 👉 [IScanProcessor.cs (Lines 9–14)](../Services/Interfaces/IScanProcessor.cs#L9-L14)
- **`INotificationService`** — Any notification sender (currently Gmail SMTP in [EmailNotificationService.cs](../Services/Notifications/EmailNotificationService.cs#L11-L33)) just implements `SendNotification(...)`. 👉 [INotificationService.cs (Lines 7–11)](../Services/Interfaces/INotificationService.cs#L7-L11)

```csharp
// INotificationService.cs — Only the contract (what it does)
public interface INotificationService
{
    bool SendNotification(string recipient, string subject, string message);
    string ServiceProviderName { get; }
}
```

### Why, Benefit & Problem If NOT Used
- **Why & Benefit:** Keeps all repositories consistent and lets you swap implementations easily (e.g., replace Gmail with SMS or WhatsApp alerts by adding one class implementing `INotificationService`).
- **Problem If NOT Used:** Pages become tightly glued to Gmail SMTP and raw SQL code, and different repositories end up with mismatched method names (`LoadUser` vs `FetchRecord` vs `GetReminder`).

---

## 6. Factory Pattern (One Place That Decides Which Object to Create)

### Simple Meaning
A **Factory** is a helper method whose only job is: *"Tell me what category/role you have, and I will create and hand back the exact right object for you."*

### Where It Is Used in Our Project
1. **`ScanProcessorFactory.GetProcessor(category)`** — Picks `MedicineScanProcessor` or `LabReportProcessor`.  
   👉 **Open exact code:** [Services/Scans/ScanProcessorFactory.cs (Lines 65–85)](../Services/Scans/ScanProcessorFactory.cs#L65-L85)
2. **`UserRepository.MapRowToUser(row)`** — Reads `Role` from SQL Server and returns either `new AdminUser(...)` or `new PatientUser(...)`.  
   👉 **Open exact code:** [Services/Repositories/UserRepository.cs (Lines 170–179)](../Services/Repositories/UserRepository.cs#L170-L179)

```csharp
// ScanProcessorFactory.cs (Lines 73-84)
public static IScanProcessor GetProcessor(string scanCategory)
{
    foreach (var p in _processors)
    {
        if (p.CanHandle(scanCategory))
            return p;
    }
    return _processors[0];
}
```

### Why, Benefit & Problem If NOT Used
- **Why & Benefit:** Creation logic lives in **one place** instead of scattered everywhere.
- **Problem If NOT Used:** Every page would have to duplicate `if (role == "Admin") new AdminUser() else new PatientUser()`, causing bugs if one page forgets a condition.

---

## 7. Generic Collections & LINQ (Smart Containers for Data)

### Simple Meaning
Instead of storing everything in slow plain arrays, C# gives us specialized containers for different jobs:

| Collection | Simple Meaning | Where Used in Our Project | Problem If Not Used |
| :--- | :--- | :--- | :--- |
| **`Dictionary<K, V>`** | Phonebook / Key-Value map (instant $O(1)$ lookup by name) | [MedicalKnowledgeCollection.cs (L59–64)](../Services/Collections/MedicalKnowledgeCollection.cs#L59-L64), [UserRepository.cs (L82–87)](../Services/Repositories/UserRepository.cs#L82-L87) | Slow `for` loop scanning every medicine/lab test one by one |
| **`HashSet<T>`** | Bag that **never allows duplicates** + instant `.Contains()` check | `_knownAllergens` in [MedicalKnowledgeCollection.cs (L67–68)](../Services/Collections/MedicalKnowledgeCollection.cs#L67-L68) | Duplicate allergen names slip in; slower checks |
| **`Queue<T>`** | Waiting line (**First-In, First-Out** — fair order) | [SupportInquiryQueue.cs (L15–60)](../Services/Collections/SupportInquiryQueue.cs#L15-L60) | Oldest patient tickets could get skipped, or removing index `0` shifts the whole list |
| **`List<T>`** | Flexible, type-safe list (only holds exact type `T`) | All Repositories & [ScanProcessResult.cs (L18–20)](../Models/Scans/ScanProcessResult.cs#L18-L20) | Old `ArrayList` or raw `DataRow`s crash at runtime with `InvalidCastException` |

👉 **Open exact LINQ code:** [MedicalKnowledgeCollection.cs (Lines 148–160)](../Services/Collections/MedicalKnowledgeCollection.cs#L148-L160)

```csharp
return _medicines.Values.Distinct()
    .Where(m => m.Name.ToLowerInvariant().Contains(q) ||
                m.GenericName.ToLowerInvariant().Contains(q) ||
                m.Category.ToLowerInvariant().Contains(q))
    .OrderBy(m => m.Name)
    .ToList();
```

---

## 30-Second Viva Cheat Sheet (Read Before Exam)

1. **Delegate:** *"In `Helpers/OcrHelper.cs` (lines 423–424), we attach anonymous delegates to `OutputDataReceived` and `ErrorDataReceived` so `tesseract.exe` doesn't deadlock; and in `IRepository<T>.Find(Func<T, bool>)`, we pass filter delegates dynamically."*
2. **Encapsulation:** *"Private backing fields + validation setters in `UserBase` (email regex) and `PatientUser` (BMI/height range checks), plus a thread-safe `lock` in `SupportInquiryQueue`."*
3. **Inheritance:** *"`BasePage` protects all Patient pages and syncs roles from SQL Server on every request; `AdminBasePage` adds Admin-only protection; `EntityBase` gives every domain class `Id`, `CreatedAt`, and `IsActive`."*
4. **Polymorphism:** *"`ProcessScan()` is overridden differently in `MedicineScanRecord` and `LabReportScanRecord`, and `GetDashboardUrl()` routes `PatientUser` vs `AdminUser` at runtime."*
5. **Abstraction & Factory:** *"`IRepository<T>`, `IScanProcessor`, and `INotificationService` define clean contracts, while `ScanProcessorFactory` picks the right processor at runtime."*
6. **Collections & LINQ:** *"We use `Dictionary` for $O(1)$ medicine/lab lookups, `HashSet` for unique allergens, `Queue` for FIFO support inquiries, and `List` + LINQ for filtering and grouping."*
