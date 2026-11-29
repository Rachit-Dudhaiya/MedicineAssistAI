using System;
using System.Collections.Generic;
using System.IO;
using System.Web.UI.WebControls;
using MedicineAssistAI.Helpers;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Patient
{
    public partial class MedicineScan : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                btnAddCabinet.Visible = false;
            }
        }

        // Secure Server-side validation to ensure file is strictly an image
        protected void cvFile_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (fileUploadMedicine.HasFile)
            {
                string ext = Path.GetExtension(fileUploadMedicine.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png")
                {
                    args.IsValid = true;
                }
                else
                {
                    args.IsValid = false;
                }
            }
            else
            {
                args.IsValid = false;
            }
        }

        protected void btnScan_Click(object sender, EventArgs e)
        {
            if (Page.IsValid && fileUploadMedicine.HasFile)
            {
                try
                {
                    // 1. Ensure "File Uploading" folder exists
                    string uploadFolder = Server.MapPath("~/File Uploading/");
                    if (!Directory.Exists(uploadFolder))
                    {
                        Directory.CreateDirectory(uploadFolder);
                    }

                    // 2. Generate a secure, unique filename to prevent collisions and overwrites
                    string ext = Path.GetExtension(fileUploadMedicine.FileName);
                    string uniqueFileName = Guid.NewGuid().ToString() + ext;
                    string savePath = Path.Combine(uploadFolder, uniqueFileName);
                    
                    // 3. Save the physical file to the directory
                    fileUploadMedicine.SaveAs(savePath);

                    // 4. Run local Tesseract OCR on the saved image
                    string ocrRaw = string.Empty;
                    string detectedName = string.Empty;
                    List<string> candidates = new List<string>();
                    try
                    {
                        ocrRaw = OcrHelper.ExtractText(savePath);
                        ocrRaw = OcrHelper.CleanText(ocrRaw);
                        candidates = OcrHelper.ExtractMedicineCandidates(ocrRaw);
                        if (candidates.Count > 0)
                            detectedName = candidates[0];
                    }
                    catch (Exception ocrEx)
                    {
                        ocrRaw = string.Empty;
                    }

                    // 5. Intelligent Clinical Analysis of Scanned Label & Medicine
                    // (manual name input box removed - identification is OCR-only)
                    MedicineProfile medInfo = MedicineKnowledgeHelper.AnalyzeMedicine(ocrRaw, candidates, string.Empty);

                    // If NOT a medicine, show clear error and do NOT save to database!
                    if (!medInfo.IsValidMedicine)
                    {
                        // Remove physical file so non-medicine uploads do not clutter the server
                        try { if (File.Exists(savePath)) File.Delete(savePath); } catch { }

                        // Display prominent error alert
                        lblMessage.CssClass = "";
                        lblMessage.Text = "<div class='scan-alert-error'>"
                            + "<div style='display:flex;align-items:flex-start;gap:12px;'>"
                            + "<span class='material-symbols-outlined' style='font-size:28px;color:#dc2626;flex-shrink:0;margin-top:2px;'>error</span>"
                            + "<div>"
                            + "<strong style='font-size:16px;color:#991b1b;display:block;margin-bottom:4px;'>This is not a medicine</strong>"
                            + "<p style='font-size:13px;color:#b91c1c;margin:0 0 6px 0;line-height:1.5;'>" + Server.HtmlEncode(medInfo.ErrorMessage) + "</p>"
                            + "<span style='font-size:12px;color:#7f1d1d;font-weight:600;'>Please upload a clear photo of a medicine strip, box, bottle, or prescription label.</span>"
                            + "</div>"
                            + "</div>"
                            + "</div>";

                        // Update Result Card to reflect error state
                        badgeWrapper.Attributes["class"] = "match-badge match-badge-error";
                        badgeIcon.InnerText = "cancel";
                        lblMatchBadge.Text = "Not a Medicine";
                        lblResultMedName.Text = "This is not a medicine";
                        lblResultMedName.CssClass = "med-name text-error";
                        lblManufacturer.Text = "--";
                        lblDoseType.Text = "--";
                        litPrimaryUses.Text = "<span style='color:#dc2626;font-weight:600;'>This is not a medicine.</span> The uploaded image does not contain any recognizable pharmaceutical information or active medicine ingredients.";
                        litSimpleExplanation.Text = "Please ensure the photo clearly shows the medicine name, tablets, syrup bottle, or prescription label.";
                        litConditionPills.Text = "<span class='empty-hint'>Conditions will appear here when a valid medicine is scanned.</span>";
                        litDoseFrequency.Text = "--";
                        litDoseMeal.Text = "--";
                        litDoseMax.Text = "--";
                        litSideEffects.Text = "<span class='empty-hint'>Not available for non-medicine images.</span>";
                        litPrecautions.Text = "<span class='empty-hint'>Please upload a valid medicine package or prescription.</span>";

                        // Raw OCR info
                        litResultCandidates.Text = "<p style='font-size:12px;color:#dc2626;margin:0;'>No medicine text detected in this image.</p>";
                        litResultOcrText.Text = string.IsNullOrWhiteSpace(ocrRaw)
                            ? "<i>No text detected in this photo.</i>"
                            : Server.HtmlEncode(ocrRaw).Replace("\n", "<br/>");

                        // Disable / Hide cabinet save button and clear hidden values
                        btnAddCabinet.Visible = false;
                        hdnScannedMedName.Value = string.Empty;
                        hdnScannedDose.Value = string.Empty;
                        lblCabinetFeedback.Visible = false;

                        return;
                    }

                    // 6. Save metadata + OCR text + dosage instructions via parameterized query
                    string dbPath = "~/File Uploading/" + uniqueFileName;

                    // OOP Domain Model & Polymorphic Scan Processing Implementation
                    var scanModel = new MedicineAssistAI.Models.Scans.MedicineScanRecord
                    {
                        UserId = GetCurrentUserID(),
                        MedicineName = medInfo.CleanDisplayName,
                        FilePath = dbPath,
                        RawExtractedText = ocrRaw,
                        DosageInstruction = medInfo.DosageInstructions,
                        Manufacturer = medInfo.Manufacturer
                    };
                    MedicineAssistAI.Models.Scans.ScanProcessResult oopResult = scanModel.ProcessScan();

                    string query = "INSERT INTO MedicineScans (UserID, MedicineName, FilePath, ScanDate, ParsedText, DosageInstruction) VALUES (@UserID, @MedicineName, @FilePath, GETDATE(), @ParsedText, @DosageInstruction)";

                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserID", GetCurrentUserID()),
                        new SqlParameter("@MedicineName", (object)medInfo.CleanDisplayName ?? DBNull.Value),
                        new SqlParameter("@FilePath", dbPath),
                        new SqlParameter("@ParsedText", (object)ocrRaw ?? DBNull.Value),
                        new SqlParameter("@DosageInstruction", (object)medInfo.DosageInstructions ?? DBNull.Value)
                    };

                    int rows = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rows > 0)
                    {
                        // Success message
                        lblMessage.CssClass = "";
                        lblMessage.Text = "<div class='scan-alert-success'>"
                            + "<div style='display:flex;align-items:center;gap:10px;'>"
                            + "<span class='material-symbols-outlined' style='font-size:22px;color:#16a34a;'>check_circle</span>"
                            + "<strong style='font-size:14px;color:#166534;'>Medicine verified successfully! Detailed clinical info and dosage guide are displayed below.</strong>"
                            + "</div>"
                            + "</div>";

                        // Reflect user-friendly Clinical Intelligence in the Scan Result card
                        badgeWrapper.Attributes["class"] = "match-badge";
                        badgeIcon.InnerText = "verified";
                        lblMatchBadge.Text = string.IsNullOrWhiteSpace(ocrRaw) ? "No text found" : medInfo.MatchBadge;
                        lblResultMedName.Text = medInfo.CleanDisplayName;
                        lblResultMedName.CssClass = "med-name";
                        lblManufacturer.Text = medInfo.Manufacturer;
                        lblDoseType.Text = medInfo.DoseType;
                        litPrimaryUses.Text = medInfo.PrimaryUses;
                        litSimpleExplanation.Text = medInfo.SimpleExplanation;
                        btnAddCabinet.Visible = true;

                        // Render Condition Pills (visual badges with icons)
                        if (medInfo.ConditionsList != null && medInfo.ConditionsList.Count > 0)
                        {
                            System.Text.StringBuilder sbPills = new System.Text.StringBuilder();
                            foreach (string cond in medInfo.ConditionsList)
                            {
                                sbPills.Append("<span class='condition-pill'><span class='material-symbols-outlined' style='font-size:14px;color:#16a34a;margin-right:2px;'>check_circle</span>" + Server.HtmlEncode(cond) + "</span>");
                            }
                            litConditionPills.Text = sbPills.ToString();
                        }
                        else
                        {
                            litConditionPills.Text = "<span class='empty-hint'>No specific condition listed.</span>";
                        }

                        // Dosage 3-point Guide
                        litDoseFrequency.Text = Server.HtmlEncode(medInfo.DoseFrequency);
                        litDoseMeal.Text = Server.HtmlEncode(medInfo.DoseMeal);
                        litDoseMax.Text = Server.HtmlEncode(medInfo.DoseMax);

                        // Friendly Side Effects
                        if (medInfo.SideEffects != null && medInfo.SideEffects.Count > 0)
                        {
                            System.Text.StringBuilder sbEffects = new System.Text.StringBuilder();
                            sbEffects.Append("<ul class='friendly-side-list'>");
                            foreach (string s in medInfo.SideEffects)
                                sbEffects.Append("<li><span>" + Server.HtmlEncode(s) + "</span></li>");
                            sbEffects.Append("</ul>");
                            litSideEffects.Text = sbEffects.ToString();
                        }
                        else
                        {
                            litSideEffects.Text = "<span class='empty-hint'>Usually very gentle with no common adverse side effects noted.</span>";
                        }

                        // Important Safety Reminders
                        if (medInfo.PrecautionsList != null && medInfo.PrecautionsList.Count > 0)
                        {
                            System.Text.StringBuilder sbSafe = new System.Text.StringBuilder();
                            foreach (string p in medInfo.PrecautionsList)
                            {
                                sbSafe.Append("<div class='safety-item'><span class='material-symbols-outlined' style='font-size:15px;color:#d97706;margin-top:1px;flex-shrink:0;'>warning</span><span>" + Server.HtmlEncode(p) + "</span></div>");
                            }
                            litPrecautions.Text = sbSafe.ToString();
                        }
                        else
                        {
                            litPrecautions.Text = "<span class='empty-hint'>Follow standard prescription advice from your physician.</span>";
                        }

                        // Store for 'Add to My Medicines' cabinet button
                        hdnScannedMedName.Value = medInfo.CleanDisplayName;
                        hdnScannedDose.Value = medInfo.DoseType;

                        // Raw OCR candidates & full text proof
                        if (candidates.Count > 0)
                        {
                            System.Text.StringBuilder sb = new System.Text.StringBuilder();
                            sb.Append("<ul class='detected-lines-list'>");
                            foreach (string c in candidates)
                                sb.Append("<li>" + Server.HtmlEncode(c) + "</li>");
                            sb.Append("</ul>");
                            litResultCandidates.Text = sb.ToString();
                        }
                        else
                        {
                            litResultCandidates.Text = "<p style='font-size:12px;color:#94a3b8;margin:0;'>No clear text candidates - verify photo lighting.</p>";
                        }

                        litResultOcrText.Text = string.IsNullOrWhiteSpace(ocrRaw)
                            ? "<i>No readable text found. Try a clearer, well-lit photo.</i>"
                            : Server.HtmlEncode(ocrRaw).Replace("\n", "<br/>");
                    }
                    else
                    {
                        lblMessage.CssClass = "error";
                        lblMessage.Text = "Database failed to register the scan.";
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.CssClass = "error";
                    lblMessage.Text = "Upload Error: " + ex.Message;
                }
            }
        }

        protected void btnAddCabinet_Click(object sender, EventArgs e)
        {
            string medName = hdnScannedMedName.Value;
            string medDose = hdnScannedDose.Value;
            if (string.IsNullOrWhiteSpace(medName))
            {
                medName = lblResultMedName.Text;
            }

            if (string.IsNullOrWhiteSpace(medName) || medName.Contains("No scan yet"))
            {
                lblCabinetFeedback.CssClass = "cabinet-feedback-error";
                lblCabinetFeedback.Text = "Please upload and scan a medicine photo first.";
                lblCabinetFeedback.Visible = true;
                return;
            }

            try
            {
                string query = @"INSERT INTO MedicineReminders 
                                (UserID, MedicineName, Dosage, ReminderTime, Frequency, StartDate, IsActive, CreatedDate) 
                                VALUES (@UserID, @MedicineName, @Dosage, @ReminderTime, @Frequency, @StartDate, 1, GETDATE())";

                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@UserID", GetCurrentUserID()),
                    new SqlParameter("@MedicineName", medName.Length > 100 ? medName.Substring(0, 100) : medName),
                    new SqlParameter("@Dosage", !string.IsNullOrEmpty(medDose) ? (medDose.Length > 50 ? medDose.Substring(0, 50) : medDose) : "1 Tablet"),
                    new SqlParameter("@ReminderTime", "08:00 AM"),
                    new SqlParameter("@Frequency", "Daily (After Meals)"),
                    new SqlParameter("@StartDate", DateTime.Today)
                };

                int res = DBHelper.ExecuteNonQuery(query, parameters);
                if (res > 0)
                {
                    lblCabinetFeedback.CssClass = "cabinet-feedback-success";
                    lblCabinetFeedback.Text = "<span class='material-symbols-outlined' style='font-size:16px;vertical-align:middle;margin-right:4px;'>check_circle</span> Saved to your Digital Cabinet & Reminders! <a href='MedicineReminder.aspx' style='color:#065f46;font-weight:700;text-decoration:underline;margin-left:6px;display:inline-flex;align-items:center;gap:2px;'>View Reminders <span class='material-symbols-outlined' style='font-size:14px;'>arrow_forward</span></a>";
                    lblCabinetFeedback.Visible = true;
                }
                else
                {
                    lblCabinetFeedback.CssClass = "cabinet-feedback-error";
                    lblCabinetFeedback.Text = "Failed to save medicine to cabinet.";
                    lblCabinetFeedback.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblCabinetFeedback.CssClass = "cabinet-feedback-error";
                lblCabinetFeedback.Text = "Could not save to cabinet: " + ex.Message;
                lblCabinetFeedback.Visible = true;
            }
        }
    }
}


