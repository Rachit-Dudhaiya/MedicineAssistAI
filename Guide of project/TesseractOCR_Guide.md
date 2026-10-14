# Tesseract OCR — How to Use & Conditions (Patient Role)

This guide covers the OCR feature wired into **Patient → Medicine Scan**
(`Patient/MedicineScan.aspx`) and **Patient → Report Scan**
(`Patient/ReportScan.aspx`). OCR runs via the locally installed
**Tesseract-OCR engine** through `Helpers/OcrHelper.cs` (no NuGet package needed).

---

## 1. How to Use (Patient / End User)

### Medicine Scan
1. Login as Patient → open **Scanner Hub → Medicine Scanner**.
2. Click **Take Photo / Browse Files** and select a clear photo of the
   medicine label (JPG or PNG, max 10 MB).
3. Tap **Choose Photo** (single button — also accepts drag & drop or live camera capture).
   The medicine name is auto-detected by OCR (manual input removed).
4. Click **Upload & Scan Medicine**.
5. The **Scan Result card (right side)** updates live with:
   - badge `OCR Scan Complete` (or `No text found`),
   - medicine name (your input, or auto-detected),
   - **Top Detected Lines** + **Extracted Label Text** from Tesseract.
6. The file path + OCR text are saved to `MedicineScans`
   (`FilePath`, `MedicineName`, `ParsedText` columns).

### Report Scan
1. Login as Patient → open **Scanner Hub → Report Scanner**.
2. Enter Report Title (optional — defaults to the file name).
3. Upload the report (JPG, PNG, or PDF, max 10 MB).
4. Click **Select Files** (scan button).
5. The **Scan Result cards (right side)** update live:
   - **Extracted Lab Values** table fills with recognised Test / Value / Normal Range rows
     (green = in range, red = out of range), badge shows the report name;
   - **Extracted Text** box shows the full Tesseract output;
   - **AI Health Analysis** boxes (Normal / Concerns / Action Plan) are built
     from the recognised values.
6. Data is saved to `ReportScans`
   (`FilePath`, `ReportName`, `ExtractedMetrics` columns).

---

## 2. Conditions to Use (Requirements)

| # | Condition | Why |
|---|-----------|-----|
| 1 | **Windows server/PC** with the site running | `tesseract.exe` is a Windows binary; OCR runs server-side via `System.Diagnostics.Process` |
| 2 | **Tesseract-OCR installed** (v5.x, e.g. UB-Mannheim build) | Provides `tesseract.exe` + `tessdata` language files |
| 3 | **`eng.traineddata` present** in `tessdata` folder | Default language is English (`TesseractLanguage=eng`) |
| 4 | **Correct `TesseractExePath`** in `Web.config` appSettings | Tells `OcrHelper` where the engine is (default: `C:\Program Files\Tesseract-OCR\tesseract.exe`) |
| 5 | **App pool identity can execute** `tesseract.exe` and read/write `File Uploading/` | Otherwise OCR fails with "Could not start tesseract.exe" |
| 6 | **Supported file types**: JPG, JPEG, PNG, TIF, BMP (medicine); + PDF (reports) | Other extensions are rejected by the page validators |
| 7 | **File size ≤ 10 MB** | Larger files are rejected to protect the server |
| 8 | **Logged-in Patient session** (`Session["UserID"]`) | Upload rows are linked to the current user |

### `Web.config` keys (developer)

```xml
<add key="TesseractExePath" value="C:\Program Files\Tesseract-OCR\tesseract.exe" />
<add key="TesseractLanguage" value="eng" />
<add key="TesseractPsm" value="6" />
<add key="TesseractTimeoutSeconds" value="60" />
```

- `TesseractPsm=6` = "uniform block of text" (best for labels/reports).
- Timeout default 60 s; OCR never blocks upload — on failure the file
  is still saved and the user sees the reason.

---

## 3. Conditions for GOOD Accuracy

1. **Clear, well-lit photo** — flat label, no shadows/glare, text in focus.
2. **Straight alignment** — rotate the image upright before upload; heavy
   skew reduces accuracy.
3. **Printed text** — Tesseract reads printed labels well; handwritten
   prescriptions give poor results.
4. **High contrast** — dark text on light background works best.
5. **Crop to the label** — less background noise = better detection.
6. **English text** — other languages need their `traineddata` file +
   `TesseractLanguage` change.
7. **Reasonable resolution** — ~150–300 DPI equivalent; tiny/blurry text
   returns empty ("No readable text found").
8. **PDF reports** — text-based PDFs work; for scanned-image PDFs, upload
   a clear JPG/PNG instead if OCR returns empty.

---

## 4. When It Does NOT Work (Expected Limits)

- Handwriting (doctor prescriptions) → low/empty accuracy.
- Blurry, dark, tilted, or glare-covered photos → empty result.
- Stylised fonts, embossed text, curved bottle labels → partial text.
- Non-English labels → needs extra language data files.
- Password-protected / image-only PDFs with no readable layer → message
  "upload it as JPG/PNG".
- Tesseract not installed on hosting server → error message naming the
  missing path (upload itself still succeeds).

---

## 5. Code Map (for Faculty / Viva)

| Question | Answer |
|----------|--------|
| Where is OCR called? | `Patient/MedicineScan.aspx.cs → btnScan_Click` and `Patient/ReportScan.aspx.cs → btnScan_Click`, via `OcrHelper.ExtractText(savePath)` |
| Which library? | No NuGet; local `tesseract.exe` invoked with `stdout --psm 6 -l eng` and output captured |
| Where is the helper? | `Helpers/OcrHelper.cs` (`ExtractText`, `CleanText`, `ExtractMedicineCandidates`, `ExtractLabMetrics`, `IsAvailable`) |
| Where is OCR text stored? | `MedicineScans.ParsedText`, `ReportScans.ExtractedMetrics` (parameterized `SqlParameter`, no string concatenation) |
| Is MVC used? | No — pure ASP.NET Web Forms (`.aspx` + Master Page + code-behind), per project guide |
| Validation? | `RequiredFieldValidator` + `CustomValidator` (extension check) + file-size guard; `Page.IsValid` checked before processing |
| What if OCR fails? | `try/catch` around OCR only; file + DB save still succeed; user sees the OCR error message |

---

## 6. Quick Troubleshooting

| Symptom | Fix |
|---------|-----|
| "Could not start tesseract.exe" | Install Tesseract-OCR on server; fix `TesseractExePath`; grant execute permission to app pool |
| "No readable text found" | Re-upload a clearer, upright, well-lit image |
| PDF gives empty text | Upload the report page as JPG/PNG |
| Wrong medicine name detected | Type the name manually in the optional field — manual input wins over auto-detect |
| OCR timed out | Reduce image size below 10 MB / use a clearer crop |
