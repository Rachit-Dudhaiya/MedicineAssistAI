using System;
using System.Configuration;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Net.Security;
using System.Net.Sockets;
using System.Security.Authentication;
using System.Text;
using System.Web;
using System.Xml.Linq;

namespace MedicineAssistAI.Helpers
{
    public static class EmailHelper
    {
        private static string GetAppSettingWithSecrets(string key, string defaultValue = "")
        {
            // Check Web.secrets.config first so local overrides take effect immediately without AppDomain restart
            try
            {
                string secretsPath = (HttpContext.Current != null && HttpContext.Current.Server != null)
                    ? HttpContext.Current.Server.MapPath("~/Web.secrets.config")
                    : Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "Web.secrets.config");

                if (File.Exists(secretsPath))
                {
                    XDocument doc = XDocument.Load(secretsPath);
                    foreach (XElement addEl in doc.Descendants("add"))
                    {
                        XAttribute keyAttr = addEl.Attribute("key");
                        XAttribute valAttr = addEl.Attribute("value");
                        if (keyAttr != null && valAttr != null &&
                            string.Equals(keyAttr.Value, key, StringComparison.OrdinalIgnoreCase) &&
                            !string.IsNullOrWhiteSpace(valAttr.Value))
                        {
                            return valAttr.Value.Trim();
                        }
                    }
                }
            }
            catch
            {
                // Ignore XML errors and fall back to ConfigurationManager
            }

            string cfgVal = ConfigurationManager.AppSettings[key];
            return !string.IsNullOrWhiteSpace(cfgVal) ? cfgVal.Trim() : defaultValue;
        }

        /// <summary>
        /// Resolves the SMTP password from Web.secrets.config, Web.config appSettings,
        /// or from Process/User/Machine SMTP_PASSWORD environment variables.
        /// </summary>
        public static string GetSmtpPassword()
        {
            string pwd = GetAppSettingWithSecrets("SmtpSenderPassword").Replace(" ", "");
            if (IsValidConfiguredPassword(pwd))
                return pwd;

            foreach (EnvironmentVariableTarget target in new[]
            {
                EnvironmentVariableTarget.Process,
                EnvironmentVariableTarget.User,
                EnvironmentVariableTarget.Machine
            })
            {
                try
                {
                    pwd = (Environment.GetEnvironmentVariable("SMTP_PASSWORD", target) ?? string.Empty).Trim().Replace(" ", "");
                    if (IsValidConfiguredPassword(pwd))
                        return pwd;
                }
                catch
                {
                    // Ignore targets inaccessible under restricted app pool identities
                }
            }

            return string.Empty;
        }

        public static bool IsSmtpConfigured()
        {
            return !string.IsNullOrWhiteSpace(GetSmtpPassword());
        }

        private static bool IsValidConfiguredPassword(string pwd)
        {
            return !string.IsNullOrWhiteSpace(pwd)
                && !pwd.Equals("YOUR_APP_PASSWORD", StringComparison.OrdinalIgnoreCase);
        }

        /// <summary>
        /// Saves a local .eml preview under App_Data/LocalEmails when SMTP is not configured
        /// in local development, allowing end-to-end testing on localhost.
        /// </summary>
        public static string SaveLocalPickupEmail(string toEmail, string userName, string otpCode)
        {
            try
            {
                string baseDir = (HttpContext.Current != null && HttpContext.Current.Server != null)
                    ? HttpContext.Current.Server.MapPath("~/App_Data/LocalEmails")
                    : Path.Combine(AppDomain.CurrentDomain.BaseDirectory, "App_Data", "LocalEmails");

                if (!Directory.Exists(baseDir))
                    Directory.CreateDirectory(baseDir);

                string safeName = string.IsNullOrWhiteSpace(userName) ? "User" : userName.Trim();
                string fileName = string.Format("OTP_{0:yyyyMMdd_HHmmss}.eml", DateTime.Now);
                string fullPath = Path.Combine(baseDir, fileName);

                string content = string.Format(
                    "To: {0}\r\nSubject: MedicineAssist AI - Password Reset Verification Code ({1})\r\nContent-Type: text/html; charset=utf-8\r\n\r\n{2}",
                    toEmail,
                    otpCode,
                    BuildOtpHtmlTemplate(safeName, otpCode));

                File.WriteAllText(fullPath, content);
                LogEmailDispatch(toEmail, otpCode, true, "Saved local dev pickup email: " + fileName);
                return fullPath;
            }
            catch
            {
                return string.Empty;
            }
        }

        /// <summary>
        /// Dispatches a password reset OTP verification code to the specified user email address.
        /// Reads SMTP configuration from Web.secrets.config / Web.config or SMTP_PASSWORD environment variable.
        /// </summary>
        public static bool SendPasswordResetOtp(string toEmail, string userName, string otpCode, out string errorMessage)
        {
            errorMessage = string.Empty;

            if (string.IsNullOrWhiteSpace(toEmail))
            {
                errorMessage = "Recipient email address cannot be empty.";
                return false;
            }

            string safeUserName = string.IsNullOrWhiteSpace(userName) ? "User" : userName.Trim();
            string subject = "MedicineAssist AI - Password Reset Verification Code (" + otpCode + ")";
            string htmlBody = BuildOtpHtmlTemplate(safeUserName, otpCode);
            string plainTextBody = string.Format(
                "Hello {0},\r\n\r\nYour MedicineAssist AI password reset verification code is: {1}\r\n\r\nThis code is valid for 10 minutes.\r\n\r\nIf you did not request a password reset, please ignore this email.\r\n\r\nMedicineAssist AI Team",
                safeUserName,
                otpCode
            );

            bool ok = DispatchEmail(toEmail.Trim(), subject, htmlBody, plainTextBody, out errorMessage);
            LogEmailDispatch(toEmail, otpCode, ok, ok ? "Dispatched successfully via SMTP" : "Delivery Exception: " + errorMessage);
            return ok;
        }

        /// <summary>
        /// Sends a general notification email using configured SMTP settings.
        /// </summary>
        public static bool SendEmail(string toEmail, string subject, string body)
        {
            if (string.IsNullOrWhiteSpace(toEmail) || string.IsNullOrWhiteSpace(body))
                return false;

            string err;
            return DispatchEmail(toEmail.Trim(), subject ?? "MedicineAssist AI Notification", body, null, out err);
        }

        private static bool DispatchEmail(string toEmail, string subject, string htmlBody, string plainTextBody, out string errorMessage)
        {
            errorMessage = string.Empty;

            try
            {
                string smtpServer = GetAppSettingWithSecrets("SmtpServer", "smtp.gmail.com");
                int smtpPort = 587;
                if (!int.TryParse(GetAppSettingWithSecrets("SmtpPort", "587"), out smtpPort))
                    smtpPort = 587;

                string senderEmail = GetAppSettingWithSecrets("SmtpSenderEmail", "noreply.medicineassist@gmail.com");
                string senderPassword = GetSmtpPassword();
                string displayName = GetAppSettingWithSecrets("SmtpSenderDisplayName", "MedicineAssist AI Support");

                if (string.IsNullOrWhiteSpace(senderPassword))
                {
                    errorMessage = "SMTP sender password is not configured in Web.secrets.config, Web.config, or SMTP_PASSWORD.";
                    return false;
                }

                // Direct TLS 1.2 STARTTLS dispatch avoids .NET 4.x SmtpClient's net_io_connectionclosed quirk
                // and preserves exact SMTP error codes (e.g. 535 BadCredentials) when authentication fails.
                SendViaStartTls(smtpServer, smtpPort, senderEmail, displayName, senderPassword, toEmail, subject, htmlBody, plainTextBody);
                return true;
            }
            catch (Exception ex)
            {
                errorMessage = ex.Message;
                return false;
            }
        }

        private static void SendViaStartTls(
            string host,
            int port,
            string senderEmail,
            string displayName,
            string password,
            string recipientEmail,
            string subject,
            string htmlBody,
            string plainTextBody)
        {
            using (var tcp = new TcpClient())
            {
                tcp.SendTimeout = 20000;
                tcp.ReceiveTimeout = 20000;
                tcp.Connect(host, port);

                using (NetworkStream netStream = tcp.GetStream())
                {
                    var reader = new StreamReader(netStream, Encoding.ASCII);
                    var writer = new StreamWriter(netStream, Encoding.ASCII) { AutoFlush = true, NewLine = "\r\n" };

                    ReadSmtpResponse(reader, 220);
                    writer.WriteLine("EHLO localhost");
                    ReadSmtpResponse(reader, 250);

                    writer.WriteLine("STARTTLS");
                    ReadSmtpResponse(reader, 220);

                    using (var sslStream = new SslStream(netStream, false))
                    {
                        sslStream.AuthenticateAsClient(host, null, SslProtocols.Tls12, false);

                        var sslReader = new StreamReader(sslStream, Encoding.UTF8);
                        var sslWriter = new StreamWriter(sslStream, new UTF8Encoding(false)) { AutoFlush = true, NewLine = "\r\n" };

                        sslWriter.WriteLine("EHLO localhost");
                        ReadSmtpResponse(sslReader, 250);

                        sslWriter.WriteLine("AUTH LOGIN");
                        ReadSmtpResponse(sslReader, 334);

                        sslWriter.WriteLine(Convert.ToBase64String(Encoding.UTF8.GetBytes(senderEmail)));
                        ReadSmtpResponse(sslReader, 334);

                        sslWriter.WriteLine(Convert.ToBase64String(Encoding.UTF8.GetBytes(password)));
                        ReadSmtpResponse(sslReader, 235);

                        sslWriter.WriteLine("MAIL FROM:<" + senderEmail + ">");
                        ReadSmtpResponse(sslReader, 250);

                        sslWriter.WriteLine("RCPT TO:<" + recipientEmail + ">");
                        ReadSmtpResponse(sslReader, 250);

                        sslWriter.WriteLine("DATA");
                        ReadSmtpResponse(sslReader, 354);

                        string boundary = "----=_Part_" + Guid.NewGuid().ToString("N");
                        var mime = new StringBuilder();
                        mime.AppendFormat("From: \"{0}\" <{1}>\r\n", displayName.Replace("\"", ""), senderEmail);
                        mime.AppendFormat("To: <{0}>\r\n", recipientEmail);
                        mime.AppendFormat("Subject: {0}\r\n", subject);
                        mime.Append("MIME-Version: 1.0\r\n");

                        if (!string.IsNullOrEmpty(plainTextBody))
                        {
                            mime.AppendFormat("Content-Type: multipart/alternative; boundary=\"{0}\"\r\n\r\n", boundary);
                            mime.AppendFormat("--{0}\r\nContent-Type: text/plain; charset=utf-8\r\nContent-Transfer-Encoding: base64\r\n\r\n", boundary);
                            mime.Append(WrapBase64(plainTextBody));
                            mime.AppendFormat("--{0}\r\nContent-Type: text/html; charset=utf-8\r\nContent-Transfer-Encoding: base64\r\n\r\n", boundary);
                            mime.Append(WrapBase64(htmlBody));
                            mime.AppendFormat("--{0}--\r\n", boundary);
                        }
                        else
                        {
                            mime.Append("Content-Type: text/html; charset=utf-8\r\nContent-Transfer-Encoding: base64\r\n\r\n");
                            mime.Append(WrapBase64(htmlBody));
                        }

                        sslWriter.Write(mime.ToString());
                        sslWriter.WriteLine(".");
                        ReadSmtpResponse(sslReader, 250);

                        sslWriter.WriteLine("QUIT");
                    }
                }
            }
        }

        private static string WrapBase64(string text)
        {
            string b64 = Convert.ToBase64String(Encoding.UTF8.GetBytes(text));
            var sb = new StringBuilder();
            for (int i = 0; i < b64.Length; i += 76)
            {
                int len = Math.Min(76, b64.Length - i);
                sb.AppendLine(b64.Substring(i, len));
            }
            return sb.ToString();
        }

        private static void ReadSmtpResponse(StreamReader reader, int expectedCode)
        {
            var full = new StringBuilder();
            string line;
            int code = 0;
            while ((line = reader.ReadLine()) != null)
            {
                if (full.Length > 0) full.Append(" | ");
                full.Append(line);

                if (line.Length >= 3 && int.TryParse(line.Substring(0, 3), out code))
                {
                    // Multi-line SMTP responses use '-' at index 3; final line has ' ' or ends at code
                    if (line.Length == 3 || line[3] == ' ')
                        break;
                }
                else
                {
                    break;
                }
            }

            if (code != expectedCode)
            {
                throw new InvalidOperationException(full.Length > 0 ? full.ToString() : "Empty SMTP server response.");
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
