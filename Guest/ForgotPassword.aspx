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
        .auth-desc { font-size: 13.5px; color: #64748b; line-height: 1.6; margin: 0 0 24px 0; }

        .auth-form-group { margin-bottom: 22px; }
        .auth-label { display: block; font-size: 13px; font-weight: 700; color: #1e293b; margin-bottom: 6px; }
        .auth-input-ctrl { width: 100%; padding: 12px 16px; border: 1px solid #e2e8f0; border-radius: 10px; font-size: 14px; background: #f8fafc; color: #0f172a; outline: none; transition: border-color 0.2s; box-sizing: border-box; }
        .auth-input-ctrl:focus { border-color: #0b63e5; background: #ffffff; box-shadow: 0 0 0 3px rgba(11,99,229,0.1); }

        /* Password input with show/hide toggle */
        .input-group-pass { position: relative; display: flex; align-items: center; }
        .input-group-pass .auth-input-ctrl { padding-right: 44px; }
        .pass-toggle-btn { position: absolute; right: 10px; background: none; border: none; cursor: pointer; color: #64748b; padding: 4px; display: flex; align-items: center; justify-content: center; border-radius: 6px; }
        .pass-toggle-btn:hover { color: #0b63e5; background: #f1f5f9; }

        .btn-auth-primary { 
            background: #0b63e5; 
            color: #ffffff; 
            width: 100%; 
            min-height: 48px; 
            padding: 13px 22px; 
            border: 2px solid #0b63e5; 
            border-radius: 12px; 
            font-size: 15px; 
            font-weight: 700; 
            cursor: pointer; 
            transition: all 0.25s ease-in-out; 
            box-shadow: 0 4px 14px rgba(11, 99, 229, 0.25); 
            display: inline-flex; 
            align-items: center; 
            justify-content: center; 
            gap: 8px; 
            text-decoration: none;
            box-sizing: border-box;
        }

        /* Hover state: changes blue background to white, with blue text & border */
        .btn-auth-primary:hover { 
            background: #ffffff !important; 
            color: #0b63e5 !important; 
            border: 2px solid #0b63e5 !important;
            box-shadow: 0 6px 20px rgba(11, 99, 229, 0.3) !important;
            transform: translateY(-2px);
        }
        .btn-auth-primary:hover .material-symbols-outlined,
        .btn-auth-primary:hover span {
            color: #0b63e5 !important;
        }
        .btn-auth-primary:active { 
            transform: translateY(0); 
        }

        /* Enhanced friendly final action button */
        .btn-final-action {
            background: #0b63e5 !important;
            color: #ffffff !important;
            border: 2px solid #0b63e5 !important;
            font-size: 15.5px !important;
            padding: 14px 28px !important;
            border-radius: 12px !important;
            box-shadow: 0 6px 18px rgba(11, 99, 229, 0.3);
        }
        .btn-final-action:hover {
            background: #ffffff !important;
            color: #0b63e5 !important;
            border: 2px solid #0b63e5 !important;
            box-shadow: 0 8px 24px rgba(11, 99, 229, 0.35) !important;
        }
        .btn-final-action:hover .material-symbols-outlined {
            color: #0b63e5 !important;
        }

        .link-action-btn {
            background: #eff6ff;
            color: #0b63e5 !important;
            border: 1px solid #bfdbfe;
            padding: 6px 14px;
            border-radius: 8px;
            font-size: 12.5px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.2s ease;
        }
        .link-action-btn:hover {
            background: #0b63e5 !important;
            color: #ffffff !important;
            border-color: #0b63e5 !important;
        }

        /* Success checkmark badge animation */
        .success-checkmark-wrapper {
            width: 72px;
            height: 72px;
            border-radius: 50%;
            background: #ecfdf5;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            box-shadow: 0 0 0 8px rgba(22,163,74,0.12);
            animation: pulseSuccess 2s infinite;
        }
        @keyframes pulseSuccess {
            0% { box-shadow: 0 0 0 0 rgba(22,163,74,0.25); }
            70% { box-shadow: 0 0 0 14px rgba(22,163,74,0); }
            100% { box-shadow: 0 0 0 0 rgba(22,163,74,0); }
        }

        /* Status Alert Banners */
        .status-alert { padding: 14px 18px; border-radius: 12px; font-size: 13px; line-height: 1.5; margin-bottom: 22px; display: block; }
        .status-success { background: #ecfdf5; border: 1px solid #a7f3d0; color: #065f46; font-weight: 600; }
        .status-error { background: #fef2f2; border: 1px solid #fecaca; color: #991b1b; font-weight: 600; }
        .status-warning { background: #fffbeb; border: 1px solid #fde68a; color: #92400e; font-weight: 600; }
        .error-msg { color: #dc2626; font-size: 12px; margin-top: 4px; display: block; font-weight: 600; }

        /* Step 2 Email Banner */
        .email-sent-badge { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px; padding: 12px 16px; margin-bottom: 20px; display: flex; align-items: center; justify-content: space-between; gap: 12px; }
        .email-sent-left { display: flex; align-items: center; gap: 10px; min-width: 0; }
        .email-sent-icon { width: 34px; height: 34px; border-radius: 8px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; flex-shrink: 0; }
        .email-sent-info { min-width: 0; }
        .email-sent-lbl { font-size: 10.5px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.5px; }
        .email-sent-val { font-size: 13.5px; font-weight: 800; color: #0f172a; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }

        /* Right Graphic Side */
        .auth-graphic-side { background: linear-gradient(135deg, #eef2ff 0%, #e0e7ff 100%); padding: 48px; display: flex; flex-direction: column; justify-content: center; position: relative; }
        .graphic-card-white { background: #ffffff; border-radius: 20px; padding: 32px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .graphic-icon-badge { width: 44px; height: 44px; border-radius: 12px; background: #0b63e5; color: #ffffff; display: flex; align-items: center; justify-content: center; margin-bottom: 20px; }
        .graphic-title { font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 10px 0; }
        .graphic-desc { font-size: 13px; color: #64748b; line-height: 1.6; margin: 0 0 24px 0; }

        .flow-step-list { list-style: none; padding: 0; margin: 0 0 24px 0; display: flex; flex-direction: column; gap: 12px; }
        .flow-step-item { display: flex; align-items: center; gap: 12px; font-size: 13px; font-weight: 600; color: #334155; }
        .flow-step-num { width: 24px; height: 24px; border-radius: 50%; background: #e2e8f0; color: #0f172a; display: flex; align-items: center; justify-content: center; font-size: 11px; font-weight: 800; }
        .flow-step-item.active .flow-step-num { background: #0b63e5; color: #ffffff; }
        .flow-step-item.completed .flow-step-num { background: #0b63e5; color: #ffffff; }
        .flow-step-item.completed { color: #0b63e5; }

        .graphic-stats-row { display: flex; gap: 16px; border-top: 1px solid #f1f5f9; padding-top: 16px; }
        .stat-box-small { background: #f8fafc; border-radius: 10px; padding: 10px 14px; flex: 1; border: 1px solid #e2e8f0; }
        .stat-lbl-sm { font-size: 10px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.5px; }
        .stat-val-sm { font-size: 14px; font-weight: 800; color: #0f172a; }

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

    <script type="text/javascript">
        function togglePassVisibility(inputId, iconId) {
            var input = document.getElementById(inputId);
            var icon = document.getElementById(iconId);
            if (input) {
                if (input.type === "password") {
                    input.type = "text";
                    if (icon) icon.innerText = "visibility_off";
                } else {
                    input.type = "password";
                    if (icon) icon.innerText = "visibility";
                }
            }
        }
    </script>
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
                    Enter your registered email address to receive a secure 6-digit One-Time Password (OTP) verification code.
                </p>

                <!-- Status Banner / Messages -->
                <asp:ValidationSummary ID="valSummary" runat="server" CssClass="status-alert status-error" HeaderText="Please resolve the following:" />
                <asp:Label ID="lblMessage" runat="server" Visible="false"></asp:Label>

                <!-- Step 1: Request OTP via Email -->
                <asp:Panel ID="pnlStep1" runat="server">
                    <div class="auth-form-group">
                        <label class="auth-label">Registered Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="auth-input-ctrl" placeholder="Enter the email address"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="Step1" ErrorMessage="Email address is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="Step1" ErrorMessage="Please enter a valid email address." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>
                    <asp:Button ID="btnCheckEmail" runat="server" Text="Send OTP Verification Code &rarr;" CssClass="btn-auth-primary" ValidationGroup="Step1" OnClick="btnCheckEmail_Click" />
                </asp:Panel>

                <!-- Step 2: Verify OTP Sent to Email -->
                <asp:Panel ID="pnlStep2" runat="server" Visible="false">
                    <div class="email-sent-badge">
                        <div class="email-sent-left">
                            <div class="email-sent-icon">
                                <span class="material-symbols-outlined" style="font-size: 18px;">mail</span>
                            </div>
                            <div class="email-sent-info">
                                <div class="email-sent-lbl">Verification Code Sent To</div>
                                <div class="email-sent-val">
                                    <asp:Label ID="lblTargetEmail" runat="server"></asp:Label>
                                </div>
                            </div>
                        </div>
                        <asp:LinkButton ID="btnChangeEmail" runat="server" Text="Change" OnClick="btnChangeEmail_Click" CausesValidation="false" CssClass="link-action-btn"></asp:LinkButton>
                    </div>

                    <div class="auth-form-group">
                        <label class="auth-label">Enter 6-Digit Verification OTP Code</label>
                        <asp:TextBox ID="txtOTP" runat="server" MaxLength="6" CssClass="auth-input-ctrl" placeholder="Enter the 6-digit OTP code" autocomplete="off" Style="letter-spacing: 4px; font-weight: 800; text-align: center; font-size: 20px; font-family: monospace;"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqOTP" runat="server" ControlToValidate="txtOTP" ValidationGroup="Step2" ErrorMessage="6-digit OTP code is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <div style="font-size: 12px; color: #64748b; margin-top: 6px;">
                            Please check your inbox (and spam/junk folder). The code is valid for 10 minutes.
                        </div>
                    </div>
                    <asp:Button ID="btnVerifyOTP" runat="server" Text="Verify OTP Code &rarr;" CssClass="btn-auth-primary" ValidationGroup="Step2" OnClick="btnVerifyOTP_Click" />
                    <div style="margin-top: 18px; text-align: center; display: flex; align-items: center; justify-content: center; gap: 10px;">
                        <span style="font-size: 12.5px; color: #64748b;">Didn't receive the email? </span>
                        <asp:LinkButton ID="btnResendOTP" runat="server" Text="Resend Code" OnClick="btnResendOTP_Click" CausesValidation="false" CssClass="link-action-btn"></asp:LinkButton>
                    </div>
                </asp:Panel>

                <!-- Step 3: Configure New Password -->
                <asp:Panel ID="pnlStep3" runat="server" Visible="false">
                    <div style="background: #eff6ff; border: 1px solid #bfdbfe; border-radius: 12px; padding: 12px 16px; margin-bottom: 20px; font-size: 13px; color: #1e40af; display: flex; align-items: flex-start; gap: 10px;">
                        <span class="material-symbols-outlined" style="font-size: 20px; color: #0b63e5; flex-shrink: 0;">lock_reset</span>
                        <div>
                            <strong>Create Your New Password</strong>
                            <div style="font-size: 12px; color: #3b82f6; margin-top: 2px;">
                                Must be at least 6 characters and different from your previously used password.
                            </div>
                        </div>
                    </div>

                    <div class="auth-form-group">
                        <label class="auth-label">New Password</label>
                        <div class="input-group-pass">
                            <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" CssClass="auth-input-ctrl" placeholder="Enter the new password"></asp:TextBox>
                            <button type="button" class="pass-toggle-btn" onclick="togglePassVisibility('<%= txtNewPassword.ClientID %>', 'iconNewPass')" title="Show/Hide Password">
                                <span id="iconNewPass" class="material-symbols-outlined" style="font-size: 20px;">visibility</span>
                            </button>
                        </div>
                        <asp:RequiredFieldValidator ID="reqNewPass" runat="server" ControlToValidate="txtNewPassword" ValidationGroup="Step3" ErrorMessage="New password is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="auth-form-group">
                        <label class="auth-label">Confirm New Password</label>
                        <div class="input-group-pass">
                            <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="auth-input-ctrl" placeholder="Enter the confirm password"></asp:TextBox>
                            <button type="button" class="pass-toggle-btn" onclick="togglePassVisibility('<%= txtConfirmPassword.ClientID %>', 'iconConfPass')" title="Show/Hide Password">
                                <span id="iconConfPass" class="material-symbols-outlined" style="font-size: 20px;">visibility</span>
                            </button>
                        </div>
                        <asp:RequiredFieldValidator ID="reqConfPass" runat="server" ControlToValidate="txtConfirmPassword" ValidationGroup="Step3" ErrorMessage="Confirm password is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CompareValidator ID="cmpPass" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtNewPassword" ValidationGroup="Step3" ErrorMessage="Passwords do not match." CssClass="error-msg" Display="Dynamic"></asp:CompareValidator>
                    </div>

                    <asp:Button ID="btnResetPassword" runat="server" Text="Save & Secure New Password &rarr;" CssClass="btn-auth-primary btn-final-action" ValidationGroup="Step3" OnClick="btnResetPassword_Click" />
                    
                    <div style="margin-top: 14px; text-align: center;">
                        <a href="SignIn.aspx" style="color: #64748b; font-size: 13px; font-weight: 600; text-decoration: none;">Cancel and return to Login</a>
                    </div>
                </asp:Panel>

                <!-- Step 4: Success Confirmation -->
                <asp:Panel ID="pnlStep4" runat="server" Visible="false" Style="text-align: center; padding: 24px 8px;">
                    <div class="success-checkmark-wrapper">
                        <span class="material-symbols-outlined" style="font-size: 38px;">check_circle</span>
                    </div>

                    <h3 style="font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 10px;">Password Updated Successfully!</h3>
                    <p style="font-size: 14px; color: #64748b; line-height: 1.6; margin: 0 auto 24px; max-width: 400px;">
                        Your password has been securely reset. You can now access your diagnostic companion, medical records, and health analytics with your new credentials.
                    </p>

                    <div style="margin-bottom: 20px;">
                        <a href="SignIn.aspx" id="btnFinalSignIn" class="btn-auth-primary btn-final-action" style="text-decoration: none; display: inline-flex; width: auto; min-width: 260px;">
                            <span class="material-symbols-outlined" style="font-size: 20px;">login</span>
                            Sign In with New Password &rarr;
                        </a>
                    </div>

                    <div style="font-size: 13px; color: #94a3b8; display: flex; align-items: center; justify-content: center; gap: 8px;">
                        <span class="material-symbols-outlined" style="font-size: 16px;">schedule</span>
                        Auto-redirecting to Sign In in <span id="countdownSec" style="font-weight: 800; color: #006970;">5</span> seconds...
                    </div>

                    <div style="margin-top: 16px;">
                        <a href="Home.aspx" style="color: #0b63e5; font-size: 13px; font-weight: 700; text-decoration: none;">
                            &larr; Return to Homepage
                        </a>
                    </div>

                    <script type="text/javascript">
                        (function () {
                            var timeLeft = 5;
                            var countdownEl = document.getElementById('countdownSec');
                            var timer = setInterval(function () {
                                timeLeft--;
                                if (countdownEl) countdownEl.innerText = timeLeft;
                                if (timeLeft <= 0) {
                                    clearInterval(timer);
                                    window.location.href = 'SignIn.aspx';
                                }
                            }, 1000);
                        })();
                    </script>
                </asp:Panel>
            </div>

            <!-- Right Graphic Side -->
            <div class="auth-graphic-side">
                <div class="graphic-card-white">
                    <div class="graphic-icon-badge">
                        <span class="material-symbols-outlined">verified_user</span>
                    </div>

                    <h3 class="graphic-title">Multi-Factor Verification</h3>
                    <p class="graphic-desc">
                        Our clinical security model verifies your identity using timed one-time passcodes delivered directly to your verified inbox.
                    </p>

                    <ul class="flow-step-list">
                        <li class="flow-step-item <%= pnlStep1.Visible ? "active" : "completed" %>">
                            <span class="flow-step-num"><%= pnlStep1.Visible ? "1" : "✓" %></span>
                            <span>Enter registered clinical email</span>
                        </li>
                        <li class="flow-step-item <%= pnlStep2.Visible ? "active" : (pnlStep3.Visible || pnlStep4.Visible ? "completed" : "") %>">
                            <span class="flow-step-num"><%= (pnlStep3.Visible || pnlStep4.Visible) ? "✓" : "2" %></span>
                            <span>Verify 6-digit OTP from your inbox</span>
                        </li>
                        <li class="flow-step-item <%= pnlStep3.Visible ? "active" : (pnlStep4.Visible ? "completed" : "") %>">
                            <span class="flow-step-num"><%= pnlStep4.Visible ? "✓" : "3" %></span>
                            <span>Configure and confirm new password</span>
                        </li>
                    </ul>

                    <div class="graphic-stats-row">
                        <div class="stat-box-small">
                            <div class="stat-lbl-sm">OTP LIFETIME</div>
                            <div class="stat-val-sm">10 Minutes</div>
                        </div>

                        <div class="stat-box-small">
                            <div class="stat-lbl-sm">DELIVERY</div>
                            <div class="stat-val-sm">Instant SMTP</div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
