using System;
using System.Configuration;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Web;

namespace MedicineAssistAI.Helpers
{
    public static class EmailHelper
    {
        /// <summary>
        /// Dispatches a password reset OTP verification code to the specified user email address.
        /// Reads SMTP configuration from Web.config appSettings.
        /// </summary>
        public static bool SendPasswordResetOtp(string toEmail, string userName, string otpCode, out string errorMessage)
        {
            errorMessage = string.Empty;

            if (string.IsNullOrWhiteSpace(toEmail))
            {
                errorMessage = "Recipient email address cannot be empty.";
                return false;
            }

            try
            {
                string smtpServer = ConfigurationManager.AppSettings["SmtpServer"] ?? "smtp.gmail.com";
                int smtpPort = 587;
                if (!int.TryParse(ConfigurationManager.AppSettings["SmtpPort"], out smtpPort))
                {
                    smtpPort = 587;
                }

                string senderEmail = (ConfigurationManager.AppSettings["SmtpSenderEmail"] ?? "noreply.medicineassist@gmail.com").Trim();
                string senderPassword = (ConfigurationManager.AppSettings["SmtpSenderPassword"] ?? "").Trim().Replace(" ", "");
                
                // Allow environment variable fallback if not set in config
                if (string.IsNullOrWhiteSpace(senderPassword))
                {
                    senderPassword = (Environment.GetEnvironmentVariable("SMTP_PASSWORD") ?? "").Trim().Replace(" ", "");
                }

                string displayName = ConfigurationManager.AppSettings["SmtpSenderDisplayName"] ?? "MedicineAssist AI Support";
                bool enableSsl = true;
                if (!bool.TryParse(ConfigurationManager.AppSettings["SmtpEnableSsl"], out enableSsl))
                {
                    enableSsl = true;
                }

                string safeUserName = string.IsNullOrWhiteSpace(userName) ? "User" : userName.Trim();

                // If password is blank or default placeholder, log it and inform the caller
                if (string.IsNullOrWhiteSpace(senderPassword) || senderPassword.Equals("YOUR_APP_PASSWORD", StringComparison.OrdinalIgnoreCase))
                {
                    errorMessage = "SMTP sender password is not configured in Web.config (<add key=\"SmtpSenderPassword\" value=\"...\" />).";
                    LogEmailDispatch(toEmail, otpCode, false, errorMessage);
                    return false;
                }

                string htmlBody = BuildOtpHtmlTemplate(safeUserName, otpCode);
                string plainTextBody = string.Format(
                    "Hello {0},\r\n\r\nYour MedicineAssist AI password reset verification code is: {1}\r\n\r\nThis code is valid for 10 minutes.\r\n\r\nIf you did not request a password reset, please ignore this email.\r\n\r\nMedicineAssist AI Team",
                    safeUserName,
                    otpCode
                );

                using (MailMessage mail = new MailMessage())
                {
                    mail.From = new MailAddress(senderEmail, displayName);
                    mail.To.Add(new MailAddress(toEmail.Trim()));
                    mail.Subject = "MedicineAssist AI - Password Reset Verification Code (" + otpCode + ")";
                    mail.IsBodyHtml = true;
                    mail.Body = htmlBody;

                    // Support both plain text and rich HTML
                    AlternateView plainView = AlternateView.CreateAlternateViewFromString(plainTextBody, null, "text/plain");
                    AlternateView htmlView = AlternateView.CreateAlternateViewFromString(htmlBody, null, "text/html");
                    mail.AlternateViews.Add(plainView);
                    mail.AlternateViews.Add(htmlView);

                    // Ensure TLS 1.2 is enabled for modern SMTP servers like Google
                    try
                    {
                        ServicePointManager.SecurityProtocol |= SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls;
                    }
                    catch
                    {
                        // Ignore if protocol already locked by runtime
                    }

                    using (SmtpClient client = new SmtpClient(smtpServer, smtpPort))
                    {
                        client.EnableSsl = enableSsl;
                        client.DeliveryMethod = SmtpDeliveryMethod.Network;
                        client.UseDefaultCredentials = false;
                        client.Credentials = new NetworkCredential(senderEmail, senderPassword);
                        client.Timeout = 30000; // 30s: Gmail TLS handshake often exceeds 7s on slow networks

                        client.Send(mail);
                    }
                }

                LogEmailDispatch(toEmail, otpCode, true, "Dispatched successfully via " + smtpServer + ":" + smtpPort);
                return true;
            }
            catch (Exception ex)
            {
                errorMessage = ex.Message;
                LogEmailDispatch(toEmail, otpCode, false, "Delivery Exception: " + ex.Message);
                return false;
            }
        }

        /// <summary>
        /// Sends a general notification email using configured SMTP settings.
        /// </summary>
        public static bool SendEmail(string toEmail, string subject, string body)
        {
            if (string.IsNullOrWhiteSpace(toEmail) || string.IsNullOrWhiteSpace(body))
                return false;

            try
            {
                string smtpServer = ConfigurationManager.AppSettings["SmtpServer"] ?? "smtp.gmail.com";
                int smtpPort = 587;
                int.TryParse(ConfigurationManager.AppSettings["SmtpPort"], out smtpPort);

                string senderEmail = (ConfigurationManager.AppSettings["SmtpSenderEmail"] ?? "noreply.medicineassist@gmail.com").Trim();
                string senderPassword = (ConfigurationManager.AppSettings["SmtpSenderPassword"] ?? "").Trim().Replace(" ", "");
                if (string.IsNullOrWhiteSpace(senderPassword))
                {
                    senderPassword = (Environment.GetEnvironmentVariable("SMTP_PASSWORD") ?? "").Trim().Replace(" ", "");
                }

                string displayName = ConfigurationManager.AppSettings["SmtpSenderDisplayName"] ?? "MedicineAssist AI Support";
                bool enableSsl = true;
                bool.TryParse(ConfigurationManager.AppSettings["SmtpEnableSsl"], out enableSsl);

                if (string.IsNullOrWhiteSpace(senderPassword))
                    return false;

                using (MailMessage mail = new MailMessage())
                {
                    mail.From = new MailAddress(senderEmail, displayName);
                    mail.To.Add(new MailAddress(toEmail.Trim()));
                    mail.Subject = subject ?? "MedicineAssist AI Notification";
                    mail.IsBodyHtml = true;
                    mail.Body = body;

                    try
                    {
                        ServicePointManager.SecurityProtocol |= SecurityProtocolType.Tls12 | SecurityProtocolType.Tls11 | SecurityProtocolType.Tls;
                    }
                    catch { }

                    using (SmtpClient client = new SmtpClient(smtpServer, smtpPort))
                    {
                        client.EnableSsl = enableSsl;
                        client.DeliveryMethod = SmtpDeliveryMethod.Network;
                        client.UseDefaultCredentials = false;
                        client.Credentials = new NetworkCredential(senderEmail, senderPassword);
                        client.Timeout = 30000;
                        client.Send(mail);
                    }
                }
                return true;
            }
            catch
            {
                return false;
            }
        }

        /// <summary>
        /// Logs email dispatch attempts to App_Data/Email_Dispatch_Log.txt for auditing and local testing.
        /// </summary>
        public static void LogEmailDispatch(string toEmail, string otpCode, bool success, string details)
        {
            try
            {
                string logDir = null;
                if (HttpContext.Current != null && HttpContext.Current.Server != null)
                {
                    logDir = HttpContext.Current.Server.MapPath("~/App_Data");
                }
                else
                {
                    logDir = Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data");
                }

                if (!Directory.Exists(logDir))
                {
                    Directory.CreateDirectory(logDir);
                }

                string logPath = Path.Combine(logDir, "Email_Dispatch_Log.txt");
                string maskedOtp = !string.IsNullOrEmpty(otpCode) && otpCode.Length >= 2
                    ? new string('*', otpCode.Length - 2) + otpCode.Substring(otpCode.Length - 2)
                    : "******";
                string logEntry = string.Format(
                    "[{0:yyyy-MM-dd HH:mm:ss}] Recipient: {1} | OTP: {2} | Success: {3} | Details: {4}{5}",
                    DateTime.Now,
                    toEmail,
                    maskedOtp,
                    success ? "YES" : "NO",
                    details,
                    Environment.NewLine
                );

                File.AppendAllText(logPath, logEntry);
            }
            catch
            {
                // Silently swallow file write errors so the application is never interrupted by logger issues
            }
        }

        private static string BuildOtpHtmlTemplate(string userName, string otpCode)
        {
            return @"<!DOCTYPE html>
<html>
<head>
    <meta charset=""utf-8"" />
    <meta name=""viewport"" content=""width=device-width, initial-scale=1.0"" />
    <title>MedicineAssist AI - Verification Code</title>
</head>
<body style=""margin:0; padding:0; background-color:#f1f5f9; font-family:'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; color:#1e293b;"">
    <table role=""presentation"" width=""100%"" cellspacing=""0"" cellpadding=""0"" style=""background-color:#f1f5f9; padding:32px 16px;"">
        <tr>
            <td align=""center"">
                <table role=""presentation"" width=""100%"" style=""max-width:580px; background:#ffffff; border-radius:18px; border:1px solid #e2e8f0; overflow:hidden; box-shadow:0 10px 30px rgba(0,0,0,0.06);"" cellspacing=""0"" cellpadding=""0"">
                    <!-- Brand Header -->
                    <tr>
                        <td style=""background:linear-gradient(135deg, #004bb5 0%, #006970 100%); padding:28px 32px; text-align:left;"">
                            <div style=""font-size:24px; font-weight:800; color:#ffffff; letter-spacing:-0.5px;"">
                                MedicineAssist <span style=""color:#2dd4bf;"">AI</span>
                            </div>
                            <div style=""font-size:12px; color:#cbd5e1; font-weight:600; text-transform:uppercase; letter-spacing:1px; margin-top:4px;"">
                                Precision Healthcare & Diagnostic Intelligence
                            </div>
                        </td>
                    </tr>
                    
                    <!-- Content -->
                    <tr>
                        <td style=""padding:36px 32px 28px 32px;"">
                            <h2 style=""font-size:20px; font-weight:800; color:#0f172a; margin:0 0 12px 0;"">
                                Password Reset Verification Code
                            </h2>
                            <p style=""font-size:14px; line-height:1.6; color:#475569; margin:0 0 24px 0;"">
                                Hello <strong>" + HttpUtility.HtmlEncode(userName) + @"</strong>,<br /><br />
                                We received a request to reset your password. Please enter the following 6-digit One-Time Password (OTP) on the verification screen to proceed:
                            </p>
                            
                            <!-- OTP Box -->
                            <div style=""text-align:center; margin:30px 0;"">
                                <div style=""display:inline-block; background:#f8fafc; border:2px dashed #0b63e5; border-radius:14px; padding:18px 40px;"">
                                    <div style=""font-size:11px; font-weight:800; color:#0b63e5; text-transform:uppercase; letter-spacing:1.5px; margin-bottom:8px;"">
                                        Your Security OTP Code
                                    </div>
                                    <div style=""font-size:36px; font-weight:900; letter-spacing:8px; color:#0f172a; font-family:Consolas, 'Courier New', monospace;"">
                                        " + otpCode + @"
                                    </div>
                                </div>
                                <div style=""font-size:12.5px; color:#64748b; margin-top:12px; font-weight:600;"">
                                    ⏳ Valid for <strong>10 minutes</strong> only
                                </div>
                            </div>

                            <p style=""font-size:13px; line-height:1.6; color:#64748b; margin:24px 0 0 0; border-top:1px solid #f1f5f9; padding-top:20px;"">
                                <strong>Did not request this code?</strong><br />
                                If you did not initiate this request, you can safely ignore this email. Your account password will remain unchanged and your medical records remain completely secure.
                            </p>
                        </td>
                    </tr>

                    <!-- Footer -->
                    <tr>
                        <td style=""background:#f8fafc; border-top:1px solid #e2e8f0; padding:20px 32px; text-align:center; font-size:12px; color:#94a3b8;"">
                            &copy; 2026 MedicineAssist AI. HIPAA Compliant &bull; All Rights Reserved.<br />
                            This is an automated security transmission. Please do not reply to this email.
                        </td>
                    </tr>
                </table>
            </td>
        </tr>
    </table>
</body>
</html>";
        }
    }
}
