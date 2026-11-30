using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Drawing;
using System.Drawing.Drawing2D;
using System.Drawing.Imaging;
using System.Globalization;
using System.IO;
using System.IO.Compression;
using System.Text;
using System.Text.RegularExpressions;

namespace MedicineAssistAI.Helpers
{
    /// <summary>
    /// High-precision OCR helper for Patient role (MedicineScan / ReportScan).
    /// Calls the locally installed Tesseract-OCR engine (tesseract.exe) via
    /// System.Diagnostics.Process with multi-pass adaptive page segmentation,
    /// image pre-filtering, and clinical-grade multi-line medical parser.
    /// </summary>
    public static class OcrHelper
    {
        /// <summary>Resolve tesseract.exe location: Web.config appSetting, common install paths, then PATH.</summary>
        public static string GetTesseractExePath()
        {
            string configured = null;
            try
            {
                configured = ConfigurationManager.AppSettings["TesseractExePath"];
            }
            catch { configured = null; }

            if (!string.IsNullOrWhiteSpace(configured) && File.Exists(configured))
                return configured;

            string[] candidates = new string[]
            {
                @"D:\projectdn\tesseract.exe",
                @"C:\Program Files\Tesseract-OCR\tesseract.exe",
                @"C:\Program Files (x86)\Tesseract-OCR\tesseract.exe"
            };
            foreach (string c in candidates)
            {
                if (File.Exists(c)) return c;
            }
            // Fall back to PATH lookup
            return "tesseract.exe";
        }

        public static string GetTesseractLanguage()
        {
            try
            {
                string lang = ConfigurationManager.AppSettings["TesseractLanguage"];
                if (!string.IsNullOrWhiteSpace(lang)) return lang.Trim();
            }
            catch { }
            return "eng";
        }

        public static int GetTesseractPsm()
        {
            try
            {
                string psm = ConfigurationManager.AppSettings["TesseractPsm"];
                int v;
                if (int.TryParse(psm, out v) && v >= 0 && v <= 13) return v;
            }
            catch { }
            return 3; // Fully automatic page segmentation (optimal for structured multi-column lab reports)
        }

        public static int GetTesseractTimeoutMs()
        {
            try
            {
                string s = ConfigurationManager.AppSettings["TesseractTimeoutSeconds"];
                int v;
                if (int.TryParse(s, out v) && v >= 5 && v <= 300) return v * 1000;
            }
            catch { }
            return 60000;
        }

        public static bool IsAvailable(out string errorMessage)
        {
            errorMessage = null;
            try
            {
                string exe = GetTesseractExePath();
                if (!exe.EndsWith(".exe", StringComparison.OrdinalIgnoreCase) || exe == "tesseract.exe")
                {
                    // PATH-based: verify by running --version.
                    string v = RunTesseract(exe, "--version", null, 10000);
                    if (string.IsNullOrWhiteSpace(v))
                    {
                        errorMessage = "tesseract.exe was not found on PATH.";
                        return false;
                    }
                    return true;
                }
                if (!File.Exists(exe))
                {
                    errorMessage = "Tesseract-OCR not found at: " + exe + ". Install it from https://github.com/UB-Mannheim/tesseract/wiki";
                    return false;
                }
                return true;
            }
            catch (Exception ex)
            {
                errorMessage = "Tesseract check failed: " + ex.Message;
                return false;
            }
        }

        /// <summary>
        /// Run OCR on an image file (jpg/png/tiff/bmp/pdf).
        /// Employs adaptive multi-pass OCR (PSM 3 default, with PSM 4 / PSM 6 fallback)
        /// and smart image pre-scaling for small or low-contrast mobile camera photos.
        /// </summary>
        public static string ExtractText(string filePath)
        {
            if (string.IsNullOrWhiteSpace(filePath))
                throw new ArgumentException("File path is empty.", "filePath");
            if (!File.Exists(filePath))
                throw new FileNotFoundException("Scan file not found.", filePath);

            string ext = Path.GetExtension(filePath).ToLowerInvariant();
            string[] okImage = new string[] { ".jpg", ".jpeg", ".png", ".tif", ".tiff", ".bmp", ".gif" };
            bool isImage = Array.IndexOf(okImage, ext) >= 0;
            bool isPdf = ext == ".pdf";
            if (!isImage && !isPdf)
                throw new InvalidOperationException("OCR supports JPG, PNG, TIF, BMP and PDF files only.");

            if (isPdf)
            {
                string pdfText = ExtractTextFromPdf(filePath);
                if (string.IsNullOrWhiteSpace(pdfText))
                    throw new InvalidOperationException("No text could be read from this PDF. Tesseract cannot OCR scanned/image-only PDFs directly—please upload it as JPG or PNG (or use a text-based PDF).");
                return pdfText;
            }

            string exe = GetTesseractExePath();
            string lang = GetTesseractLanguage();
            int psm = GetTesseractPsm();
            int timeoutMs = GetTesseractTimeoutMs();

            string workingFilePath = filePath;
            string tempPreprocessed = null;

            // Optional image preprocessing for small/phone-captured images to dramatically improve OCR accuracy
            if (isImage)
            {
                try
                {
                    tempPreprocessed = PreprocessImageIfHelpful(filePath);
                    if (!string.IsNullOrEmpty(tempPreprocessed) && File.Exists(tempPreprocessed))
                    {
                        workingFilePath = tempPreprocessed;
                    }
                }
                catch
                {
                    workingFilePath = filePath;
                }
            }

            try
            {
                // Pass 1: Primary PSM run
                string args = "\"" + workingFilePath + "\" stdout --psm " + psm + " -l " + lang;
                string output = RunTesseract(exe, args, Path.GetDirectoryName(workingFilePath), timeoutMs);

                // Pass 2: If primary pass produced sparse results (< 80 chars), try PSM 4 (single column variable) or PSM 6
                if (string.IsNullOrWhiteSpace(output) || output.Trim().Length < 80)
                {
                    int fallbackPsm = (psm == 3) ? 4 : (psm == 4 ? 6 : 3);
                    try
                    {
                        string fallbackArgs = "\"" + workingFilePath + "\" stdout --psm " + fallbackPsm + " -l " + lang;
                        string fallbackOut = RunTesseract(exe, fallbackArgs, Path.GetDirectoryName(workingFilePath), timeoutMs);
                        if (!string.IsNullOrWhiteSpace(fallbackOut) && (output == null || fallbackOut.Length > output.Length))
                        {
                            output = fallbackOut;
                        }
                    }
                    catch { }
                }

                return output ?? string.Empty;
            }
            finally
            {
                // Clean up temporary preprocessed file if created
                if (!string.IsNullOrEmpty(tempPreprocessed) && File.Exists(tempPreprocessed))
                {
                    try { File.Delete(tempPreprocessed); } catch { }
                }
            }
        }

        /// <summary>
        /// Pure-.NET extractor for text-based PDFs (handles uncompressed and FlateDecode content streams
        /// without external libraries or APIs). Returns empty string for scanned image-only PDFs.
        /// </summary>
        private static string ExtractTextFromPdf(string pdfPath)
        {
            byte[] bytes = File.ReadAllBytes(pdfPath);
            string latin1 = Encoding.GetEncoding("ISO-8859-1").GetString(bytes);
            StringBuilder extracted = new StringBuilder();

            MatchCollection streamMatches = Regex.Matches(latin1, @"stream\r?\n(.*?)\r?\nendstream", RegexOptions.Singleline);
            foreach (Match m in streamMatches)
            {
                int startIdx = m.Groups[1].Index;
                int length = m.Groups[1].Length;
                if (length <= 0) continue;

                string headerWindow = latin1.Substring(Math.Max(0, m.Index - 200), Math.Min(200, m.Index));
                bool isFlate = headerWindow.IndexOf("/FlateDecode", StringComparison.OrdinalIgnoreCase) >= 0;

                string contentText = null;
                if (isFlate)
                {
                    contentText = TryDecompressPdfStream(bytes, startIdx, length);
                }
                else
                {
                    contentText = m.Groups[1].Value;
                }

                if (!string.IsNullOrEmpty(contentText))
                {
                    ExtractPdfTextOperators(contentText, extracted);
                }
            }

            if (extracted.Length == 0)
            {
                // Fallback for simple uncompressed PDFs without strict newline delimiters
                ExtractPdfTextOperators(latin1, extracted);
            }

            return extracted.ToString().Trim();
        }

        private static string TryDecompressPdfStream(byte[] pdfBytes, int offset, int length)
        {
            try
            {
                if (offset + length > pdfBytes.Length || length < 2) return null;
                // zlib header is 2 bytes (CMF/FLG) followed by raw deflate stream
                int deflateOffset = (pdfBytes[offset] == 0x78) ? offset + 2 : offset;
                int deflateLen = length - (deflateOffset - offset);
                if (deflateLen <= 0) return null;

                using (var ms = new MemoryStream(pdfBytes, deflateOffset, deflateLen))
                using (var ds = new DeflateStream(ms, CompressionMode.Decompress))
                using (var outMs = new MemoryStream())
                {
                    ds.CopyTo(outMs);
                    return Encoding.GetEncoding("ISO-8859-1").GetString(outMs.ToArray());
                }
            }
            catch
            {
                return null;
            }
        }

        private static void ExtractPdfTextOperators(string streamContent, StringBuilder sb)
        {
            if (string.IsNullOrEmpty(streamContent)) return;

            MatchCollection btBlocks = Regex.Matches(streamContent, @"\bBT\b(.*?)\bET\b", RegexOptions.Singleline);
            foreach (Match bt in btBlocks)
            {
                string block = bt.Groups[1].Value;
                StringBuilder line = new StringBuilder();

                MatchCollection tokens = Regex.Matches(block, @"\(((?:\\.|[^\\()])*)\)\s*Tj|\[(.*?)\]\s*TJ|\bT[dDm]\b|\bT\*|(?<=[\s\]\)])T\*", RegexOptions.Singleline);
                foreach (Match tk in tokens)
                {
                    if (tk.Groups[1].Success)
                    {
                        line.Append(UnescapePdfLiteral(tk.Groups[1].Value));
                    }
                    else if (tk.Groups[2].Success)
                    {
                        MatchCollection parts = Regex.Matches(tk.Groups[2].Value, @"\(((?:\\.|[^\\()])*)\)");
                        foreach (Match p in parts)
                        {
                            line.Append(UnescapePdfLiteral(p.Groups[1].Value));
                        }
                    }
                    else
                    {
                        if (line.Length > 0 && line[line.Length - 1] != '\n')
                        {
                            line.AppendLine();
                        }
                    }
                }

                string blockText = line.ToString().Trim();
                if (!string.IsNullOrWhiteSpace(blockText))
                {
                    sb.AppendLine(blockText);
                }
            }
        }

        private static string UnescapePdfLiteral(string raw)
        {
            if (string.IsNullOrEmpty(raw)) return string.Empty;
            StringBuilder res = new StringBuilder(raw.Length);
            for (int i = 0; i < raw.Length; i++)
            {
                char c = raw[i];
                if (c == '\\' && i + 1 < raw.Length)
                {
                    char next = raw[++i];
                    switch (next)
                    {
                        case 'n': res.Append('\n'); break;
                        case 'r': res.Append('\r'); break;
                        case 't': res.Append('\t'); break;
                        case 'b': res.Append('\b'); break;
                        case 'f': res.Append('\f'); break;
                        case '(': res.Append('('); break;
                        case ')': res.Append(')'); break;
                        case '\\': res.Append('\\'); break;
                        default:
                            if (next >= '0' && next <= '7')
                            {
                                string oct = next.ToString();
                                if (i + 1 < raw.Length && raw[i + 1] >= '0' && raw[i + 1] <= '7') oct += raw[++i];
                                if (i + 1 < raw.Length && raw[i + 1] >= '0' && raw[i + 1] <= '7') oct += raw[++i];
                                res.Append((char)Convert.ToInt32(oct, 8));
                            }
                            else
                            {
                                res.Append(next);
                            }
                            break;
                    }
                }
                else
                {
                    res.Append(c);
                }
            }
            return res.ToString();
        }

        /// <summary>
        /// Upscales low-resolution images and normalizes DPI to 300 to help Tesseract read small table fonts.
        /// </summary>
        private static string PreprocessImageIfHelpful(string sourcePath)
        {
            try
            {
                using (Image img = Image.FromFile(sourcePath))
                {
                    if (img.Width >= 1600 && img.Height >= 1600)
                        return null;

                    float scale = 1.0f;
                    if (img.Width < 1200 || img.Height < 1200)
                    {
                        scale = Math.Max(1200f / img.Width, 1200f / img.Height);
                        if (scale > 2.5f) scale = 2.5f;
                    }

                    if (scale <= 1.05f) return null;

                    int newW = (int)(img.Width * scale);
                    int newH = (int)(img.Height * scale);

                    Bitmap bmp = new Bitmap(newW, newH, PixelFormat.Format24bppRgb);
                    bmp.SetResolution(300, 300);
                    using (Graphics g = Graphics.FromImage(bmp))
                    {
                        g.InterpolationMode = InterpolationMode.HighQualityBicubic;
                        g.SmoothingMode = SmoothingMode.HighQuality;
                        g.PixelOffsetMode = PixelOffsetMode.HighQuality;
                        g.Clear(Color.White);
                        g.DrawImage(img, new Rectangle(0, 0, newW, newH));
                    }

                    string tempPath = Path.Combine(Path.GetTempPath(), "med_ocr_prep_" + Guid.NewGuid().ToString("N") + ".png");
                    bmp.Save(tempPath, ImageFormat.Png);
                    bmp.Dispose();
                    return tempPath;
                }
            }
            catch
            {
                return null;
            }
        }

        private static string RunTesseract(string exePath, string arguments, string workingDir, int timeoutMs)
        {
            ProcessStartInfo psi = new ProcessStartInfo();
            psi.FileName = exePath;
            psi.Arguments = arguments;
            psi.UseShellExecute = false;
            psi.RedirectStandardOutput = true;
            psi.RedirectStandardError = true;
            psi.CreateNoWindow = true;
            psi.StandardOutputEncoding = Encoding.UTF8;
            psi.StandardErrorEncoding = Encoding.UTF8;
            if (!string.IsNullOrWhiteSpace(workingDir) && Directory.Exists(workingDir))
                psi.WorkingDirectory = workingDir;

            using (Process p = new Process())
            {
                p.StartInfo = psi;
                StringBuilder stdout = new StringBuilder();
                StringBuilder stderr = new StringBuilder();
                p.OutputDataReceived += delegate (object s, DataReceivedEventArgs e) { if (e.Data != null) stdout.AppendLine(e.Data); };
                p.ErrorDataReceived += delegate (object s, DataReceivedEventArgs e) { if (e.Data != null) stderr.AppendLine(e.Data); };

                try
                {
                    if (!p.Start())
                        throw new InvalidOperationException("Could not start tesseract.exe. Verify Tesseract-OCR is installed and the app pool identity can execute it.");
                }
                catch (System.ComponentModel.Win32Exception ex)
                {
                    throw new InvalidOperationException("Could not start tesseract.exe (" + exePath + "). Install Tesseract-OCR on the server and set Web.config appSetting 'TesseractExePath'. Details: " + ex.Message);
                }

                p.BeginOutputReadLine();
                p.BeginErrorReadLine();

                bool exited = p.WaitForExit(timeoutMs);
                if (!exited)
                {
                    try { p.Kill(); } catch { }
                    throw new TimeoutException("OCR timed out after " + (timeoutMs / 1000) + " seconds. Try a smaller / clearer image.");
                }
                // Ensure async readers drained.
                p.WaitForExit();

                if (p.ExitCode != 0)
                {
                    string err = stderr.ToString().Trim();
                    if (string.IsNullOrWhiteSpace(err)) err = "Tesseract exited with code " + p.ExitCode + ".";
                    throw new InvalidOperationException("OCR failed: " + Truncate(err, 500));
                }
                return stdout.ToString();
            }
        }

        /// <summary>Normalise whitespace, fix common OCR numeric anomalies, and cap length.</summary>
        public static string CleanText(string raw, int maxLength)
        {
            if (string.IsNullOrWhiteSpace(raw)) return string.Empty;
            string t = Regex.Replace(raw.Trim(), @"[ \t]+", " ");
            t = Regex.Replace(t, @"(\r?\n\s*){3,}", "\n\n");
            if (t.Length > maxLength) t = t.Substring(0, maxLength) + "\n…(truncated)";
            return t;
        }

        public static string CleanText(string raw)
        {
            return CleanText(raw, 5000);
        }

        public static string Truncate(string value, int maxLength)
        {
            if (string.IsNullOrEmpty(value) || value.Length <= maxLength) return value;
            return value.Substring(0, maxLength) + "…";
        }

        /// <summary>
        /// Heuristic for MedicineScan: pick likely medicine-name lines.
        /// </summary>
        public static List<string> ExtractMedicineCandidates(string ocrText, int maxCandidates)
        {
            List<string> result = new List<string>();
            if (string.IsNullOrWhiteSpace(ocrText)) return result;

            string[] noise = new string[] { "mg", "ml", "tablet", "capsule", "syrup", "dosage", "expiry", "batch", "mfg", "exp", "mrp", "rs.", "price", "directions", "warning", "keep out", "storage" };
            string[] lines = ocrText.Split(new char[] { '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries);
            foreach (string raw in lines)
            {
                string line = Regex.Replace(raw.Trim(), @"[^A-Za-z0-9 \-\(\)\/\.\+]", "").Trim();
                if (line.Length < 3 || line.Length > 50) continue;
                if (!Regex.IsMatch(line, "[A-Za-z]")) continue;
                if (Regex.IsMatch(line, @"^\d[\d\s\.,/\-]*$")) continue;
                string lower = line.ToLowerInvariant();
                bool isNoise = false;
                foreach (string n in noise)
                {
                    if (lower == n || lower.StartsWith(n + " ") || lower.StartsWith(n + ":")) { isNoise = true; break; }
                }
                if (isNoise) continue;
                if (!result.Contains(line)) result.Add(line);
                if (result.Count >= maxCandidates) break;
            }
            return result;
        }

        public static List<string> ExtractMedicineCandidates(string ocrText)
        {
            return ExtractMedicineCandidates(ocrText, 5);
        }

        /// <summary>
        /// Extract high-level hospital / laboratory / patient metadata from medical report headers.
        /// </summary>
        public static ReportMetadata ExtractReportMetadata(string ocrText)
        {
            ReportMetadata meta = new ReportMetadata();
            if (string.IsNullOrWhiteSpace(ocrText)) return meta;

            string[] lines = ocrText.Split(new char[] { '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries);

            // 1. Patient Name
            Match pm = Regex.Match(ocrText, @"(?:Patient(?:\s+Name)?|Pt\.?\s*Name)\s*[:\-]?\s*(?:(?:Mrs?|Ms|Miss|Master|Dr)\.?\s+)?([A-Za-z\s\.]{3,40})(?:\r?\n|Date|Age|SID|ID|Ref|Gender|Sex|\||$)", RegexOptions.IgnoreCase);
            if (pm.Success)
            {
                string p = pm.Groups[1].Value.Trim(' ', '\t', '-', ':', '.', ';', ',');
                p = Regex.Replace(p, @"(?i)\b(Agel?|Gender|Sex|Registered|Date|SID|ID|Ref|Dr)\b.*$", "").Trim();
                p = Regex.Replace(p, @"\.{2,}", ".");
                if (p.Length >= 3 && !Regex.IsMatch(p.ToLowerInvariant(), @"^(name|details|id|test|report)$"))
                {
                    Match titleM = Regex.Match(pm.Value, @"(?i)\b(Mrs?|Ms|Miss|Dr)\b");
                    if (titleM.Success)
                    {
                        string titleClean = CultureInfo.InvariantCulture.TextInfo.ToTitleCase(titleM.Value.ToLowerInvariant()) + ".";
                        if (!p.StartsWith(titleClean, StringComparison.OrdinalIgnoreCase))
                        {
                            p = titleClean + " " + p;
                        }
                    }
                    meta.PatientName = CultureInfo.InvariantCulture.TextInfo.ToTitleCase(p.ToLowerInvariant());
                }
            }

            // 2. Age / Gender
            Match am = Regex.Match(ocrText, @"(?:Age\s*[\/\\]?\s*(?:Gender|Sex)?|Gender|Sex)\s*[:\-]?\s*([0-9]{1,3}\s*(?:Y(?:ears?|rs?)?|M(?:onths?)?)?\s*[\/\\|\-]?\s*(?:[MF]|Male|Female)?)", RegexOptions.IgnoreCase);
            if (am.Success)
            {
                string ag = am.Groups[1].Value.Trim();
                ag = Regex.Replace(ag, @"(?i)\bRegistered\b.*$", "").Trim();
                meta.AgeGender = ag.ToUpperInvariant();
            }

            // 3. Referring Doctor
            Match dm = Regex.Match(ocrText, @"(?:Ref(?:\.|erred)?\s*(?:By|To)?|Dr\.|Doctor)\s*[:\-]?\s*(?:Dr\.?\s*)?([A-Za-z\s\.]{3,35})", RegexOptions.IgnoreCase);
            if (dm.Success)
            {
                string doc = dm.Groups[1].Value.Trim(' ', '\t', '-', ':', '.', ';', ',');
                doc = Regex.Replace(doc, @"(?i)\b(Date|Patient|SID|ID|Reg|Sample|Hospital|Clinic)\b.*$", "").Trim();
                doc = Regex.Replace(doc, @"\s+[O0]\s*$", "").Trim(); // Clean up trailing scanner noise character
                if (doc.Length >= 3 && !Regex.IsMatch(doc.ToLowerInvariant(), @"^(doctor|ref|by|physician)$"))
                {
                    meta.ReferringDoctor = "Dr. " + CultureInfo.InvariantCulture.TextInfo.ToTitleCase(doc.ToLowerInvariant());
                }
            }

            // 4. Diagnostic Center / Hospital Name (scan top 12 lines)
            int checkLines = Math.Min(lines.Length, 12);
            for (int i = 0; i < checkLines; i++)
            {
                string l = lines[i].Trim(' ', '\t', '\'', '"', '*', '-');
                if (Regex.IsMatch(l, @"(?i)\b(MedQuv?uest|Metropolis|Thyrocare|Dr\.?\s*Lal|Apollo)\b"))
                {
                    string brand = Regex.Replace(l, @"(?i)MedQuvuest", "MedQuest");
                    brand = Regex.Replace(brand, @"(?i)^[a-z\W]\s*", "");
                    if (i + 1 < checkLines && Regex.IsMatch(lines[i + 1], @"(?i)\bDiagnostics?\b"))
                    {
                        brand = brand + " Diagnostics";
                    }
                    meta.LabName = CultureInfo.InvariantCulture.TextInfo.ToTitleCase(brand.ToLowerInvariant());
                    break;
                }
                else if (Regex.IsMatch(l, @"(?i)\b(Diagnostics?|Pathology|Laboratory|Laboratories|Hospital|Clinic|Healthcare)\b")
                    && !Regex.IsMatch(l, @"(?i)\b(Patient|Result|Test|Reference|Date|Ref\.By|Checked)\b")
                    && l.Length >= 5 && l.Length <= 45)
                {
                    meta.LabName = CultureInfo.InvariantCulture.TextInfo.ToTitleCase(l.ToLowerInvariant());
                    break;
                }
            }

            // 5. Report / Registration Date
            Match datem = Regex.Match(ocrText, @"(?:Date|Registered(?:\s*Date)?|Collected|Reported|Sample\s*Date)\s*[:\-]?\s*([0-9]{1,4}[\-/\.][0-9]{1,2}[\-/\.][0-9]{2,4}(?:\s*(?:\/|\s+)?\s*[0-9]{1,2}:[0-9]{2}(?:\s*[AP]M)?)?)", RegexOptions.IgnoreCase);
            if (datem.Success)
            {
                meta.ReportDate = datem.Groups[1].Value.Trim();
            }

            // 6. Department / Category
            Match depm = Regex.Match(ocrText, @"(?i)\b(SEROLOGY|BIOCHEMISTRY|HEMATOLOGY|HAEMATOLOGY|CLINICAL PATHOLOGY|IMMUNOLOGY|MICROBIOLOGY|ENDOCRINOLOGY|HISTOPATHOLOGY)\b");
            if (depm.Success)
            {
                meta.Department = CultureInfo.InvariantCulture.TextInfo.ToTitleCase(depm.Value.ToLowerInvariant());
            }

            return meta;
        }

        private class ClinicalTargetDef
        {
            public string StandardName;
            public string Category;
            public string[] Keywords;
            public string DefaultUnit;
            public string DefaultRange;
            public bool AllowQualitative;
        }

        private static readonly List<ClinicalTargetDef> KnownCatalog = new List<ClinicalTargetDef>
        {
            // Infection & Inflammation (Serology)
            new ClinicalTargetDef { StandardName = "C-Reactive Protein (CRP)", Category = "Infection & Inflammation (Serology)", Keywords = new string[] { "c-reactive protein", "c reactive protein", "crp", "hs-crp", "hscrp" }, DefaultUnit = "mg/L", DefaultRange = "< 6.00 mg/L", AllowQualitative = true },
            new ClinicalTargetDef { StandardName = "Rheumatoid Factor (RA)", Category = "Infection & Inflammation (Serology)", Keywords = new string[] { "rheumatoid factor", "ra factor", "rf factor" }, DefaultUnit = "IU/mL", DefaultRange = "< 14.0 IU/mL", AllowQualitative = true },
            new ClinicalTargetDef { StandardName = "Widal Test (Typhoid)", Category = "Infection & Inflammation (Serology)", Keywords = new string[] { "widal", "typhoid" }, DefaultUnit = "Titre", DefaultRange = "Negative", AllowQualitative = true },

            // Complete Blood Count (CBC)
            new ClinicalTargetDef { StandardName = "Hemoglobin (Hb)", Category = "Complete Blood Count", Keywords = new string[] { "hemoglobin", "haemoglobin", "hb", "hgb" }, DefaultUnit = "g/dL", DefaultRange = "13.0 - 17.0 g/dL" },
            new ClinicalTargetDef { StandardName = "Total WBC Count (TLC)", Category = "Complete Blood Count", Keywords = new string[] { "total wbc", "wbc count", "leucocyte count", "leukocyte count", "tlc", "white blood", "wbc" }, DefaultUnit = "10^3/uL", DefaultRange = "4.0 - 11.0 10^3/uL" },
            new ClinicalTargetDef { StandardName = "Total RBC Count", Category = "Complete Blood Count", Keywords = new string[] { "total rbc", "rbc count", "erythrocyte count", "red blood", "rbc" }, DefaultUnit = "10^6/uL", DefaultRange = "4.5 - 5.5 10^6/uL" },
            new ClinicalTargetDef { StandardName = "Platelet Count", Category = "Complete Blood Count", Keywords = new string[] { "platelet count", "platelets", "thrombocyte", "platelet" }, DefaultUnit = "10^3/uL", DefaultRange = "150 - 410 10^3/uL" },
            new ClinicalTargetDef { StandardName = "ESR (Sedimentation Rate)", Category = "Complete Blood Count", Keywords = new string[] { "esr", "erythrocyte sedimentation" }, DefaultUnit = "mm/hr", DefaultRange = "< 20 mm/hr" },
            new ClinicalTargetDef { StandardName = "Hematocrit (PCV)", Category = "Complete Blood Count", Keywords = new string[] { "hematocrit", "haematocrit", "pcv", "hct" }, DefaultUnit = "%", DefaultRange = "40.0 - 50.0 %" },
            new ClinicalTargetDef { StandardName = "MCV", Category = "Complete Blood Count", Keywords = new string[] { "mcv", "mean corpuscular volume" }, DefaultUnit = "fL", DefaultRange = "80 - 100 fL" },
            new ClinicalTargetDef { StandardName = "MCH", Category = "Complete Blood Count", Keywords = new string[] { "mch", "mean corpuscular hemoglobin" }, DefaultUnit = "pg", DefaultRange = "27 - 33 pg" },
            new ClinicalTargetDef { StandardName = "MCHC", Category = "Complete Blood Count", Keywords = new string[] { "mchc" }, DefaultUnit = "g/dL", DefaultRange = "32 - 36 g/dL" },
            new ClinicalTargetDef { StandardName = "RDW (Red Cell Distribution)", Category = "Complete Blood Count", Keywords = new string[] { "rdw", "rdw-cv", "red cell distribution" }, DefaultUnit = "%", DefaultRange = "11.5 - 14.5 %" },
            new ClinicalTargetDef { StandardName = "Neutrophils", Category = "Complete Blood Count", Keywords = new string[] { "neutrophils", "polymorphs" }, DefaultUnit = "%", DefaultRange = "40 - 70 %" },
            new ClinicalTargetDef { StandardName = "Lymphocytes", Category = "Complete Blood Count", Keywords = new string[] { "lymphocytes" }, DefaultUnit = "%", DefaultRange = "20 - 40 %" },
            new ClinicalTargetDef { StandardName = "Eosinophils", Category = "Complete Blood Count", Keywords = new string[] { "eosinophils" }, DefaultUnit = "%", DefaultRange = "1 - 6 %" },
            new ClinicalTargetDef { StandardName = "Monocytes", Category = "Complete Blood Count", Keywords = new string[] { "monocytes" }, DefaultUnit = "%", DefaultRange = "2 - 8 %" },
            new ClinicalTargetDef { StandardName = "Basophils", Category = "Complete Blood Count", Keywords = new string[] { "basophils" }, DefaultUnit = "%", DefaultRange = "0 - 1 %" },

            // Metabolic & Diabetes
            new ClinicalTargetDef { StandardName = "Fasting Blood Glucose", Category = "Metabolic & Diabetes", Keywords = new string[] { "fasting blood glucose", "fasting glucose", "fasting blood sugar", "fbs" }, DefaultUnit = "mg/dL", DefaultRange = "70 - 100 mg/dL" },
            new ClinicalTargetDef { StandardName = "Post Prandial Glucose", Category = "Metabolic & Diabetes", Keywords = new string[] { "post prandial", "ppbs", "glucose pp", "pp blood sugar" }, DefaultUnit = "mg/dL", DefaultRange = "70 - 140 mg/dL" },
            new ClinicalTargetDef { StandardName = "Random Blood Sugar", Category = "Metabolic & Diabetes", Keywords = new string[] { "random blood sugar", "rbs", "random glucose", "blood glucose", "glucose" }, DefaultUnit = "mg/dL", DefaultRange = "70 - 140 mg/dL" },
            new ClinicalTargetDef { StandardName = "HbA1c (Glycated Hb)", Category = "Metabolic & Diabetes", Keywords = new string[] { "hba1c", "glycated hemoglobin", "glycosylated" }, DefaultUnit = "%", DefaultRange = "< 5.7 %" },
            new ClinicalTargetDef { StandardName = "Average Blood Glucose", Category = "Metabolic & Diabetes", Keywords = new string[] { "average blood glucose", "eag" }, DefaultUnit = "mg/dL", DefaultRange = "70 - 120 mg/dL" },

            // Kidney Function (KFT / RFT)
            new ClinicalTargetDef { StandardName = "Serum Creatinine", Category = "Kidney Function (KFT)", Keywords = new string[] { "creatinine", "serum creatinine" }, DefaultUnit = "mg/dL", DefaultRange = "0.6 - 1.3 mg/dL" },
            new ClinicalTargetDef { StandardName = "Blood Urea", Category = "Kidney Function (KFT)", Keywords = new string[] { "blood urea", "urea" }, DefaultUnit = "mg/dL", DefaultRange = "17 - 43 mg/dL" },
            new ClinicalTargetDef { StandardName = "Blood Urea Nitrogen (BUN)", Category = "Kidney Function (KFT)", Keywords = new string[] { "bun", "urea nitrogen" }, DefaultUnit = "mg/dL", DefaultRange = "7 - 20 mg/dL" },
            new ClinicalTargetDef { StandardName = "Serum Uric Acid", Category = "Kidney Function (KFT)", Keywords = new string[] { "uric acid", "serum uric acid" }, DefaultUnit = "mg/dL", DefaultRange = "3.5 - 7.2 mg/dL" },
            new ClinicalTargetDef { StandardName = "eGFR (Filtration Rate)", Category = "Kidney Function (KFT)", Keywords = new string[] { "egfr", "gfr", "glomerular filtration" }, DefaultUnit = "mL/min/1.73m2", DefaultRange = "> 90 mL/min/1.73m2" },

            // Liver Function (LFT)
            new ClinicalTargetDef { StandardName = "SGPT / ALT", Category = "Liver Function (LFT)", Keywords = new string[] { "sgpt", "alt", "alanine aminotransferase" }, DefaultUnit = "U/L", DefaultRange = "< 41 U/L" },
            new ClinicalTargetDef { StandardName = "SGOT / AST", Category = "Liver Function (LFT)", Keywords = new string[] { "sgot", "ast", "aspartate aminotransferase" }, DefaultUnit = "U/L", DefaultRange = "< 40 U/L" },
            new ClinicalTargetDef { StandardName = "Total Bilirubin", Category = "Liver Function (LFT)", Keywords = new string[] { "total bilirubin", "serum bilirubin", "bilirubin total", "bilirubin" }, DefaultUnit = "mg/dL", DefaultRange = "0.2 - 1.2 mg/dL" },
            new ClinicalTargetDef { StandardName = "Direct Bilirubin", Category = "Liver Function (LFT)", Keywords = new string[] { "direct bilirubin", "conjugated bilirubin" }, DefaultUnit = "mg/dL", DefaultRange = "< 0.3 mg/dL" },
            new ClinicalTargetDef { StandardName = "Alkaline Phosphatase (ALP)", Category = "Liver Function (LFT)", Keywords = new string[] { "alkaline phosphatase", "alp", "alk phos" }, DefaultUnit = "U/L", DefaultRange = "30 - 120 U/L" },
            new ClinicalTargetDef { StandardName = "Total Protein", Category = "Liver Function (LFT)", Keywords = new string[] { "total protein", "protein total" }, DefaultUnit = "g/dL", DefaultRange = "6.0 - 8.3 g/dL" },
            new ClinicalTargetDef { StandardName = "Serum Albumin", Category = "Liver Function (LFT)", Keywords = new string[] { "serum albumin", "albumin" }, DefaultUnit = "g/dL", DefaultRange = "3.5 - 5.5 g/dL" },
            new ClinicalTargetDef { StandardName = "Serum Globulin", Category = "Liver Function (LFT)", Keywords = new string[] { "serum globulin", "globulin" }, DefaultUnit = "g/dL", DefaultRange = "2.0 - 3.5 g/dL" },
            new ClinicalTargetDef { StandardName = "A/G Ratio", Category = "Liver Function (LFT)", Keywords = new string[] { "a/g ratio", "ag ratio", "albumin/globulin" }, DefaultUnit = "Ratio", DefaultRange = "1.2 - 2.2" },
            new ClinicalTargetDef { StandardName = "Gamma GT (GGT)", Category = "Liver Function (LFT)", Keywords = new string[] { "gamma gt", "ggt", "gamma-glutamyl" }, DefaultUnit = "U/L", DefaultRange = "9 - 48 U/L" },

            // Lipid Profile (Heart & Cardiovascular)
            new ClinicalTargetDef { StandardName = "Total Cholesterol", Category = "Lipid Profile", Keywords = new string[] { "total cholesterol", "serum cholesterol", "cholesterol" }, DefaultUnit = "mg/dL", DefaultRange = "< 200 mg/dL" },
            new ClinicalTargetDef { StandardName = "Triglycerides", Category = "Lipid Profile", Keywords = new string[] { "triglycerides", "triglyceride" }, DefaultUnit = "mg/dL", DefaultRange = "< 150 mg/dL" },
            new ClinicalTargetDef { StandardName = "HDL Cholesterol ('Good')", Category = "Lipid Profile", Keywords = new string[] { "hdl cholesterol", "hdl" }, DefaultUnit = "mg/dL", DefaultRange = ">= 40 mg/dL" },
            new ClinicalTargetDef { StandardName = "LDL Cholesterol ('Bad')", Category = "Lipid Profile", Keywords = new string[] { "ldl cholesterol", "ldl" }, DefaultUnit = "mg/dL", DefaultRange = "< 100 mg/dL" },
            new ClinicalTargetDef { StandardName = "VLDL Cholesterol", Category = "Lipid Profile", Keywords = new string[] { "vldl cholesterol", "vldl" }, DefaultUnit = "mg/dL", DefaultRange = "10 - 30 mg/dL" },
            new ClinicalTargetDef { StandardName = "Total / HDL Ratio", Category = "Lipid Profile", Keywords = new string[] { "total / hdl", "tc/hdl", "chol/hdl" }, DefaultUnit = "Ratio", DefaultRange = "< 5.0" },

            // Thyroid Profile
            new ClinicalTargetDef { StandardName = "TSH (Thyroid)", Category = "Hormones & Thyroid", Keywords = new string[] { "tsh", "thyroid stimulating" }, DefaultUnit = "mIU/L", DefaultRange = "0.4 - 4.0 mIU/L" },
            new ClinicalTargetDef { StandardName = "Total T3", Category = "Hormones & Thyroid", Keywords = new string[] { "total t3", "triiodothyronine" }, DefaultUnit = "ng/mL", DefaultRange = "0.8 - 2.0 ng/mL" },
            new ClinicalTargetDef { StandardName = "Total T4", Category = "Hormones & Thyroid", Keywords = new string[] { "total t4", "thyroxine" }, DefaultUnit = "ug/dL", DefaultRange = "4.8 - 12.0 ug/dL" },
            new ClinicalTargetDef { StandardName = "Free T3 (FT3)", Category = "Hormones & Thyroid", Keywords = new string[] { "free t3", "ft3" }, DefaultUnit = "pg/mL", DefaultRange = "2.0 - 4.4 pg/mL" },
            new ClinicalTargetDef { StandardName = "Free T4 (FT4)", Category = "Hormones & Thyroid", Keywords = new string[] { "free t4", "ft4" }, DefaultUnit = "ng/dL", DefaultRange = "0.93 - 1.7 ng/dL" },

            // Electrolytes & Minerals
            new ClinicalTargetDef { StandardName = "Serum Potassium", Category = "Electrolytes", Keywords = new string[] { "potassium", "serum potassium" }, DefaultUnit = "mEq/L", DefaultRange = "3.5 - 5.1 mEq/L" },
            new ClinicalTargetDef { StandardName = "Serum Sodium", Category = "Electrolytes", Keywords = new string[] { "sodium", "serum sodium" }, DefaultUnit = "mEq/L", DefaultRange = "136 - 145 mEq/L" },
            new ClinicalTargetDef { StandardName = "Serum Chloride", Category = "Electrolytes", Keywords = new string[] { "chloride", "serum chloride" }, DefaultUnit = "mEq/L", DefaultRange = "98 - 107 mEq/L" },
            new ClinicalTargetDef { StandardName = "Serum Calcium", Category = "Minerals & Bone", Keywords = new string[] { "calcium", "serum calcium" }, DefaultUnit = "mg/dL", DefaultRange = "8.5 - 10.5 mg/dL" },
            new ClinicalTargetDef { StandardName = "Serum Phosphorus", Category = "Minerals & Bone", Keywords = new string[] { "phosphorus", "serum phosphorus", "phosphate" }, DefaultUnit = "mg/dL", DefaultRange = "2.5 - 4.5 mg/dL" },

            // Vitamins & Iron
            new ClinicalTargetDef { StandardName = "Vitamin D (25-OH)", Category = "Vitamins & Iron", Keywords = new string[] { "vitamin d", "vit d", "25-oh" }, DefaultUnit = "ng/mL", DefaultRange = "30 - 100 ng/mL" },
            new ClinicalTargetDef { StandardName = "Vitamin B12", Category = "Vitamins & Iron", Keywords = new string[] { "vitamin b12", "vit b12", "b12", "cyanocobalamin" }, DefaultUnit = "pg/mL", DefaultRange = "200 - 900 pg/mL" },
            new ClinicalTargetDef { StandardName = "Serum Ferritin", Category = "Vitamins & Iron", Keywords = new string[] { "ferritin", "serum ferritin" }, DefaultUnit = "ng/mL", DefaultRange = "15 - 300 ng/mL" },
            new ClinicalTargetDef { StandardName = "Serum Iron", Category = "Vitamins & Iron", Keywords = new string[] { "serum iron", "iron" }, DefaultUnit = "ug/dL", DefaultRange = "60 - 170 ug/dL" },

            // Urine Routine & Vitals
            new ClinicalTargetDef { StandardName = "Urine Albumin / Protein", Category = "Urine Routine", Keywords = new string[] { "urine albumin", "urine protein", "albumin (urine)" }, DefaultUnit = "", DefaultRange = "Nil", AllowQualitative = true },
            new ClinicalTargetDef { StandardName = "Urine Sugar / Glucose", Category = "Urine Routine", Keywords = new string[] { "urine sugar", "urine glucose" }, DefaultUnit = "", DefaultRange = "Nil", AllowQualitative = true },
            new ClinicalTargetDef { StandardName = "Blood Pressure (Systolic)", Category = "Vital Signs", Keywords = new string[] { "systolic bp", "systolic" }, DefaultUnit = "mmHg", DefaultRange = "90 - 120 mmHg" },
            new ClinicalTargetDef { StandardName = "Blood Pressure (Diastolic)", Category = "Vital Signs", Keywords = new string[] { "diastolic bp", "diastolic" }, DefaultUnit = "mmHg", DefaultRange = "60 - 80 mmHg" }
        };

        /// <summary>
        /// Comprehensive multi-pass clinical extractor.
        /// Pass 1: Targeted medical dictionary scan with multi-line lookahead.
        /// Pass 2: Contextual multi-line generic scanner for custom/unlisted hospital parameters.
        /// Automatically filters out hospital address/phone lines and fixes OCR artifacts.
        /// </summary>
        public static List<LabMetric> ExtractLabMetrics(string ocrText)
        {
            List<LabMetric> found = new List<LabMetric>();
            if (string.IsNullOrWhiteSpace(ocrText)) return found;

            string preprocessedOcr = FixOcrDecimalArtifacts(ocrText);
            string[] rawLines = preprocessedOcr.Split(new char[] { '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries);
            List<string> lines = new List<string>();
            foreach (string rl in rawLines)
            {
                string tr = rl.Trim();
                if (tr.Length > 0) lines.Add(tr);
            }

            HashSet<string> claimedKeys = new HashSet<string>(StringComparer.OrdinalIgnoreCase);

            // =====================================================================
            // Pass 1: Targeted Clinical Dictionary with Multi-line Lookahead
            // =====================================================================
            foreach (ClinicalTargetDef def in KnownCatalog)
            {
                string normKey = Regex.Replace(def.StandardName.ToLowerInvariant(), @"[^a-z]", "");
                if (claimedKeys.Contains(normKey)) continue;

                for (int i = 0; i < lines.Count; i++)
                {
                    string line = lines[i];
                    string lineLower = line.ToLowerInvariant();

                    bool matchedKw = false;
                    foreach (string kw in def.Keywords)
                    {
                        string kwPattern = @"\b" + Regex.Escape(kw) + @"\b";
                        if (Regex.IsMatch(lineLower, kwPattern, RegexOptions.IgnoreCase))
                        {
                            matchedKw = true;
                            break;
                        }
                    }

                    if (matchedKw)
                    {
                        LabMetric extracted = TryExtractMetricAround(lines, i, def);
                        if (extracted != null)
                        {
                            found.Add(extracted);
                            claimedKeys.Add(normKey);
                            break;
                        }
                    }
                }
            }

            // =====================================================================
            // Pass 2: Multi-line Generic Tabular Scanner (custom/unlisted test rows)
            // =====================================================================
            for (int i = 0; i < lines.Count; i++)
            {
                string line = lines[i];
                if (line.Length < 4 || line.Length > 100) continue;
                string lower = line.ToLowerInvariant();

                // Skip non-test headers, metadata, hospital addresses and phone numbers
                if (Regex.IsMatch(lower, @"(?i)(patient|hospital|doctor|report|specimen|sample|date|age|sex|gender|sid|page\s*\d|method|biological reference|authorized|checked by|end of|interpretation|clinical note)")) continue;
                if (Regex.IsMatch(lower, @"(?i)(plot\s*no|ground\s*floor|avenue|street|road|lane|building|colony|nagar|hyderabad|delhi|mumbai|bangalore|chennai|india|telangana|gachibowli|pin\s*code|pincode|phone|tel\b|mobile|contact|call|fax|email|website|www\.|http)")) continue;
                if (Regex.IsMatch(lower, @"(?i)^(test|parameter|investigation|result|units?|normal range)$")) continue;

                // Case A: Test Name and Value on the SAME line
                Match num = Regex.Match(line, @"(?:\b|:|=|\s)(\d{1,4}(?:,\d{3})*(?:\.\d+)?|\d+(?:\.\d+)?)\b");
                if (num.Success)
                {
                    if (num.Value.Length > 6) continue; // Skip phone numbers or barcode numbers
                    string nameCandidate = line.Substring(0, num.Index).Trim(' ', '\t', '-', ':', '.', ';', ',');
                    if (nameCandidate.Length >= 3 && nameCandidate.Length <= 45 && Regex.IsMatch(nameCandidate, @"[A-Za-z]{2,}"))
                    {
                        if (!Regex.IsMatch(nameCandidate.ToLowerInvariant(), @"^(result|value|observed|ref|test|parameter|method|date|page|plot|floor|gachibowt)$"))
                        {
                            string normKey = Regex.Replace(nameCandidate.ToLowerInvariant(), @"[^a-z]", "");
                            if (!claimedKeys.Contains(normKey))
                            {
                                string rest = line.Substring(num.Index + num.Length);
                                string unit = ExtractUnitFromSnippet(rest, "");
                                string range = ExtractRangeFromSnippet(rest, "");

                                // Must have a clinical unit or reference range to avoid capturing address lines
                                if (!string.IsNullOrEmpty(unit) || !string.IsNullOrEmpty(range))
                                {
                                    LabMetric m = BuildGenericMetric(nameCandidate, rest, num.Value);
                                    if (m != null)
                                    {
                                        found.Add(m);
                                        claimedKeys.Add(normKey);
                                        continue;
                                    }
                                }
                            }
                        }
                    }
                }

                // Case B: Test Name on line i, and Result on line i+1 (e.g. "RESULT 0.68 mg/L")
                if (i + 1 < lines.Count && Regex.IsMatch(line, @"^[A-Za-z\(\)\s\-\/]{3,50}$"))
                {
                    string nextLine = lines[i + 1];
                    Match nextNum = Regex.Match(nextLine, @"(?:\b|:|=|\s)(\d{1,4}(?:,\d{3})*(?:\.\d+)?|\d+(?:\.\d+)?)\b");
                    if (nextNum.Success && nextNum.Value.Length <= 6 && (Regex.IsMatch(nextLine, @"(?i)\b(result|observed|value)\b") || nextNum.Index < 8))
                    {
                        string normKey = Regex.Replace(line.ToLowerInvariant(), @"[^a-z]", "");
                        if (!claimedKeys.Contains(normKey))
                        {
                            string rest = nextLine.Substring(nextNum.Index + nextNum.Length);
                            string unit = ExtractUnitFromSnippet(rest, "");
                            string range = ExtractRangeFromSnippet(rest, "");
                            if (!string.IsNullOrEmpty(unit) || !string.IsNullOrEmpty(range))
                            {
                                LabMetric m = BuildGenericMetric(line, rest, nextNum.Value);
                                if (m != null)
                                {
                                    found.Add(m);
                                    claimedKeys.Add(normKey);
                                    i++;
                                    continue;
                                }
                            }
                        }
                    }
                }
            }

            return found;
        }

        private static LabMetric TryExtractMetricAround(List<string> lines, int startIndex, ClinicalTargetDef def)
        {
            int endIndex = Math.Min(startIndex + 8, lines.Count - 1);
            LabMetric qualitativeFallback = null;

            for (int j = startIndex; j <= endIndex; j++)
            {
                string line = lines[j];

                // If we reach another distinct investigation section, break
                if (j > startIndex && Regex.IsMatch(line, @"(?i)\b(Investigation|Test Name|Department|Profile)\b") && !line.ToLowerInvariant().Contains(def.Keywords[0]))
                {
                    break;
                }

                // 1. Check for numeric value on this line FIRST (e.g. "RESULT 0.68 nol. <6.00 mg/l NEGATIVE")
                Match num = Regex.Match(line, @"(?:\b|:|=|\s)(\d{1,4}(?:,\d{3})*(?:\.\d+)?|\d+(?:\.\d+)?)\b");
                if (num.Success)
                {
                    if (num.Value.Length > 6) continue;
                    if (Regex.IsMatch(line, @"(?i)\b(page|date|registered|collected|202\d|19\d\d)\b") && num.Value.Length == 4) continue;

                    string rest = line.Substring(num.Index + num.Length);

                    // Check for qualitative token on the same line
                    Match qm = Regex.Match(line, @"(?i)(?<![A-Za-z\-])\b(NEGATIVE|NON[\-\s]?REACTIVE|POSITIVE|NORMAL|NIL|TRACE|ABSENT|PRESENT|CLEAR)\b(?![A-Za-z\-])");

                    LabMetric m = new LabMetric();
                    m.Test = def.StandardName;
                    m.Value = num.Value.Replace(",", "");
                    m.QualitativeResult = qm.Success ? qm.Value.ToUpperInvariant() : "";
                    m.Unit = ExtractUnitFromSnippet(rest, def.DefaultUnit);
                    m.ReferenceRange = ExtractRangeFromSnippet(rest, def.DefaultRange);
                    m.Flag = ExtractFlagFromSnippet(rest);

                    return m;
                }

                // 2. Remember qualitative fallback if found on an earlier line
                if (def.AllowQualitative && qualitativeFallback == null)
                {
                    Match qm = Regex.Match(line, @"(?i)(?<![A-Za-z\-])\b(NEGATIVE|NON[\-\s]?REACTIVE|POSITIVE|NORMAL|NIL|TRACE|ABSENT|PRESENT|CLEAR)\b(?![A-Za-z\-])");
                    if (qm.Success)
                    {
                        qualitativeFallback = new LabMetric();
                        qualitativeFallback.Test = def.StandardName;
                        qualitativeFallback.Value = qm.Value.ToUpperInvariant();
                        qualitativeFallback.QualitativeResult = qm.Value.ToUpperInvariant();
                        qualitativeFallback.Unit = ExtractUnitFromSnippet(line, def.DefaultUnit);
                        qualitativeFallback.ReferenceRange = ExtractRangeFromSnippet(line, def.DefaultRange);
                        qualitativeFallback.Flag = (qm.Value.Equals("POSITIVE", StringComparison.OrdinalIgnoreCase)) ? "H" : "";
                    }
                }
            }

            return qualitativeFallback;
        }

        private static LabMetric BuildGenericMetric(string testName, string remainder, string numericVal)
        {
            string name = CultureInfo.InvariantCulture.TextInfo.ToTitleCase(testName.Trim().ToLowerInvariant());
            string val = numericVal.Replace(",", "");
            string unit = ExtractUnitFromSnippet(remainder, "");
            string range = ExtractRangeFromSnippet(remainder, "");
            string flag = ExtractFlagFromSnippet(remainder);

            LabMetric m = new LabMetric();
            m.Test = name;
            m.Value = val;
            m.Unit = unit;
            m.ReferenceRange = range;
            m.Flag = flag;
            return m;
        }

        private static string ExtractUnitFromSnippet(string s, string defaultUnit)
        {
            if (string.IsNullOrWhiteSpace(s)) return defaultUnit ?? "";
            
            Match m = Regex.Match(s, @"(?i)\b(mg/[dlL]|g/[dlL]|gm%|gm/dl|u/l|iu/l|miu/l|miu/ml|uiu/ml|ng/ml|pg/ml|%|10\^[36]/[uµ]l|cells/cu\.mm|/cumm|/cu\.mm|mm/hr|fl|pg|mmol/l|umol/l|meq/l|lakhs?/cumm|titre)\b");
            if (m.Success)
            {
                return NormalizeUnit(m.Value);
            }

            if (Regex.IsMatch(s, @"(?i)\b(magi|mag/l|mq/l|mq/dl|nol\.)\b"))
            {
                return !string.IsNullOrEmpty(defaultUnit) ? defaultUnit : "mg/L";
            }

            return defaultUnit ?? "";
        }

        private static string NormalizeUnit(string rawUnit)
        {
            if (string.IsNullOrWhiteSpace(rawUnit)) return "";
            string u = rawUnit.Trim().ToLowerInvariant();
            if (u == "mg/l") return "mg/L";
            if (u == "mg/dl") return "mg/dL";
            if (u == "g/dl" || u == "gm/dl" || u == "gm%") return "g/dL";
            if (u == "u/l" || u == "iu/l") return "U/L";
            if (u == "miu/l" || u == "uiu/ml" || u == "miu/ml") return "mIU/L";
            if (u == "ng/ml") return "ng/mL";
            if (u == "pg/ml") return "pg/mL";
            if (u == "meq/l") return "mEq/L";
            if (u == "mmol/l") return "mmol/L";
            if (u == "umol/l") return "µmol/L";
            if (u.Contains("cumm") || u.Contains("cu.mm")) return "cells/cu.mm";
            if (u == "fl") return "fL";
            if (u == "pg") return "pg";
            if (u == "mm/hr") return "mm/hr";
            return rawUnit.Trim();
        }

        private static string ExtractRangeFromSnippet(string s, string defaultRange)
        {
            if (string.IsNullOrWhiteSpace(s)) return defaultRange ?? "";

            Match m = Regex.Match(s, @"(?i)(<\s*=?\s*\d+(?:\.\d+)?|>\s*=?\s*\d+(?:\.\d+)?|\d+(?:\.\d+)?\s*(?:-|to|–)\s*\d+(?:\.\d+)?|up\s*to\s*\d+(?:\.\d+)?)");
            if (m.Success)
            {
                return m.Value.Trim();
            }
            return defaultRange ?? "";
        }

        private static string ExtractFlagFromSnippet(string s)
        {
            if (string.IsNullOrWhiteSpace(s)) return "";
            Match fm = Regex.Match(s, @"(?i)\(?\b([HL])\)?\*?\s*(?:$|\s|NEGATIVE|POSITIVE)");
            if (fm.Success)
            {
                return fm.Groups[1].Value.ToUpperInvariant();
            }
            if (Regex.IsMatch(s, @"(?i)\b(HIGH|ALERT)\b")) return "H";
            if (Regex.IsMatch(s, @"(?i)\b(LOW)\b")) return "L";
            return "";
        }

        private static string FixOcrDecimalArtifacts(string text)
        {
            if (string.IsNullOrWhiteSpace(text)) return "";

            // If an OCR number begins with 0 followed by 2 digits before a unit or range (e.g. "068 magi" or "068 <6.00")
            // English medical reports don't write integers with leading zeroes (e.g. "068"); it is 0.68 with dropped period!
            string fixedText = Regex.Replace(text, @"\b0(\d{2})\s*(?=[a-zA-Z/<])", "0.$1 ");
            return fixedText;
        }
    }

    public class LabMetric
    {
        public string Test;
        public string Value;
        public string Unit;
        public string ReferenceRange;
        public string Flag; // "H", "L", or empty
        public string QualitativeResult; // "NEGATIVE", "POSITIVE", "NON-REACTIVE"

        public override string ToString()
        {
            string s = Test + ": " + Value;
            if (!string.IsNullOrWhiteSpace(Unit)) s += " " + Unit;
            if (!string.IsNullOrWhiteSpace(Flag)) s += " (" + Flag + ")";
            if (!string.IsNullOrWhiteSpace(QualitativeResult)) s += " [" + QualitativeResult + "]";
            return s;
        }
    }

    public class ReportMetadata
    {
        public string PatientName { get; set; }
        public string AgeGender { get; set; }
        public string ReferringDoctor { get; set; }
        public string LabName { get; set; }
        public string ReportDate { get; set; }
        public string Department { get; set; }

        public ReportMetadata()
        {
            PatientName = "";
            AgeGender = "";
            ReferringDoctor = "";
            LabName = "";
            ReportDate = "";
            Department = "";
        }
    }
}
