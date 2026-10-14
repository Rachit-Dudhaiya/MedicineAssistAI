using System;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Guest
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnCheckEmail_Click(object sender, EventArgs e)
        {
            SendOrResendOTP();
        }

        protected void btnResendOTP_Click(object sender, EventArgs e)
        {
            SendOrResendOTP();
        }

        private void SendOrResendOTP()
        {
            string email = txtEmail.Text.Trim();
            if (string.IsNullOrWhiteSpace(email))
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Please enter your registered email address.";
                return;
            }

            try
            {
                string query = "SELECT COUNT(1) FROM Users WHERE Email = @Email";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Email", email)
                };

                object result = DBHelper.ExecuteScalar(query, parameters);
                int count = Convert.ToInt32(result);

                if (count > 0)
                {
                    // Generate 6-digit OTP code
                    Random rnd = new Random();
                    string otpCode = rnd.Next(100000, 999999).ToString();

                    Session["ResetEmail"] = email;
                    Session["ResetOTP"] = otpCode;
                    Session["ResetExpiry"] = DateTime.Now.AddMinutes(10);

                    // Show step 2
                    pnlStep1.Visible = false;
                    pnlStep2.Visible = true;
                    pnlStep3.Visible = false;
                    pnlStep4.Visible = false;

                    lblMessage.CssClass = "success-msg";
                    lblMessage.Text = "Verification code generated! Your OTP is: " + otpCode + " (Valid for 10 minutes).";
                }
                else
                {
                    lblMessage.CssClass = "error-msg";
                    lblMessage.Text = "We could not find an account associated with " + email + ".";
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Database Error: " + ex.Message;
            }
        }

        protected void btnVerifyOTP_Click(object sender, EventArgs e)
        {
            string enteredOTP = txtOTP.Text.Trim();
            string expectedOTP = Session["ResetOTP"] as string;
            DateTime? expiry = Session["ResetExpiry"] as DateTime?;

            if (string.IsNullOrWhiteSpace(expectedOTP) || expiry == null || DateTime.Now > expiry.Value)
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Your verification OTP has expired. Please request a new code.";
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                return;
            }

            if (enteredOTP == expectedOTP)
            {
                Session["OTPVerified"] = true;
                lblMessage.CssClass = "success-msg";
                lblMessage.Text = "OTP verified successfully! Please enter your new password below.";

                pnlStep1.Visible = false;
                pnlStep2.Visible = false;
                pnlStep3.Visible = true;
                pnlStep4.Visible = false;
            }
            else
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Invalid OTP code. Please enter the correct 6-digit code.";
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            bool isVerified = Session["OTPVerified"] != null && (bool)Session["OTPVerified"];
            string email = Session["ResetEmail"] as string;

            if (!isVerified || string.IsNullOrWhiteSpace(email))
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Session expired. Please restart the password reset procedure.";
                pnlStep1.Visible = true;
                pnlStep2.Visible = false;
                pnlStep3.Visible = false;
                return;
            }

            string newPass = txtNewPassword.Text.Trim();
            string confPass = txtConfirmPassword.Text.Trim();

            if (string.IsNullOrWhiteSpace(newPass) || newPass.Length < 6)
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Password must be at least 6 characters long.";
                return;
            }

            if (newPass != confPass)
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Passwords do not match.";
                return;
            }

            try
            {
                string query = "UPDATE Users SET PasswordHash = @Password WHERE Email = @Email";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Password", newPass),
                    new SqlParameter("@Email", email)
                };

                int rows = DBHelper.ExecuteNonQuery(query, parameters);
                if (rows > 0)
                {
                    // Clear session tokens
                    Session.Remove("ResetEmail");
                    Session.Remove("ResetOTP");
                    Session.Remove("ResetExpiry");
                    Session.Remove("OTPVerified");

                    lblMessage.Text = string.Empty;
                    pnlStep1.Visible = false;
                    pnlStep2.Visible = false;
                    pnlStep3.Visible = false;
                    pnlStep4.Visible = true;
                }
                else
                {
                    lblMessage.CssClass = "error-msg";
                    lblMessage.Text = "Failed to update password. Please try again.";
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error-msg";
                lblMessage.Text = "Database Error: " + ex.Message;
            }
        }
    }
}
