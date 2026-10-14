<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="MedicineAssistAI.Guest.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-page-wrap { display: flex; align-items: center; justify-content: center; min-height: calc(100vh - 160px); padding: 40px 20px; }
        .auth-card-container { display: grid; grid-template-columns: 1fr 1fr; width: 100%; max-width: 1000px; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 24px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.04); }

        /* Left Form Side */
        .auth-form-side { padding: 48px; display: flex; flex-direction: column; justify-content: center; }
        .auth-brand-subtitle { font-size: 18px; font-weight: 800; color: #004bb5; margin-bottom: 16px; }
        .auth-brand-subtitle span { color: #00a896; }

        .auth-back-link { display: inline-flex; align-items: center; gap: 6px; font-size: 13px; font-weight: 700; color: #0b63e5; text-decoration: none; margin-bottom: 20px; }
        .auth-back-link:hover { text-decoration: underline; }
        
        .auth-title { font-size: 28px; font-weight: 800; color: #0f172a; margin: 0 0 8px 0; }
        .auth-desc { font-size: 13.5px; color: #64748b; line-height: 1.6; margin: 0 0 28px 0; }

        .auth-form-group { margin-bottom: 24px; }
        .auth-label { display: block; font-size: 13px; font-weight: 700; color: #1e293b; margin-bottom: 6px; }
        .auth-input-ctrl { width: 100%; padding: 12px 16px; border: 1px solid #e2e8f0; border-radius: 10px; font-size: 14px; background: #f8fafc; color: #0f172a; outline: none; transition: border-color 0.2s; box-sizing: border-box; }
        .auth-input-ctrl:focus { border-color: #0b63e5; background: #ffffff; }

        .btn-auth-primary { background: #006970; color: #ffffff; width: 100%; min-height: 44px; padding: 14px; border: none; border-radius: 10px; font-size: 15px; font-weight: 700; cursor: pointer; transition: background 0.2s; box-shadow: 0 4px 12px rgba(0,105,112,0.25); display: flex; align-items: center; justify-content: center; gap: 8px; }
        .btn-auth-primary:hover { background: #00545a; }

        /* Right Graphic Side */
        .auth-graphic-side { background: linear-gradient(135deg, #eef2ff 0%, #e0e7ff 100%); padding: 48px; display: flex; flex-direction: column; justify-content: center; position: relative; }
        .graphic-card-white { background: #ffffff; border-radius: 20px; padding: 32px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .graphic-icon-badge { width: 44px; height: 44px; border-radius: 12px; background: #0b63e5; color: #ffffff; display: flex; align-items: center; justify-content: center; margin-bottom: 20px; }
        .graphic-title { font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 10px 0; }
        .graphic-desc { font-size: 13px; color: #64748b; line-height: 1.6; margin: 0 0 24px 0; }

        .graphic-stats-row { display: flex; gap: 16px; border-top: 1px solid #f1f5f9; padding-top: 16px; }
        .stat-box-small { background: #f8fafc; border-radius: 10px; padding: 10px 14px; flex: 1; border: 1px solid #e2e8f0; }
        .stat-lbl-sm { font-size: 10px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.5px; }
        .stat-val-sm { font-size: 14px; font-weight: 800; color: #0f172a; }

        .error-msg { color: #dc2626; font-size: 12px; margin-top: 4px; display: block; }
        .success-msg { color: #16a34a; font-size: 13px; font-weight: 700; margin-bottom: 16px; display: block; }

        @media (max-width: 992px) {
            .auth-card-container { grid-template-columns: 1fr; max-width: 520px; }
            .auth-graphic-side { display: none; }
        }

        @media (max-width: 576px) {
            .auth-page-wrap { padding: 20px 12px; min-height: auto; }
            .auth-form-side { padding: 32px 20px; }
            .auth-title { font-size: 24px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="auth-page-wrap">
        <div class="auth-card-container">
            <!-- Left Form Side -->
            <div class="auth-form-side">
                <div class="auth-brand-subtitle">MedAssist <span>AI</span></div>

                <a href="SignIn.aspx" class="auth-back-link">
                    <span class="material-symbols-outlined" style="font-size:16px;">arrow_back</span>
                    Back to Login
                </a>

                <h1 class="auth-title">Reset Password</h1>
                <p class="auth-desc">
                    Enter your clinical email address associated with your account, verify via OTP code, and configure your new secure password.
                </p>

                <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error-msg" HeaderText="Please resolve the following:" />
                <asp:Label ID="lblMessage" runat="server" CssClass="success-msg"></asp:Label>

                <!-- Step 1: Request OTP -->
                <asp:Panel ID="pnlStep1" runat="server">
                    <div class="auth-form-group">
                        <label class="auth-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="auth-input-ctrl" placeholder="youremail@example.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="Step1" ErrorMessage="Email is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="Step1" ErrorMessage="Invalid email format." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>
                    <asp:Button ID="btnCheckEmail" runat="server" Text="Send OTP Verification Code &rarr;" CssClass="btn-auth-primary" ValidationGroup="Step1" OnClick="btnCheckEmail_Click" />
                </asp:Panel>

                <!-- Step 2: Verify OTP -->
                <asp:Panel ID="pnlStep2" runat="server" Visible="false">
                    <div class="auth-form-group">
                        <label class="auth-label">Enter 6-Digit OTP Code</label>
                        <asp:TextBox ID="txtOTP" runat="server" MaxLength="6" CssClass="auth-input-ctrl" placeholder="e.g. 123456" Style="letter-spacing: 4px; font-weight: 800; text-align: center; font-size: 18px;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqOTP" runat="server" ControlToValidate="txtOTP" ValidationGroup="Step2" ErrorMessage="OTP code is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                    <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify OTP Code &rarr;" CssClass="btn-auth-primary" ValidationGroup="Step2" OnClick="btnVerifyOTP_Click" />
                    <div style="margin-top: 14px; text-align: center;">
                        <asp:LinkButton ID="btnResendOTP" runat="server" Text="Resend Verification Code" OnClick="btnResendOTP_Click" Style="color: #0b63e5; font-size: 13px; font-weight: 700; text-decoration: none;"></asp:LinkButton>
                    </div>
                </asp:Panel>

                <!-- Step 3: New Password -->
                <asp:Panel ID="pnlStep3" runat="server" Visible="false">
                    <div class="auth-form-group">
                        <label class="auth-label">New Password</label>
                        <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="auth-input-ctrl" placeholder="Minimum 6 characters"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqNewPass" runat="server" ControlToValidate="txtNewPassword" ValidationGroup="Step3" ErrorMessage="New password is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>
                    <div class="auth-form-group">
                        <label class="auth-label">Confirm New Password</label>
                        <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="auth-input-ctrl" placeholder="Re-type new password"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqConfPass" runat="server" ControlToValidate="txtConfirmPassword" ValidationGroup="Step3" ErrorMessage="Confirm password is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cmpPass" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" ValidationGroup="Step3" ErrorMessage="Passwords do not match." CssClass="error-msg" Display="Dynamic"></asp:CompareValidator>
                    </div>
                    <asp:Button ID="btnResetPassword" runat="server" Text="Update Password &rarr;" CssClass="btn-auth-primary" ValidationGroup="Step3" OnClick="btnResetPassword_Click" />
                </asp:Panel>

                <!-- Step 4: Success -->
                <asp:Panel ID="pnlStep4" runat="server" Visible="false" Style="text-align: center; padding: 20px 0;">
                    <div style="width: 56px; height: 56px; border-radius: 50%; background: #ecfdf5; color: #16a34a; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px;">
                        <span class="material-symbols-outlined" style="font-size: 32px;">check_circle</span>
                    </div>
                    <h3 style="font-size: 20px; font-weight: 800; color: #0f172a; margin: 0 0 8px;">Password Updated!</h3>
                    <p style="font-size: 13.5px; color: #64748b; margin: 0 0 24px;">Your password has been successfully reset. You can now log into your account.</p>
                    <a href="SignIn.aspx" class="btn-auth-primary" style="text-decoration: none;">Proceed to Sign In &rarr;</a>
                </asp:Panel>
            </div>

            <!-- Right Graphic Side -->
            <div class="auth-graphic-side">
                <div class="graphic-card-white">
                    <div class="graphic-icon-badge">
                        <span class="material-symbols-outlined">security</span>
                    </div>

                    <h3 class="graphic-title">Secure Clinical Intelligence</h3>
                    <p class="graphic-desc">
                        Access our next-generation AI diagnostic companion, protected by institutional-grade encryption and HIPAA-compliant data silos. Precision medicine starts with secure data.
                    </p>

                    <div class="graphic-stats-row">
                        <div class="stat-box-small">
                            <div class="stat-lbl-sm">UPTIME</div>
                            <div class="stat-val-sm">99.9%</div>
                        </div>

                        <div class="stat-box-small">
                            <div class="stat-lbl-sm">DATA SYNC</div>
                            <div class="stat-val-sm">Real-time</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
