using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.IO;
using System.Text;
using System.Text.RegularExpressions;

namespace MedicineAssistAI.Helpers
{
    /// <summary>
    /// OCR helper for the Patient role (MedicineScan / ReportScan).
    /// Calls the locally installed Tesseract-OCR engine (tesseract.exe) via
    /// System.Diagnostics.Process, so no extra NuGet package is required.
    /// Requires Tesseract-OCR installed on the web server with eng.traineddata.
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
                @"C:\Program Files\Tesseract-OCR\tesseract.exe",
                @"C:\Program Files (x86)\Tesseract-OCR\tesseract.exe"
            };
            foreach (string c in candidates)
            {
                if (File.Exists(c)) return c;
            }
            // Fall back to PATH lookup (tesseract.exe must be on PATH for the app pool identity).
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
            return 6; // Assume a uniform block of text (good default for labels / reports).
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
        /// Run OCR on an image file (jpg/png/tiff/bmp). For PDF reports, Tesseract 5
        /// builds generally accept PDF input; if not, an informative exception is thrown.
        /// Returns raw extracted text (may be empty when nothing is readable).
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

            string exe = GetTesseractExePath();
            string lang = GetTesseractLanguage();
            int psm = GetTesseractPsm();
            int timeoutMs = GetTesseractTimeoutMs();

            // tesseract "input" stdout --psm 6 -l eng
            string args = "\"" + filePath + "\" stdout --psm " + psm + " -l " + lang;
            string output = RunTesseract(exe, args, Path.GetDirectoryName(filePath), timeoutMs);

            if (isPdf && string.IsNullOrWhiteSpace(output))
                throw new InvalidOperationException("No text could be read from this PDF. If it is a scanned report, please upload it as JPG/PNG (or a text-based PDF).");

            return output ?? string.Empty;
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

        /// <summary>Normalise whitespace and cap length before DB storage / display.</summary>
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
            return CleanText(raw, 4000);
        }

        public static string Truncate(string value, int maxLength)
        {
            if (string.IsNullOrEmpty(value) || value.Length <= maxLength) return value;
            return value.Substring(0, maxLength) + "…";
        }

        /// <summary>
        /// Heuristic: pick likely medicine-name lines (letters, reasonable length,
        /// skipping pure dosage / header noise). Returns top candidates.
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
                if (Regex.IsMatch(line, @"^\d[\d\s\.,/\-]*$")) continue; // pure numbers/dosage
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
        /// Find lab metrics inside report OCR text.
        /// Pass 1: known clinical terms. Pass 2: generic row scan that reads ANY
        /// "TestName Value Unit Range [H/L]" row, so all report types work.
        /// </summary>
        public static List<LabMetric> ExtractLabMetrics(string ocrText)
        {
            List<LabMetric> found = new List<LabMetric>();
            if (string.IsNullOrWhiteSpace(ocrText)) return found;

            string[][] patterns = new string[][]
            {
                new string[] { "Hemoglobin", "Hb", "Haemoglobin" },
                new string[] { "Glucose", "Blood Sugar", "Fasting Sugar", "HbA1c", "HBA1C" },
                new string[] { "Cholesterol", "Triglyceride", "HDL", "LDL", "VLDL" },
                new string[] { "Vitamin D", "Vit D", "25-OH" },
                new string[] { "WBC", "RBC", "Platelet", "ESR", "Creatinine", "Urea", "TSH", "T3", "T4" },
                new string[] { "Blood Pressure", "BP", "Systolic", "Diastolic" }
            };

            foreach (string[] group in patterns)
            {
                foreach (string term in group)
                {
                    // e.g. "Hemoglobin 14.2 g/dL" / "Glucose: 98 mg/dL" / "BP 120/80 mmHg"
                    string rx = Regex.Escape(term) + @"\s*[:\-]?\s*(\d+(?:\.\d+)?(?:\s*/\s*\d+(?:\.\d+)?)?)\s*([a-zA-Z/%µμ]+(?:/[a-zA-Z]+)?)?";
                    Match m = Regex.Match(ocrText, rx, RegexOptions.IgnoreCase);
                    if (m.Success)
                    {
                        LabMetric metric = new LabMetric();
                        metric.Test = term;
                        metric.Value = m.Groups[1].Value.Trim();
                        metric.Unit = m.Groups.Count > 2 ? m.Groups[2].Value.Trim() : string.Empty;
                        found.Add(metric);
                        break; // one hit per group is enough
                    }
                }
            }

            // Pass 2: generic scan — picks up every other test row on the report.
            string[] lines = ocrText.Split(new char[] { '\r', '\n' }, StringSplitOptions.RemoveEmptyEntries);
            foreach (string rawLine in lines)
            {
                string line = rawLine.Trim();
                if (line.Length < 4 || line.Length > 90) continue;
                string lower = line.ToLowerInvariant();
                // Skip table headers and patient/report meta lines
                if (Regex.IsMatch(lower, @"test.*(value|result)|description.*value|reference.*range")) continue;
                if (Regex.IsMatch(lower, @"^(patient|report|sample|lab|date|age|sex|ref\s*\.?no|page\s*\d|method|units?\s+range)")) continue;

                Match num = Regex.Match(line, @"\d+(?:\.\d+)?(?:\s*/\s*\d+(?:\.\d+)?)?");
                if (!num.Success) continue;

                string name = line.Substring(0, num.Index).Trim(' ', '\t', '-', ':', '.', ';');
                if (name.Length < 2 || name.Length > 50) continue;
                if (!Regex.IsMatch(name, "[A-Za-z]{2,}")) continue;
                if (Regex.IsMatch(name.ToLowerInvariant(), @"^(test|tests|parameter|investigation|result|units?)$")) continue;

                string rest = line.Substring(num.Index + num.Length).Trim();

                // Trailing H / L flag (e.g. "... 11.2 H" or "... (H)")
                string flag = string.Empty;
                Match fm = Regex.Match(rest, @"\(?\b([HL])\)?\*?\s*$", RegexOptions.IgnoreCase);
                if (fm.Success)
                {
                    flag = fm.Groups[1].Value.ToUpperInvariant();
                    rest = rest.Substring(0, fm.Index).Trim();
                }

                // Reference range inside the same row (e.g. "13.0 - 17.0", "< 200", "70-100")
                string range = string.Empty;
                Match rm = Regex.Match(rest, @"(<\s*\d+(?:\.\d+)?|>\s*\d+(?:\.\d+)?|\d+(?:\.\d+)?\s*(?:-|to|–)\s*\d+(?:\.\d+)?|up\s*to\s*\d+(?:\.\d+)?)", RegexOptions.IgnoreCase);
                if (rm.Success)
                {
                    range = rm.Groups[1].Value.Trim();
                    rest = (rest.Substring(0, rm.Index) + " " + rest.Substring(rm.Index + rm.Length)).Trim();
                }

                // Unit = first token after the number if it looks like a unit (g/dL, mg/dL, mIU/L, %, 10^3/uL, fL, pg, mm/hr)
                string unit = string.Empty;
                if (rest.Length > 0)
                {
                    string token = rest.Split(new char[] { ' ', '\t' }, StringSplitOptions.RemoveEmptyEntries)[0];
                    token = token.TrimEnd('.', ',', ';', ')');
                    if (token.Length >= 1 && token.Length <= 14
                        && Regex.IsMatch(token, @"^(?=.*[A-Za-z/%\^µμ])[A-Za-z0-9/%\^µμ.\-*]+$"))
                    {
                        unit = token;
                    }
                }

                // Skip if this test was already found in pass 1
                string key = Regex.Replace(name.ToLowerInvariant(), @"[^a-z]", "");
                bool dup = false;
                foreach (LabMetric m in found)
                {
                    if (Regex.Replace(m.Test.ToLowerInvariant(), @"[^a-z]", "") == key) { dup = true; break; }
                }
                if (dup) continue;

                LabMetric metric = new LabMetric();
                metric.Test = System.Globalization.CultureInfo.InvariantCulture.TextInfo.ToTitleCase(name.ToLowerInvariant());
                metric.Value = num.Value.Trim();
                metric.Unit = unit;
                metric.ReferenceRange = range;
                metric.Flag = flag;
                found.Add(metric);
            }
            return found;
        }
    }

    public class LabMetric
    {
        public string Test;
        public string Value;
        public string Unit;
        public string ReferenceRange;
        public string Flag; // "H", "L", or empty

        public override string ToString()
        {
            string s = Test + ": " + Value;
            if (!string.IsNullOrWhiteSpace(Unit)) s += " " + Unit;
            if (!string.IsNullOrWhiteSpace(Flag)) s += " (" + Flag + ")";
            return s;
        }
    }
}
