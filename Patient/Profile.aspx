<%@ Page Title="My Profile & Family Hub" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="MedicineAssistAI.Patient.PatientProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-page-grid {
            display: flex;
            flex-direction: column;
            gap: 28px;
        }

        /* Top Header Grid */
        .profile-top-grid {
            display: grid;
            grid-template-columns: 1fr 300px;
            gap: 24px;
        }

        .user-hero-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px 28px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.02);
        }

        .user-hero-left {
            display: flex;
            align-items: center;
            gap: 20px;
        }

        .user-avatar-wrap {
            position: relative;
            width: 80px;
            height: 80px;
        }

        .user-avatar-img {
            width: 100%;
            height: 100%;
            border-radius: 50%;
            object-fit: cover;
            background: #0b63e5;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 28px;
            font-weight: 800;
        }

        .user-edit-icon {
            position: absolute;
            bottom: 0;
            right: 0;
            width: 26px;
            height: 26px;
            background: #0b63e5;
            color: #ffffff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 2px solid #ffffff;
            cursor: pointer;
        }

        .user-name-title {
            font-size: 24px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 4px 0;
        }

        .user-meta-sub {
            font-size: 13px;
            color: #64748b;
            margin: 0 0 8px 0;
        }

        .user-tags-row {
            display: flex;
            gap: 12px;
            font-size: 12px;
            color: #475569;
        }

        .btn-export-pdf-link {
            font-size: 13px;
            font-weight: 700;
            color: #0b63e5;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            cursor: pointer;
        }

        /* Passport Progress Card */
        .passport-progress-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.02);
        }

        .passport-progress-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 12px;
        }

        .passport-title { font-size: 13px; font-weight: 700; color: #64748b; }
        .passport-percent { font-size: 16px; font-weight: 800; color: #0b63e5; }

        .progress-bar-wrap-bg {
            width: 100%;
            height: 8px;
            background: #e2e8f0;
            border-radius: 10px;
            overflow: hidden;
        }
        .progress-bar-fill-blue {
            height: 100%;
            background: #0b63e5;
            border-radius: 10px;
        }

        /* Vitals Cards 4 Grid */
        .vitals-4-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .vital-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px;
            display: flex;
            align-items: center;
            gap: 16px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .vital-icon-box {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: #fef2f2;
            color: #ef4444;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .vital-label { font-size: 11px; font-weight: 700; color: #94a3b8; text-transform: uppercase; margin-bottom: 2px; }
        .vital-val { font-size: 20px; font-weight: 800; color: #0f172a; }

        /* Middle 2 Columns */
        .profile-middle-grid {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 24px;
        }

        .summary-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .card-header-title {
            font-size: 15px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 20px 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .appt-item-row {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 16px;
        }

        .date-badge-box {
            width: 48px;
            height: 48px;
            border-radius: 12px;
            background: #eff6ff;
            color: #0b63e5;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            line-height: 1;
            flex-shrink: 0;
        }
        .date-badge-box .day-num { font-size: 18px; }
        .date-badge-box .month-lbl { font-size: 9px; text-transform: uppercase; margin-top: 2px; }

        .appt-title { font-size: 14px; font-weight: 800; color: #0f172a; margin: 0 0 2px 0; }
        .appt-sub { font-size: 11px; color: #64748b; margin: 0; }

        /* Insurance Card */
        .insurance-card-blue {
            background: linear-gradient(135deg, #0b63e5 0%, #0047ab 100%);
            border-radius: 16px;
            padding: 24px;
            color: #ffffff;
            margin-bottom: 20px;
            box-shadow: 0 4px 14px rgba(11, 99, 229, 0.3);
        }

        .insurance-logo-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .insurance-plan-title { font-size: 14px; font-weight: 800; margin-bottom: 16px; letter-spacing: 0.5px; }
        .insurance-meta-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; font-size: 11px; }

        /* Personal Info Form Box */
        .info-form-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 28px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .form-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
        }

        .form-grid-2 {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .form-grid-3 {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr;
            gap: 20px;
            margin-bottom: 20px;
        }

        .field-lbl { font-size: 11px; font-weight: 700; color: #64748b; margin-bottom: 6px; display: block; }
        .input-pill { width: 100%; padding: 12px 16px; border: 1px solid #f1f5f9; background: #f8fafc; border-radius: 10px; font-size: 14px; font-weight: 600; color: #1e293b; box-sizing: border-box; outline: none; }
        .input-pill:focus { border-color: #0b63e5; background: #ffffff; }

        .btn-save-details {
            background: #eff6ff;
            color: #0b63e5;
            border: none;
            padding: 10px 20px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-save-details:hover { background: #dbeafe; }

        /* Family Hub Section */
        .family-hub-section { margin-top: 12px; }
        .family-hub-title { font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; }
        .family-hub-sub { font-size: 14px; color: #64748b; margin: 0 0 24px 0; }

        .family-cards-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .family-member-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            position: relative;
        }

        .family-avatar-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
        }

        .fam-avatar-img {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            background: #0b63e5;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
        }

        .fam-name { font-size: 16px; font-weight: 800; color: #0f172a; margin: 0; }
        .badge-relation { font-size: 10px; font-weight: 800; padding: 2px 8px; border-radius: 4px; background: #dbeafe; color: #1d4ed8; text-transform: uppercase; }

        .fam-status-row {
            display: flex;
            justify-content: space-between;
            font-size: 12px;
            margin-bottom: 12px;
        }

        .btn-switch-profile {
            width: 100%;
            background: #ffffff;
            border: 1px solid #cbd5e1;
            color: #0b63e5;
            padding: 9px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            margin-top: 16px;
        }
        .btn-switch-profile:hover { background: #eff6ff; border-color: #0b63e5; }

        .add-family-card {
            border: 2px dashed #cbd5e1;
            background: #f8fafc;
            border-radius: 20px;
            padding: 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
        }
        .add-family-card:hover { border-color: #0b63e5; background: #eff6ff; }
        .btn-save-details, .btn-switch-profile { min-height: 44px; display: inline-flex; align-items: center; justify-content: center; }

        @media (max-width: 992px) {
            .profile-top-grid { grid-template-columns: 1fr; }
            .vitals-4-grid { grid-template-columns: repeat(2, 1fr); }
            .profile-middle-grid { grid-template-columns: 1fr; }
            .family-cards-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 768px) {
            .user-hero-card { flex-direction: column; align-items: flex-start; gap: 16px; }
            .form-grid-2 { grid-template-columns: 1fr; }
            .form-grid-3 { grid-template-columns: 1fr; }
        }

        @media (max-width: 576px) {
            .vitals-4-grid { grid-template-columns: 1fr; }
            .family-cards-grid { grid-template-columns: 1fr; }
            .user-name-title { font-size: 20px; }
            .user-hero-left { flex-direction: column; align-items: flex-start; }
            .info-form-card, .summary-card, .passport-progress-card { padding: 18px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <asp:ValidationSummary ID="valSummary" runat="server" ValidationGroup="PatientProfileGroup" CssClass="error" HeaderText="Please fix the following errors:" />
    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <div class="profile-page-grid">
        <!-- Top Hero Grid -->
        <div class="profile-top-grid">
            <!-- User Header Card -->
            <div class="user-hero-card">
                <div class="user-hero-left">
                    <div class="user-avatar-wrap">
                        <div class="user-avatar-img"><asp:Label ID="lblHeroAvatar" runat="server" Text="R"></asp:Label></div>
                        <div class="user-edit-icon" title="Edit Profile Picture">
                            <span class="material-symbols-outlined" style="font-size: 14px;">edit</span>
                        </div>
                    </div>
                    <div>
                        <h2 class="user-name-title"><asp:Label ID="lblHeroName" runat="server" Text="Patient"></asp:Label></h2>
                        <p class="user-meta-sub"><asp:Label ID="lblHeroMeta" runat="server" Text=""></asp:Label></p>
                        <div class="user-tags-row" style="display:flex;align-items:center;gap:12px;flex-wrap:wrap;">
                            <span><span class="material-symbols-outlined" style="font-size: 14px; vertical-align: middle; color: #0b63e5;">location_on</span> <asp:Label ID="lblHeroLocation" runat="server" Text="-"></asp:Label></span>
                            <span><span class="material-symbols-outlined" style="font-size: 14px; vertical-align: middle; color: #0b63e5;">verified_user</span> ID: <asp:Label ID="lblHeroID" runat="server" Text="-"></asp:Label></span>
                            <asp:Panel ID="pnlStatusBadge" runat="server" style="display:inline-flex;align-items:center;gap:6px;">
                                <asp:Label ID="lblAccountStatus" runat="server" style="padding:3px 10px;border-radius:12px;font-size:11px;font-weight:700;background:#ecfdf5;color:#16a34a;" Text="Active"></asp:Label>
                                <asp:Button ID="btnVerifyEmail" runat="server" Text="Verify Email" CausesValidation="false" OnClick="btnVerifyEmail_Click" style="background:#eff6ff;color:#0b63e5;border:1px solid #bfdbfe;border-radius:12px;padding:2px 8px;font-size:11px;font-weight:700;cursor:pointer;" />
                            </asp:Panel>
                        </div>
                    </div>
                </div>

                <a href="#" class="btn-export-pdf-link" onclick="downloadPatientProfilePDF(); return false;">
                    <span class="material-symbols-outlined" style="font-size: 18px;">download</span>
                    <span>Export PDF</span>
                </a>
            </div>

            <!-- Health Passport Progress Card -->
            <div class="passport-progress-card">
                <div class="passport-progress-header">
                    <span class="passport-title">Health Passport</span>
                    <span class="passport-percent">85% Complete</span>
                </div>
                <div class="progress-bar-wrap-bg">
                    <div class="progress-bar-fill-blue" style="width: 85%;"></div>
                </div>
            </div>
        </div>

        <!-- Vitals Cards (4 Columns) -->
        <div class="vitals-4-grid">
            <div class="vital-card">
                <div class="vital-icon-box">
                    <span class="material-symbols-outlined">water_drop</span>
                </div>
                <div>
                    <div class="vital-label">Blood Group</div>
                    <div class="vital-val"><asp:Label ID="lblVitalBlood" runat="server" Text="-"></asp:Label></div>
                </div>
            </div>

            <div class="vital-card">
                <div class="vital-icon-box" style="background:#f0fdf4;color:#16a34a;">
                    <span class="material-symbols-outlined">height</span>
                </div>
                <div>
                    <div class="vital-label">Height</div>
                    <div class="vital-val"><asp:Label ID="lblVitalHeight" runat="server" Text="-"></asp:Label></div>
                </div>
            </div>

            <div class="vital-card">
                <div class="vital-icon-box" style="background:#eff6ff;color:#0b63e5;">
                    <span class="material-symbols-outlined">scale</span>
                </div>
                <div>
                    <div class="vital-label">Weight</div>
                    <div class="vital-val"><asp:Label ID="lblVitalWeight" runat="server" Text="-"></asp:Label></div>
                </div>
            </div>

            <div class="vital-card">
                <div class="vital-icon-box" style="background:#f0fdf4;color:#16a34a;">
                    <span class="material-symbols-outlined">analytics</span>
                </div>
                <div>
                    <div class="vital-label">BMI</div>
                    <div class="vital-val"><asp:Label ID="lblVitalBMI" runat="server" Text="-"></asp:Label></div>
                </div>
            </div>
        </div>

        <!-- Middle 2 Columns -->
        <div class="profile-middle-grid">
            <!-- Left: Family Health Summary -->
            <div class="summary-card">
                <h3 class="card-header-title">
                    <span class="material-symbols-outlined" style="color:#0b63e5;">calendar_month</span>
                    Family Health Summary
                </h3>

                <div class="appt-item-row">
                    <div class="date-badge-box">
                        <span class="day-num">12</span>
                        <span class="month-lbl">OCT</span>
                    </div>
                    <div>
                        <h4 class="appt-title">Maya's Dentist Appointment</h4>
                        <p class="appt-sub">Clinical Excellence &bull; Dental Care &bull; 09:00 AM</p>
                    </div>
                </div>

                <div class="appt-item-row" style="margin-bottom:24px;">
                    <div class="date-badge-box">
                        <span class="day-num">15</span>
                        <span class="month-lbl">OCT</span>
                    </div>
                    <div>
                        <h4 class="appt-title">David's Blood Work</h4>
                        <p class="appt-sub">City General Hospital &bull; 07:30 AM</p>
                    </div>
                </div>

                <div style="border-top:1px solid #f1f5f9;padding-top:16px;">
                    <div style="font-size:10px;font-weight:800;color:#94a3b8;letter-spacing:0.6px;margin-bottom:12px;">SHARED REMINDERS</div>
                    <ul style="list-style:none;padding:0;margin:0;font-size:12px;color:#334155;display:flex;flex-direction:column;gap:8px;">
                        <li style="display:flex;align-items:center;gap:8px;">
                            <span style="width:6px;height:6px;border-radius:50%;background:#16a34a;"></span>
                            Flu shots for all family members due this month.
                        </li>
                        <li style="display:flex;align-items:center;gap:8px;">
                            <span style="width:6px;height:6px;border-radius:50%;background:#0b63e5;"></span>
                            Update Sarah's allergy list for school records.
                        </li>
                    </ul>
                </div>
            </div>

            <!-- Right: Insurance Details -->
            <div class="summary-card">
                <h3 class="card-header-title" style="margin-bottom:16px;">
                    <span class="material-symbols-outlined" style="color:#0b63e5;">verified_user</span>
                    INSURANCE DETAILS
                </h3>

                <div class="insurance-card-blue">
                    <div class="insurance-logo-row">
                        <span style="font-size:18px;font-weight:800;">BlueShield</span>
                        <span class="material-symbols-outlined">contactless</span>
                    </div>
                    <div style="font-size:10px;font-weight:700;opacity:0.8;margin-bottom:2px;">PLAN NAME</div>
                    <div class="insurance-plan-title">Platinum PPO</div>

                    <div class="insurance-meta-grid">
                        <div>
                            <div style="opacity:0.8;">GROUP #</div>
                            <div style="font-weight:800;">BS-99120</div>
                        </div>
                        <div>
                            <div style="opacity:0.8;">MEMBER ID</div>
                            <div style="font-weight:800;">9982-1102-AQ</div>
                        </div>
                    </div>
                </div>

                <div style="font-size:12px;margin-bottom:12px;">
                    <div style="display:flex;justify-content:space-between;color:#64748b;margin-bottom:4px;">
                        <span>Deductible</span>
                        <span style="font-weight:700;color:#0f172a;">$500.00 / $2,000.00</span>
                    </div>
                    <div class="progress-bar-wrap-bg" style="height:6px;">
                        <div class="progress-bar-fill-blue" style="width:25%;background:#16a34a;"></div>
                    </div>
                </div>

                <div style="display:flex;justify-content:space-between;font-size:12px;color:#64748b;">
                    <span>Co-pay (Primary)</span>
                    <span style="font-weight:700;color:#0f172a;">$20.00</span>
                </div>
            </div>
        </div>

        <!-- Personal Info Form Card -->
        <div class="info-form-card">
            <div class="form-header-row">
                <h3 class="card-header-title" style="margin:0;">
                    <span class="material-symbols-outlined" style="color:#0b63e5;">person</span>
                    Profile & Personal Information
                </h3>
                <asp:Button ID="btnUpdate" runat="server" Text="Save Details" ValidationGroup="PatientProfileGroup" CssClass="btn-save-details" OnClick="btnUpdate_Click" />
            </div>

            <div class="form-grid-2">
                <div>
                    <label class="field-lbl">Full Name</label>
                    <asp:TextBox ID="txtName" runat="server" CssClass="input-pill"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ValidationGroup="PatientProfileGroup" ErrorMessage="Name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>
                <div>
                    <label class="field-lbl">Date of Birth</label>
                    <asp:TextBox ID="txtDOB" runat="server" CssClass="input-pill" TextMode="Date"></asp:TextBox>
                </div>
            </div>

            <div class="form-grid-2">
                <div>
                    <label class="field-lbl">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="input-pill" ReadOnly="true"></asp:TextBox>
                </div>
                <div>
                    <label class="field-lbl">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="input-pill"></asp:TextBox>
                </div>
            </div>

            <div class="form-grid-3">
                <div>
                    <label class="field-lbl">Blood Group</label>
                    <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="input-pill">
                        <asp:ListItem Text="Select" Value=""></asp:ListItem>
                        <asp:ListItem Text="A+" Value="A+"></asp:ListItem>
                        <asp:ListItem Text="A-" Value="A-"></asp:ListItem>
                        <asp:ListItem Text="B+" Value="B+"></asp:ListItem>
                        <asp:ListItem Text="B-" Value="B-"></asp:ListItem>
                        <asp:ListItem Text="O+" Value="O+"></asp:ListItem>
                        <asp:ListItem Text="O-" Value="O-"></asp:ListItem>
                        <asp:ListItem Text="AB+" Value="AB+"></asp:ListItem>
                        <asp:ListItem Text="AB-" Value="AB-"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div>
                    <label class="field-lbl">Height (cm)</label>
                    <asp:TextBox ID="txtHeightInput" runat="server" CssClass="input-pill" placeholder="e.g. 182"></asp:TextBox>
                </div>
                <div>
                    <label class="field-lbl">Weight (kg)</label>
                    <asp:TextBox ID="txtWeightInput" runat="server" CssClass="input-pill" placeholder="e.g. 78"></asp:TextBox>
                </div>
            </div>

            <div class="form-grid-2">
                <div>
                    <label class="field-lbl">Gender</label>
                    <asp:DropDownList ID="ddlGender" runat="server" CssClass="input-pill">
                        <asp:ListItem Text="Select" Value=""></asp:ListItem>
                        <asp:ListItem Text="Male" Value="Male"></asp:ListItem>
                        <asp:ListItem Text="Female" Value="Female"></asp:ListItem>
                        <asp:ListItem Text="Other" Value="Other"></asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div>
                    <label class="field-lbl">Home Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="input-pill" placeholder="Your home address"></asp:TextBox>
                </div>
            </div>

            <div class="form-grid-2">
                <div>
                    <label class="field-lbl">Emergency Contact Name</label>
                    <asp:TextBox ID="txtEmergencyName" runat="server" CssClass="input-pill" placeholder="e.g. Jane Doe"></asp:TextBox>
                </div>
                <div>
                    <label class="field-lbl">Emergency Contact Phone</label>
                    <asp:TextBox ID="txtEmergencyPhone" runat="server" CssClass="input-pill" placeholder="e.g. +91 9876543210"></asp:TextBox>
                </div>
            </div>
        </div>

        <!-- Family Hub Section -->
        <div class="family-hub-section">
            <h2 class="family-hub-title">Family Hub</h2>
            <p class="family-hub-sub">Manage health profiles and shared medical history for your loved ones.</p>

            <div class="family-cards-grid">
                <!-- Member 1 -->
                <div class="family-member-card">
                    <div>
                        <div class="family-avatar-header">
                            <div class="fam-avatar-img">R</div>
                            <div>
                                <h4 class="fam-name">Riya</h4>
                                <span class="badge-relation" style="background:#dcfce7;color:#15803d;">PRIMARY ACCOUNT</span>
                            </div>
                        </div>

                        <div class="fam-status-row">
                            <span style="color:#64748b;">Daily Medications</span>
                            <span style="font-weight:700;color:#16a34a;">All Taken</span>
                        </div>
                        <div class="fam-status-row">
                            <span style="color:#64748b;">Lab Results</span>
                            <span style="font-weight:700;color:#64748b;">No Pending</span>
                        </div>
                    </div>

                    <a href="#" class="btn-switch-profile" onclick="showToast('Switching to Riya\'s profile...'); return false;">Switch to Profile</a>
                </div>

                <!-- Member 2 -->
                <div class="family-member-card">
                    <div>
                        <div class="family-avatar-header">
                            <div class="fam-avatar-img" style="background:#64748b;">D</div>
                            <div>
                                <h4 class="fam-name">Deep</h4>
                                <span class="badge-relation" style="background:#f1f5f9;color:#475569;">SPOUSE</span>
                            </div>
                        </div>

                        <div class="fam-status-row">
                            <span style="color:#64748b;">Daily Medications</span>
                            <span style="font-weight:700;color:#dc2626;">2 Missed</span>
                        </div>
                        <div class="fam-status-row">
                            <span style="color:#64748b;">Pending Report</span>
                            <span style="font-weight:700;color:#0b63e5;">Ready</span>
                        </div>
                    </div>

                    <a href="#" class="btn-switch-profile" onclick="showToast('Switching to Deep\'s profile...'); return false;">Switch to Profile</a>
                </div>

                <!-- Member 3 -->
                <div class="family-member-card">
                    <div>
                        <div class="family-avatar-header">
                            <div class="fam-avatar-img" style="background:#006970;">K</div>
                            <div>
                                <h4 class="fam-name">Kanhai</h4>
                                <span class="badge-relation" style="background:#f0fdf4;color:#16a34a;">DAUGHTER</span>
                            </div>
                        </div>

                        <div class="fam-status-row">
                            <span style="color:#64748b;">Immunization</span>
                            <span style="font-weight:700;color:#16a34a;">Up to Date</span>
                        </div>
                        <div class="fam-status-row">
                            <span style="color:#64748b;">Next Checkup</span>
                            <span style="font-weight:700;color:#64748b;">In 12 Days</span>
                        </div>
                    </div>

                    <a href="#" class="btn-switch-profile" onclick="showToast('Switching to Kanhai\'s profile...'); return false;">Switch to Profile</a>
                </div>

                <!-- Dynamic Extra Family Members -->
                <asp:Repeater ID="rptFamilyMembers" runat="server" OnItemCommand="rptFamilyMembers_ItemCommand">
                    <ItemTemplate>
                        <div class="family-member-card">
                            <div>
                                <div class="family-avatar-header">
                                    <div class="fam-avatar-img" style="background:#0284c7;"><%# Eval("Avatar") %></div>
                                    <div style="flex:1;">
                                        <h4 class="fam-name"><%# Server.HtmlEncode(Eval("FullName").ToString()) %></h4>
                                        <span class="badge-relation" style="background:#eff6ff;color:#0b63e5;"><%# Server.HtmlEncode(Eval("Relationship").ToString().ToUpper()) %></span>
                                    </div>
                                    <asp:LinkButton ID="btnRemoveFamily" runat="server" CommandName="DeleteFamily" CommandArgument='<%# Eval("MemberID") %>' CausesValidation="false" title="Remove member" style="color:#94a3b8;text-decoration:none;">
                                        <span class="material-symbols-outlined" style="font-size:18px;">delete</span>
                                    </asp:LinkButton>
                                </div>
                                <div class="fam-status-row">
                                    <span style="color:#64748b;">DOB / Condition</span>
                                    <span style="font-weight:700;color:#0f172a;"><%# Server.HtmlEncode(Eval("Notes").ToString()) %></span>
                                </div>
                                <div class="fam-status-row">
                                    <span style="color:#64748b;">Record Status</span>
                                    <span style="font-weight:700;color:#16a34a;">Linked</span>
                                </div>
                            </div>
                            <a href="#" class="btn-switch-profile" onclick="showToast('Active profile set to <%# Server.HtmlEncode(Eval("FullName").ToString()).Replace("'", "\\'") %>'); return false;">Switch to Profile</a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>

                <!-- Card 4: Add Family Member Button -->
                <div class="add-family-card" onclick="openFamilyModal();" style="cursor:pointer;">
                    <div style="width:48px;height:48px;border-radius:50%;background:#eff6ff;color:#0b63e5;display:flex;align-items:center;justify-content:center;margin-bottom:12px;">
                        <span class="material-symbols-outlined" style="font-size:24px;">group_add</span>
                    </div>
                    <h4 style="font-size:15px;font-weight:800;color:#0f172a;margin:0 0 4px 0;">Add Family Member</h4>
                    <p style="font-size:12px;color:#64748b;margin:0;">Track medications and health records for another family member.</p>
                </div>
            </div>
        </div>
    </div>

    <!-- Interactive Add Family Member Modal Dialog -->
    <div class="modal-overlay" id="familyModal" style="display:none;position:fixed;top:0;left:0;right:0;bottom:0;background:rgba(15,23,42,0.6);backdrop-filter:blur(4px);z-index:9999;align-items:center;justify-content:center;">
        <div style="background:#ffffff;border-radius:20px;max-width:500px;width:90%;box-shadow:0 20px 40px rgba(0,0,0,0.2);overflow:hidden;">
            <div style="padding:22px 28px;border-bottom:1px solid #e2e8f0;display:flex;justify-content:space-between;align-items:center;">
                <div>
                    <h3 style="font-size:19px;font-weight:800;color:#0f172a;margin:0 0 4px;">Add Family Member</h3>
                    <p style="font-size:13px;color:#64748b;margin:0;">Link a dependent or relative to your health passport.</p>
                </div>
                <button type="button" onclick="closeFamilyModal();" style="background:none;border:none;font-size:24px;color:#64748b;cursor:pointer;">&times;</button>
            </div>
            <div style="padding:22px 28px;display:flex;flex-direction:column;gap:14px;">
                <div>
                    <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">Full Name *</label>
                    <asp:TextBox ID="txtFamName" runat="server" CssClass="input-pill" placeholder="e.g. Maya Doe"></asp:TextBox>
                </div>
                <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px;">
                    <div>
                        <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">Relationship *</label>
                        <asp:DropDownList ID="ddlFamRelation" runat="server" CssClass="input-pill">
                            <asp:ListItem Text="Spouse" Value="Spouse"></asp:ListItem>
                            <asp:ListItem Text="Child" Value="Child"></asp:ListItem>
                            <asp:ListItem Text="Parent" Value="Parent"></asp:ListItem>
                            <asp:ListItem Text="Sibling" Value="Sibling"></asp:ListItem>
                            <asp:ListItem Text="Other Relative" Value="Other"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div>
                        <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">Date of Birth</label>
                        <asp:TextBox ID="txtFamDOB" runat="server" TextMode="Date" CssClass="input-pill"></asp:TextBox>
                    </div>
                </div>
                <div>
                    <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">Medical Notes / Chronic Conditions</label>
                    <asp:TextBox ID="txtFamNotes" runat="server" CssClass="input-pill" placeholder="e.g. Asthma, Penicillin allergy"></asp:TextBox>
                </div>
            </div>
            <div style="padding:16px 28px;background:#f8fafc;border-top:1px solid #e2e8f0;display:flex;justify-content:flex-end;gap:12px;">
                <button type="button" onclick="closeFamilyModal();" style="background:#ffffff;border:1px solid #cbd5e1;color:#475569;padding:9px 18px;border-radius:10px;font-weight:700;cursor:pointer;">Cancel</button>
                <asp:Button ID="btnSaveFamilyMember" runat="server" Text="Save Member" CausesValidation="false" OnClick="btnSaveFamilyMember_Click" style="background:#0b63e5;color:#ffffff;border:none;padding:9px 22px;border-radius:10px;font-weight:700;cursor:pointer;" />
            </div>
        </div>
    </div>

    <script>
        function openFamilyModal() {
            var m = document.getElementById('familyModal');
            if (m) m.style.display = 'flex';
        }
        function closeFamilyModal() {
            var m = document.getElementById('familyModal');
            if (m) m.style.display = 'none';
        }

        // Real Printable / PDF Export for Patient Profile
        function downloadPatientProfilePDF() {
            var nameVal = document.getElementById('<%= txtName.ClientID %>') ? document.getElementById('<%= txtName.ClientID %>').value : 'Patient';
            var emailVal = document.getElementById('<%= txtEmail.ClientID %>') ? document.getElementById('<%= txtEmail.ClientID %>').value : '';
            var phoneVal = document.getElementById('<%= txtPhone.ClientID %>') ? document.getElementById('<%= txtPhone.ClientID %>').value : '';
            var dobVal = document.getElementById('<%= txtDOB.ClientID %>') ? document.getElementById('<%= txtDOB.ClientID %>').value : '';
            var bloodVal = document.getElementById('<%= ddlBloodGroup.ClientID %>') ? document.getElementById('<%= ddlBloodGroup.ClientID %>').value : '';
            var heightVal = document.getElementById('<%= txtHeightInput.ClientID %>') ? document.getElementById('<%= txtHeightInput.ClientID %>').value : '';
            var weightVal = document.getElementById('<%= txtWeightInput.ClientID %>') ? document.getElementById('<%= txtWeightInput.ClientID %>').value : '';
            var addrVal = document.getElementById('<%= txtAddress.ClientID %>') ? document.getElementById('<%= txtAddress.ClientID %>').value : '';
            
            var printWin = window.open('', '_blank', 'width=800,height=900');
            printWin.document.write('<html><head><title>Health Passport - ' + nameVal + '</title>');
            printWin.document.write('<style>body{font-family:Arial,sans-serif;padding:30px;color:#1e293b;} .header{border-bottom:2px solid #0b63e5;padding-bottom:15px;margin-bottom:20px;} .header h1{color:#0b63e5;margin:0;} .grid{display:grid;grid-template-columns:1fr 1fr;gap:15px;margin-bottom:20px;} .card{background:#f8fafc;border:1px solid #e2e8f0;padding:12px 16px;border-radius:8px;} .label{font-size:11px;font-weight:bold;color:#64748b;text-transform:uppercase;} .val{font-size:15px;font-weight:bold;color:#0f172a;margin-top:2px;}</style></head><body>');
            printWin.document.write('<div class="header"><h1>MedicineAssist AI - Official Health Passport</h1><p>Patient Clinical Profile & Healthcare Summary</p></div>');
            printWin.document.write('<div class="grid">');
            printWin.document.write('<div class="card"><div class="label">Patient Full Name</div><div class="val">' + nameVal + '</div></div>');
            printWin.document.write('<div class="card"><div class="label">Clinical Email</div><div class="val">' + emailVal + '</div></div>');
            printWin.document.write('<div class="card"><div class="label">Phone Number</div><div class="val">' + (phoneVal || 'Not Specified') + '</div></div>');
            printWin.document.write('<div class="card"><div class="label">Date of Birth</div><div class="val">' + (dobVal || 'Not Specified') + '</div></div>');
            printWin.document.write('<div class="card"><div class="label">Blood Group</div><div class="val">' + (bloodVal || 'Not Specified') + '</div></div>');
            printWin.document.write('<div class="card"><div class="label">Height & Weight</div><div class="val">' + (heightVal ? heightVal + ' cm' : '-') + ' / ' + (weightVal ? weightVal + ' kg' : '-') + '</div></div>');
            printWin.document.write('<div class="card"><div class="label">Residential Address</div><div class="val">' + (addrVal || 'Not Specified') + '</div></div>');
            printWin.document.write('<div class="card"><div class="label">Account Status</div><div class="val" style="color:#16a34a;">Active & Verified</div></div>');
            printWin.document.write('</div>');
            printWin.document.write('<p style="font-size:11px;color:#94a3b8;margin-top:40px;border-top:1px solid #e2e8f0;padding-top:10px;">Generated automatically by MedicineAssist AI platform. Confidential clinical document.</p>');
            printWin.document.write('</body></html>');
            printWin.document.close();
            printWin.focus();
            setTimeout(function() { printWin.print(); }, 500);
        }
    </script>
</asp:Content>

