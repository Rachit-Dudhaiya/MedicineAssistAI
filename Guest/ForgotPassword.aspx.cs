using System;
using System.Data;
using System.Data.SqlClient;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Guest
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                pnlStep3.Visible = false;
                pnlStep4.Visible = false;
                lblMessage.Visible = false;
            }
        }

        protected void btnCheckEmail_Click(object sender, EventArgs e)
        {
            SendOrResendOTP(isResend: false);
        }

        protected void btnResendOTP_Click(object sender, EventArgs e)
        {
            SendOrResendOTP(isResend: true);
        }

        protected void btnChangeEmail_Click(object sender, EventArgs e)
        {
            pnlStep1.Visible = true;
            pnlStep2.Visible = false;
            pnlStep3.Visible = false;
            pnlStep4.Visible = false;

            txtEmail.Text = Session["ResetEmail"] as string ?? txtEmail.Text;
            lblMessage.Visible = false;
            lblMessage.Text = string.Empty;
        }

        private void SendOrResendOTP(bool isResend)
        {
            string email = txtEmail.Text.Trim();

            // When in Step 2, txtEmail is not rendered on screen, so read from Session
            if (string.IsNullOrWhiteSpace(email))
            {
                email = Session["ResetEmail"] as string ?? string.Empty;
            }

            if (string.IsNullOrWhiteSpace(email))
            {
                ShowMessage("Please enter your registered email address.", "status-error");
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                return;
            }

            try
            {
                // Query user table to verify account existence and obtain account holder name
                string query = "SELECT TOP 1 * FROM Users WHERE LOWER(Email) = LOWER(@Email)";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Email", email)
                };

                DataTable dt = DBHelper.ExecuteReader(query, parameters);

                if (dt != null && dt.Rows.Count > 0)
                {
                    string fullName = "User";
                    if (dt.Columns.Contains("FullName") && dt.Rows[0]["FullName"] != DBNull.Value)
                    {
                        fullName = dt.Rows[0]["FullName"].ToString();
                    }
                    else if (dt.Columns.Contains("Name") && dt.Rows[0]["Name"] != DBNull.Value)
                    {
                        fullName = dt.Rows[0]["Name"].ToString();
                    }

                    // Generate cryptographically secure 6-digit OTP code (100000 - 999999)
                    string otpCode = GenerateSecureOtp();

                    Session["ResetEmail"] = email;
                    Session["ResetOTP"] = otpCode;
                    Session["ResetOTPAttempts"] = 0;
                    Session["ResetExpiry"] = DateTime.Now.AddMinutes(10);
                    Session["ResetFullName"] = fullName;

                    lblTargetEmail.Text = Server.HtmlEncode(email);
                    txtOTP.Text = string.Empty;

                    if (EmailHelper.IsSmtpConfigured())
                    {
                        string mailError;
                        bool emailSent = EmailHelper.SendPasswordResetOtp(email, fullName, otpCode, out mailError);

                        if (emailSent)
                        {
                            pnlStep1.Visible = false;
                            pnlStep2.Visible = true;
                            pnlStep3.Visible = false;
                            pnlStep4.Visible = false;

                            string msg = isResend
                                ? "A fresh 6-digit verification code has been sent to " + Server.HtmlEncode(email) + ". Please check your inbox and spam folder."
                                : "A 6-digit verification code has been sent to your email (" + Server.HtmlEncode(email) + "). Please check your inbox and spam folder.";
                            ShowMessage(msg, "status-success");
                        }
                        else
                        {
                            pnlStep1.Visible = true;
                            pnlStep2.Visible = false;
                            pnlStep3.Visible = false;
                            pnlStep4.Visible = false;
                            ShowMessage("Could not send verification email to " + Server.HtmlEncode(email) + ". SMTP Error: " + Server.HtmlEncode(mailError), "status-error");
                        }
                    }
                    else
                    {
                        pnlStep1.Visible = true;
                        pnlStep2.Visible = false;
                        pnlStep3.Visible = false;
                        pnlStep4.Visible = false;
                        ShowMessage("SMTP App Password is missing. Paste your 16-character Gmail App Password into Web.secrets.config (SmtpSenderPassword) or set the SMTP_PASSWORD environment variable, then try again.", "status-error");
                    }
                }
                else
                {
                    ShowMessage("We could not find an account associated with " + email + ". Please check the address or sign up.", "status-error");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Database Error: " + ex.Message, "status-error");
            }
        }

        protected void btnVerifyOTP_Click(object sender, EventArgs e)
        {
            string enteredOTP = txtOTP.Text.Trim().Replace(" ", "");
            string expectedOTP = Session["ResetOTP"] as string;
            DateTime? expiry = Session["ResetExpiry"] as DateTime?;

            if (string.IsNullOrWhiteSpace(expectedOTP) || expiry == null || DateTime.Now > expiry.Value)
            {
                ShowMessage("Your verification OTP code has expired. Please request a new code.", "status-error");
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                pnlStep3.Visible = false;
                return;
            }

            if (string.Equals(enteredOTP, expectedOTP, StringComparison.Ordinal))
            {
                Session["OTPVerified"] = true;
                
                // Invalidate OTP so it cannot be reused
                Session.Remove("ResetOTP");
                Session.Remove("ResetOTPAttempts");

                ShowMessage("OTP code verified successfully! Please configure your new password below.", "status-success");

                pnlStep1.Visible = false;
                pnlStep2.Visible = false;
                pnlStep3.Visible = true;
                pnlStep4.Visible = false;
            }
            else
            {
                int attempts = (Session["ResetOTPAttempts"] is int) ? (int)Session["ResetOTPAttempts"] + 1 : 1;
                Session["ResetOTPAttempts"] = attempts;

                if (attempts >= 5)
                {
                    Session.Remove("ResetOTP");
                    Session.Remove("ResetExpiry");
                    Session.Remove("ResetOTPAttempts");
                    ShowMessage("Too many invalid OTP attempts. Please request a new verification code.", "status-error");
                    pnlStep1.Visible = true;
                    pnlStep2.Visible = false;
                    pnlStep3.Visible = false;
                    return;
                }

                ShowMessage("Invalid OTP code (" + attempts + "/5 attempts). Please enter the correct 6-digit verification code.", "status-error");
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            bool isVerified = Session["OTPVerified"] != null && (bool)Session["OTPVerified"];
            string email = Session["ResetEmail"] as string;

            if (!isVerified || string.IsNullOrWhiteSpace(email))
            {
                ShowMessage("Your reset session has expired. Please restart the password reset procedure.", "status-error");
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                pnlStep3.Visible = false;
                return;
            }

            string newPass = txtNewPassword.Text.Trim();
            string confPass = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(newPass) || newPass.Length < 6)
            {
                ShowMessage("Password must be at least 6 characters long.", "status-error");
                return;
            }

            if (newPass != confPass)
            {
                ShowMessage("Passwords do not match. Please ensure both fields are identical.", "status-error");
                return;
            }

            // Verify that the new password is not the same as the user's current (old) password
            try
            {
                string checkQuery = "SELECT TOP 1 PasswordHash FROM Users WHERE LOWER(Email) = LOWER(@Email)";
                SqlParameter[] checkParams = new SqlParameter[]
                {
                    new SqlParameter("@Email", email)
                };

                object currentHashObj = DBHelper.ExecuteScalar(checkQuery, checkParams);
                string currentPassword = currentHashObj != null ? currentHashObj.ToString() : string.Empty;

                if (!string.IsNullOrEmpty(currentPassword) && PasswordHelper.VerifyPassword(currentPassword, newPass))
                {
                    ShowMessage("New and old password are the same. Please try using a different new password.", "status-error");
                    return;
                }
            }
            catch (Exception ex)
            {
                // Silently continue if column check fails or log
                System.Diagnostics.Debug.WriteLine("Password check error: " + ex.Message);
            }

            try
            {
                string hashedNewPass = PasswordHelper.HashPassword(newPass);
                string query = "UPDATE Users SET PasswordHash = @Password WHERE LOWER(Email) = LOWER(@Email)";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Password", hashedNewPass),
                    new SqlParameter("@Email", email)
                };

                int rows = DBHelper.ExecuteNonQuery(query, parameters);
                if (rows > 0)
                {
                    // Clear all password reset session tokens
                    Session.Remove("ResetEmail");
                    Session.Remove("ResetOTP");
                    Session.Remove("ResetExpiry");
                    Session.Remove("OTPVerified");
                    Session.Remove("ResetFullName");

                    lblMessage.Visible = false;
                    lblMessage.Text = string.Empty;

                    pnlStep1.Visible = false;
                    pnlStep2.Visible = false;
                    pnlStep3.Visible = false;
                    pnlStep4.Visible = true;
                }
                else
                {
                    ShowMessage("Failed to update password. Please try again.", "status-error");
                }
            }
            catch (Exception ex)
            {
                ShowMessage("Database Error: " + ex.Message, "status-error");
            }
        }

        private static string GenerateSecureOtp()
        {
            byte[] bytes = new byte[4];
            using (var rng = System.Security.Cryptography.RandomNumberGenerator.Create())
            {
                rng.GetBytes(bytes);
            }
            uint num = BitConverter.ToUInt32(bytes, 0) % 900000u + 100000u;
            return num.ToString("D6");
        }

        private void ShowMessage(string text, string alertClass)
        {
            lblMessage.Visible = true;
            lblMessage.CssClass = "status-alert " + alertClass;
            lblMessage.Text = text;
        }
    }
}
