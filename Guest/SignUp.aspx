<%@ Page Title="Sign Up" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="SignUp.aspx.cs" Inherits="MedicineAssistAI.Guest.SignUp" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .auth-page-wrap { display: flex; align-items: center; justify-content: center; min-height: calc(100vh - 160px); padding: 40px 20px; }
        .auth-card-container { display: grid; grid-template-columns: 1fr 1fr; width: 100%; max-width: 1000px; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 24px; overflow: hidden; box-shadow: 0 10px 30px rgba(0,0,0,0.04); }

        /* Left Graphic Side */
        .auth-graphic-side { background: linear-gradient(135deg, #eef2ff 0%, #e0e7ff 100%); padding: 48px; display: flex; flex-direction: column; justify-content: center; position: relative; }
        .graphic-card-white { background: #ffffff; border-radius: 20px; padding: 32px; box-shadow: 0 10px 25px rgba(0,0,0,0.05); }
        .graphic-icon-badge { width: 44px; height: 44px; border-radius: 12px; background: #0b63e5; color: #ffffff; display: flex; align-items: center; justify-content: center; margin-bottom: 20px; }
        .graphic-title { font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 10px 0; }
        .graphic-desc { font-size: 13px; color: #64748b; line-height: 1.6; margin: 0 0 24px 0; }

        .graphic-stats-row { display: flex; gap: 16px; border-top: 1px solid #f1f5f9; padding-top: 16px; }
        .stat-box-small { background: #f8fafc; border-radius: 10px; padding: 10px 14px; flex: 1; border: 1px solid #e2e8f0; }
        .stat-lbl-sm { font-size: 10px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.5px; }
        .stat-val-sm { font-size: 14px; font-weight: 800; color: #0f172a; }

        /* Right Form Side */
        .auth-form-side { padding: 48px; display: flex; flex-direction: column; justify-content: center; }
        .auth-brand-subtitle { font-size: 18px; font-weight: 800; color: #004bb5; margin-bottom: 24px; }
        .auth-brand-subtitle span { color: #00a896; }
        
        .auth-title { font-size: 28px; font-weight: 800; color: #0f172a; margin: 0 0 8px 0; }
        .auth-desc { font-size: 14px; color: #64748b; margin: 0 0 24px 0; }

        .auth-form-group { margin-bottom: 16px; }
        .auth-label { display: block; font-size: 13px; font-weight: 700; color: #1e293b; margin-bottom: 6px; }
        .auth-input-ctrl { width: 100%; padding: 12px 16px; border: 1px solid #e2e8f0; border-radius: 10px; font-size: 14px; background: #f8fafc; color: #0f172a; outline: none; transition: border-color 0.2s; box-sizing: border-box; }
        .auth-input-ctrl:focus { border-color: #0b63e5; background: #ffffff; }

        .auth-row-options { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; font-size: 13px; }
        .auth-checkbox-label { display: flex; align-items: center; gap: 8px; color: #475569; font-weight: 600; cursor: pointer; }
        .auth-link-forgot { color: #0b63e5; font-weight: 700; text-decoration: none; }

        .btn-auth-primary { background: #006970; color: #ffffff; width: 100%; min-height: 44px; padding: 14px; border: none; border-radius: 10px; font-size: 15px; font-weight: 700; cursor: pointer; transition: background 0.2s; box-shadow: 0 4px 12px rgba(0,105,112,0.25); display: inline-flex; align-items: center; justify-content: center; }
        .btn-auth-primary:hover { background: #00545a; }

        .auth-footer-text { text-align: center; margin-top: 20px; font-size: 13px; color: #64748b; }
        .auth-footer-text a { color: #0b63e5; font-weight: 700; text-decoration: none; padding: 6px 4px; display: inline-block; }

        .error-msg { color: #dc2626; font-size: 12px; margin-top: 4px; display: block; }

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
            <!-- Left Graphic Side -->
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

            <!-- Right Form Side -->
            <div class="auth-form-side">
                <div class="auth-brand-subtitle">MedAssist <span>AI</span></div>

                <h1 class="auth-title">Create Account</h1>
                <p class="auth-desc">Enter your credentials to access your clinical dashboard.</p>

                <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error-msg" HeaderText="Please resolve the following:" />
                <asp:Label ID="lblMessage" runat="server" CssClass="error-msg" Font-Bold="true" Style="margin-bottom:12px;"></asp:Label>

                <div class="auth-form-group">
                    <label class="auth-label">Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="auth-input-ctrl" placeholder="Enter Full Name"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="auth-form-group">
                    <label class="auth-label">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="auth-input-ctrl" placeholder="Enter Email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                </div>

                <div class="auth-form-group">
                    <label class="auth-label">Password</label>
                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="auth-input-ctrl" placeholder="&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <div class="auth-form-group">
                    <label class="auth-label">Confirm Password</label>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="auth-input-ctrl" placeholder="&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;&#8226;"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqConfirmPassword" runat="server" ControlToValidate="txtConfirmPassword" ErrorMessage="Confirm Password is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:CompareValidator ID="cmpPassword" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword" ErrorMessage="Passwords do not match." CssClass="error-msg" Display="Dynamic"></asp:CompareValidator>
                </div>

                <div class="auth-row-options">
                    <label class="auth-checkbox-label">
                        <input type="checkbox" checked="checked" /> Remember Me
                    </label>
                    <a href="ForgotPassword.aspx" class="auth-link-forgot">Forgot Password?</a>
                </div>

                <asp:Button ID="btnSignUp" runat="server" Text="Create Account" CssClass="btn-auth-primary" OnClick="btnSignUp_Click" />

                <div class="auth-footer-text">
                    Already have an account? <a href="SignIn.aspx">Sign In</a>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
