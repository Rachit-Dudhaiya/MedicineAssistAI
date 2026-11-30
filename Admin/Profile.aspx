<%@ Page Title="Admin Profile" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true"
    CodeBehind="Profile.aspx.cs" Inherits="MedicineAssistAI.Admin.Profile" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
        <style>
            .profile-top-grid {
                display: grid;
                grid-template-columns: 1fr 340px;
                gap: 20px;
                margin-bottom: 24px;
            }

            @media (max-width: 992px) {
                .profile-top-grid {
                    grid-template-columns: 1fr;
                }
            }

            .profile-header-card {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
                position: relative;
            }

            .user-avatar-wrap {
                position: relative;
                width: 90px;
                flex-shrink: 0;
            }

            .user-avatar-img {
                width: 100%;
                height: 100%;
                border-radius: 20px;
                object-fit: cover;
                background: linear-gradient(135deg, #0b63e5, #0047ab);
                display: flex;
                align-items: center;
                justify-content: center;
                color: #ffffff;
                font-size: 36px;
                font-weight: 800;
            }

            .avatar-edit-badge {
                position: absolute;
                bottom: -4px;
                right: -4px;
                background: #ffffff;
                border: 1px solid #cbd5e1;
                width: 28px;
                height: 28px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            }

            .user-info-wrap {
                flex: 1;
            }

            .user-title-flex {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 12px;
                flex-wrap: wrap;
            }

            .user-fullname {
                font-size: 24px;
                font-weight: 800;
                color: #0f172a;
                margin: 0;
            }

            .btn-export-pdf {
                background: #f0f7ff;
                color: #0b63e5;
                border: 1px solid #bfdbfe;
                padding: 8px 16px;
                border-radius: 8px;
                font-weight: 600;
                font-size: 13px;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 6px;
                min-height: 44px;
                transition: all 0.2s;
            }

            .btn-export-pdf:hover {
                background: #0b63e5;
                color: #ffffff;
                border-color: #0b63e5;
            }

            .user-meta-sub {
                font-size: 13px;
                color: #64748b;
                margin: 6px 0 12px;
            }

            .pill-badges-row {
                display: flex;
                align-items: center;
                gap: 10px;
                flex-wrap: wrap;
            }

            .pill-badge {
                background: #f8fafc;
                border: 1px solid #e2e8f0;
                border-radius: 20px;
                padding: 5px 12px;
                font-size: 12px;
                font-weight: 600;
                color: #475569;
                display: inline-flex;
                align-items: center;
                gap: 6px;
            }

            /* Health Passport Card */
            .passport-card {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
                display: flex;
                flex-direction: column;
                justify-content: center;
            }

            .passport-flex {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 16px;
            }

            .passport-title {
                font-size: 13px;
                font-weight: 700;
                color: #475569;
                line-height: 1.2;
            }

            .passport-percent {
                font-size: 15px;
                font-weight: 800;
                color: #0b63e5;
            }

            .passport-progress-bg {
                height: 8px;
                background: #e2e8f0;
                border-radius: 4px;
                overflow: hidden;
            }

            .passport-progress-fill {
                height: 100%;
                background: #0b63e5;
                border-radius: 4px;
            }

            /* Quick Stats Grid */
            .profile-stat-grid-4 {
                display: grid;
                grid-template-columns: repeat(4, 1fr);
                gap: 20px;
                margin-bottom: 24px;
            }

            @media (max-width: 992px) {
                .profile-stat-grid-4 {
                    grid-template-columns: repeat(2, 1fr);
                }
            }

            @media (max-width: 576px) {
                .profile-stat-grid-4 {
                    grid-template-columns: 1fr;
                }

                .profile-header-card {
                    padding: 16px;
                }

                .user-avatar-wrap {
                    width: 64px;
                    height: 64px;
                }

                .user-avatar-img {
                    font-size: 26px;
                    border-radius: 14px;
                }

                .user-fullname {
                    font-size: 18px;
                }

                .user-title-flex {
                    flex-direction: column;
                    align-items: stretch;
                }

                .btn-export-pdf {
                    width: 100%;
                    justify-content: center;
                }

                .mid-card {
                    padding: 16px;
                }

                .profile-card-header-row {
                    flex-direction: column;
                    align-items: stretch !important;
                    gap: 12px;
                }

                .profile-card-header-row .btn-secondary {
                    width: 100%;
                }
            }

            .stat-icon-box {
                width: 42px;
                height: 42px;
                border-radius: 10px;
                display: flex;
                align-items: center;
                justify-content: center;
                margin-right: 12px;
                flex-shrink: 0;
            }

            .icon-box-blood {
                background: #fef2f2;
                color: #ef4444;
            }

            .icon-box-height {
                background: #ecfeff;
                color: #06b6d4;
            }

            .icon-box-weight {
                background: #eff6ff;
                color: #3b82f6;
            }

            .icon-box-bmi {
                background: #f0fdf4;
                color: #10b981;
            }

            .stat-card-inner {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 14px;
                padding: 16px 20px;
                display: flex;
                align-items: center;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            }

            .stat-label-title {
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                color: #64748b;
            }

            .stat-value-big {
                font-size: 22px;
                font-weight: 800;
                color: #0f172a;
                line-height: 1.2;
            }

            .stat-unit {
                font-size: 13px;
                font-weight: 500;
                color: #64748b;
            }

            /* 2 Column Section: Family Health + Insurance Details */
            .profile-middle-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 24px;
                margin-bottom: 24px;
            }

            @media (max-width: 992px) {
                .profile-middle-grid {
                    grid-template-columns: 1fr;
                }
            }

            .mid-card {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            }

            .mid-card-header {
                display: flex;
                align-items: center;
                gap: 10px;
                font-size: 15px;
                font-weight: 800;
                color: #0b63e5;
                margin-bottom: 20px;
            }

            /* Appointment Item */
            .appt-item {
                display: flex;
                align-items: center;
                gap: 16px;
                margin-bottom: 16px;
            }

            .appt-date-box {
                width: 48px;
                height: 48px;
                background: #e0edff;
                color: #0b63e5;
                border-radius: 12px;
                display: flex;
                flex-direction: column;
                align-items: center;
                justify-content: center;
                font-weight: 800;
                line-height: 1.1;
                flex-shrink: 0;
            }

            .appt-date-day {
                font-size: 16px;
            }

            .appt-date-month {
                font-size: 10px;
                text-transform: uppercase;
            }

            .appt-details-title {
                font-size: 14px;
                font-weight: 700;
                color: #0f172a;
            }

            .appt-details-sub {
                font-size: 12px;
                color: #64748b;
                margin-top: 2px;
            }

            .shared-reminders-title {
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                color: #94a3b8;
                margin: 20px 0 10px;
            }

            .reminder-list {
                list-style: none;
                padding: 0;
                margin: 0;
                font-size: 13px;
                color: #334155;
            }

            .reminder-item {
                display: flex;
                align-items: center;
                gap: 10px;
                margin-bottom: 8px;
            }

            .reminder-dot {
                width: 6px;
                height: 6px;
                border-radius: 50%;
                flex-shrink: 0;
            }

            /* BlueShield Digital Insurance Card */
            .insurance-digital-card {
                background: linear-gradient(135deg, #0b63e5 0%, #0047ab 100%);
                border-radius: 16px;
                padding: 24px;
                color: #ffffff;
                margin-bottom: 20px;
                box-shadow: 0 4px 15px rgba(11, 99, 229, 0.2);
            }

            .card-brand-flex {
                display: flex;
                align-items: center;
                justify-content: space-between;
                font-size: 20px;
                font-weight: 800;
                margin-bottom: 24px;
            }

            .card-plan-label {
                font-size: 10px;
                text-transform: uppercase;
                letter-spacing: 1px;
                color: #bfdbfe;
            }

            .card-plan-name {
                font-size: 18px;
                font-weight: 700;
                margin-top: 2px;
                margin-bottom: 20px;
            }

            .card-meta-flex {
                display: flex;
                justify-content: space-between;
                font-size: 11px;
            }

            .card-meta-lbl {
                color: #bfdbfe;
                text-transform: uppercase;
                font-size: 9px;
                letter-spacing: 0.5px;
            }

            .card-meta-val {
                font-weight: 700;
                font-size: 12px;
                margin-top: 2px;
            }

            .deductible-flex {
                display: flex;
                justify-content: space-between;
                align-items: center;
                font-size: 13px;
                color: #64748b;
                margin-bottom: 6px;
            }

            .deductible-val {
                font-weight: 700;
                color: #0f172a;
            }
        </style>
    </asp:Content>

    <asp:Content ID="SidebarContent" ContentPlaceHolderID="SidebarContent" runat="server">
        <li><a href='<%= ResolveUrl("~/Admin/Dashboard.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">dashboard</span>
                <span>Dashboard</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/UserManagement.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">group</span>
                <span>User Management</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/Clinical.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">analytics</span>
                <span>Clinical Insights</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/ContactManagement.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">mail</span>
                <span>Contact Manage</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/Profile.aspx") %>' class="sidebar-link active">
                <span class="material-symbols-outlined" style="font-size:20px;">account_circle</span>
                <span>Profile</span>
            </a></li>
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

        <!-- Top Row: User Header Card + Health Passport Progress -->
        <div class="profile-top-grid">
            <!-- Left: User Header Card -->
            <div class="profile-header-card">
                <div style="display:flex;gap:20px;align-items:flex-start;">
                    <div class="user-avatar-wrap">
                        <div class="user-avatar-img">
                            <asp:Label ID="lblAvatarInitial" runat="server" Text="R"></asp:Label>
                        </div>
                        <div class="avatar-edit-badge" title="Change Avatar">
                            <span class="material-symbols-outlined" style="font-size:16px;color:#475569;">edit</span>
                        </div>
                    </div>

                    <div class="user-info-wrap">
                        <div class="user-title-flex">
                            <h2 class="user-fullname">
                                <asp:Label ID="lblAdminName" runat="server" Text="Rachit Dudhaiya"></asp:Label>
                            </h2>
                            <a href="javascript:void(0);" class="btn-export-pdf"
                                onclick="downloadMyProfilePDF(); return false;">
                                <span class="material-symbols-outlined" style="font-size:16px;">download</span> Download
                                My Details (PDF)
                            </a>
                        </div>
                        <div class="user-meta-sub">
                            <asp:Label ID="lblAdminMeta" runat="server" Text="Age: 65 &bull; Male &bull; Member since Jan 2022">
                            </asp:Label>
                        </div>
                        <div class="pill-badges-row">
                            <span class="pill-badge">
                                <span class="material-symbols-outlined"
                                    style="font-size:15px;color:#0b63e5;">location_on</span>
                                <asp:Label ID="lblLocation" runat="server" Text="San Francisco, CA"></asp:Label>
                            </span>
                            <span class="pill-badge">
                                <span class="material-symbols-outlined"
                                    style="font-size:15px;color:#0b63e5;">verified_user</span>
                                ID: <asp:Label ID="lblAdminID" runat="server" Text="MED-992011"></asp:Label>
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right: Health Passport Card -->
            <div class="passport-card">
                <div class="passport-flex">
                    <div class="passport-title">Health<br />Passport</div>
                    <div class="passport-percent">85% Complete</div>
                </div>
                <div class="passport-progress-bg">
                    <div class="passport-progress-fill" style="width: 85%;"></div>
                </div>
            </div>

        </div>

        <!-- Second Row: 4 Mini Stat Cards -->
        <div class="profile-stat-grid-4">
            <div class="stat-card-inner">
                <div class="stat-icon-box icon-box-blood">
                    <span class="material-symbols-outlined">bloodtype</span>
                </div>
                <div>
                    <div class="stat-label-title">Blood Group</div>
                    <div class="stat-value-big">
                        <asp:Label ID="lblBloodGroup" runat="server" Text="A+"></asp:Label>
                    </div>
                </div>
            </div>

            <div class="stat-card-inner">
                <div class="stat-icon-box icon-box-height">
                    <span class="material-symbols-outlined">height</span>
                </div>
                <div>
                    <div class="stat-label-title">Height</div>
                    <div class="stat-value-big">
                        <asp:Label ID="lblHeight" runat="server" Text="182"></asp:Label> <span
                            class="stat-unit">cm</span>
                    </div>
                </div>
            </div>

            <div class="stat-card-inner">
                <div class="stat-icon-box icon-box-weight">
                    <span class="material-symbols-outlined">monitor_weight</span>
                </div>
                <div>
                    <div class="stat-label-title">Weight</div>
                    <div class="stat-value-big">
                        <asp:Label ID="lblWeight" runat="server" Text="78"></asp:Label> <span
                            class="stat-unit">kg</span>
                    </div>
                </div>
            </div>

            <div class="stat-card-inner">
                <div class="stat-icon-box icon-box-bmi">
                    <span class="material-symbols-outlined">analytics</span>
                </div>
                <div>
                    <div class="stat-label-title">BMI</div>
                    <div class="stat-value-big">
                        <asp:Label ID="lblBMI" runat="server" Text="23.5"></asp:Label>
                    </div>
                </div>
            </div>
        </div>

        <!-- Third Row: Family Health Summary + Insurance Details -->
        <div class="profile-middle-grid">
            <!-- Family Health Summary Card -->
            <div class="mid-card">
                <div class="mid-card-header">
                    <span class="material-symbols-outlined">calendar_today</span>
                    <span>Family Health Summary</span>
                </div>

                <!-- Appt 1 -->
                <div class="appt-item">
                    <div class="appt-date-box">
                        <span class="appt-date-day">12</span>
                        <span class="appt-date-month">OCT</span>
                    </div>
                    <div>
                        <div class="appt-details-title">Maya's Dentist Appointment</div>
                        <div class="appt-details-sub">Clinical Excellence &bull; Dental Care &bull; 09:00 AM</div>
                    </div>
                </div>

                <!-- Appt 2 -->
                <div class="appt-item">
                    <div class="appt-date-box" style="background:#f1f5f9;color:#475569;">
                        <span class="appt-date-day">15</span>
                        <span class="appt-date-month">OCT</span>
                    </div>
                    <div>
                        <div class="appt-details-title">David's Blood Work</div>
                        <div class="appt-details-sub">City General Hospital &bull; 07:30 AM</div>
                    </div>
                </div>

                <div class="shared-reminders-title">Shared Reminders</div>
                <ul class="reminder-list">
                    <li class="reminder-item">
                        <span class="reminder-dot" style="background:#10b981;"></span>
                        <span>Flu shots for all family members due this month.</span>
                    </li>
                    <li class="reminder-item">
                        <span class="reminder-dot" style="background:#0b63e5;"></span>
                        <span>Update Sarah's allergy list for school records.</span>
                    </li>
                </ul>
            </div>

            <!-- Insurance Details Card -->
            <div class="mid-card">
                <div class="mid-card-header">
                    <span class="material-symbols-outlined">verified</span>
                    <span>INSURANCE DETAILS</span>
                </div>

                <!-- BlueShield Card -->
                <div class="insurance-digital-card">
                    <div class="card-brand-flex">
                        <span>BlueShield</span>
                        <span class="material-symbols-outlined">contactless</span>
                    </div>
                    <div class="card-plan-label">Plan Name</div>
                    <div class="card-plan-name">Platinum PPO</div>
                    <div class="card-meta-flex">
                        <div>
                            <div class="card-meta-lbl">Group #</div>
                            <div class="card-meta-val">BS-99120</div>
                        </div>
                        <div>
                            <div class="card-meta-lbl">Member ID</div>
                            <div class="card-meta-val">9982-1102-AQ</div>
                        </div>
                    </div>
                </div>

                <div class="deductible-flex">
                    <span>Deductible</span>
                    <span class="deductible-val">&#8377;500.00 / &#8377;2,000.00</span>
                </div>
                <div class="passport-progress-bg" style="margin-bottom:16px;">
                    <div class="passport-progress-fill" style="width:25%;background:#10b981;"></div>
                </div>

                <div class="deductible-flex">
                    <span>Co-pay (Primary)</span>
                    <span class="deductible-val">&#8377;20.00</span>
                </div>
            </div>
        </div>

        <!-- Fourth Row: Profile & Personal Information Form (Preserved & Editable) -->
        <div class="card">
            <div class="profile-card-header-row"
                style="display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;">
                <div class="card-title" style="display:flex;align-items:center;gap:8px;">
                    <span class="material-symbols-outlined" style="color:#0b63e5;">person</span> Profile &amp; Personal
                    Information
                </div>
                <div style="display:flex;gap:10px;align-items:center;">
                    <button type="button" class="btn-primary btn-sm" onclick="openAdminExtraModal();" style="display:inline-flex;align-items:center;gap:6px;padding:8px 14px;border-radius:8px;font-weight:700;cursor:pointer;border:none;background:#0b63e5;color:#ffffff;">
                        <span class="material-symbols-outlined" style="font-size:16px;">badge</span> Supplementary Details
                    </button>
                    <asp:Button ID="btnSaveDetails" runat="server" Text="Save Details" ValidationGroup="AdminProfileGroup" CssClass="btn-secondary btn-sm"
                        OnClick="btnSaveDetails_Click" />
                </div>
            </div>

            <asp:ValidationSummary ID="vsSummary" runat="server" ValidationGroup="AdminProfileGroup" CssClass="alert-warning" DisplayMode="BulletList"
                HeaderText="Please fix the following errors:" style="margin-bottom:16px;" />
            <asp:Label ID="lblSaveMessage" runat="server" Visible="false" CssClass="alert-success"
                style="display:block;margin-bottom:16px;"></asp:Label>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Your full name">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName" ValidationGroup="AdminProfileGroup"
                        ErrorMessage="Full Name is required." CssClass="validation-error" Display="Dynamic">
                    </asp:RequiredFieldValidator>
                </div>
                <div class="form-group">
                    <label class="form-label">Date of Birth</label>
                    <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="your@example.com"
                        TextMode="Email"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="AdminProfileGroup"
                        ErrorMessage="Email is required." CssClass="validation-error" Display="Dynamic">
                    </asp:RequiredFieldValidator>
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail" ValidationGroup="AdminProfileGroup"
                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Enter a valid email address." CssClass="validation-error" Display="Dynamic">
                    </asp:RegularExpressionValidator>
                </div>
                <div class="form-group">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="+91 your number">
                    </asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Blood Group</label>
                    <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control">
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
                <div class="form-group">
                    <label class="form-label">Height (cm)</label>
                    <asp:TextBox ID="txtHeightInput" runat="server" CssClass="form-control" placeholder="e.g. 182">
                    </asp:TextBox>
                </div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label class="form-label">Weight (kg)</label>
                    <asp:TextBox ID="txtWeightInput" runat="server" CssClass="form-control" placeholder="e.g. 78">
                    </asp:TextBox>
                </div>
                <div class="form-group">
                    <label class="form-label">Home Address</label>
                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Your home address">
                    </asp:TextBox>
                </div>
            </div>
        </div>

        <script>
            // Helper to safely resolve or dynamically load jsPDF engine
            function getJsPdfEngine(callback) {
                function findEngine() {
                    if (window.jspdf && window.jspdf.jsPDF) return window.jspdf.jsPDF;
                    if (typeof window.jsPDF === 'function') return window.jsPDF;
                    if (window.jsPDF && window.jsPDF.jsPDF) return window.jsPDF.jsPDF;
                    return null;
                }

                var engine = findEngine();
                if (engine) {
                    callback(engine);
                    return;
                }

                var script = document.createElement('script');
                script.src = 'https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js';
                script.onload = function () {
                    var loadedEngine = findEngine();
                    if (loadedEngine) {
                        callback(loadedEngine);
                    } else {
                        var backupScript = document.createElement('script');
                        backupScript.src = 'https://cdn.jsdelivr.net/npm/jspdf@2.5.1/dist/jspdf.umd.min.js';
                        backupScript.onload = function () {
                            callback(findEngine());
                        };
                        document.head.appendChild(backupScript);
                    }
                };
                script.onerror = function () {
                    callback(null);
                };
                document.head.appendChild(script);
            }

            // Helper to safely generate QR code image off-screen
            function generateQrImageData(text, callback) {
                function doGen() {
                    try {
                        var tempDiv = document.createElement('div');
                        tempDiv.style.position = 'absolute';
                        tempDiv.style.left = '-9999px';
                        tempDiv.style.top = '-9999px';
                        document.body.appendChild(tempDiv);

                        new QRCode(tempDiv, {
                            text: text,
                            width: 160,
                            height: 160,
                            colorDark: "#0b63e5",
                            colorLight: "#ffffff",
                            correctLevel: QRCode.CorrectLevel.H
                        });

                        setTimeout(function () {
                            var imgData = null;
                            var canvas = tempDiv.querySelector('canvas');
                            var img = tempDiv.querySelector('img');

                            if (canvas && canvas.toDataURL) {
                                try { imgData = canvas.toDataURL('image/png'); } catch (e) { }
                            }
                            if (!imgData && img && img.src && img.src.indexOf('data:image') === 0) {
                                imgData = img.src;
                            }

                            if (tempDiv.parentNode) {
                                document.body.removeChild(tempDiv);
                            }
                            callback(imgData);
                        }, 100);
                    } catch (err) {
                        console.error('QR code generation error:', err);
                        callback(null);
                    }
                }

                if (typeof QRCode === 'undefined') {
                    var script = document.createElement('script');
                    script.src = 'https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js';
                    script.onload = doGen;
                    script.onerror = function () { callback(null); };
                    document.head.appendChild(script);
                } else {
                    doGen();
                }
            }

            // Download Profile Details + QR Code natively as PDF using jsPDF
            function downloadMyProfilePDF() {
                var nameVal = document.getElementById('<%= txtFullName.ClientID %>') ? document.getElementById('<%= txtFullName.ClientID %>').value : 'Rachit Dudhaiya';
                var emailVal = document.getElementById('<%= txtEmail.ClientID %>') ? document.getElementById('<%= txtEmail.ClientID %>').value : 'admin@medicineassist.ai';
                var phoneVal = document.getElementById('<%= txtPhone.ClientID %>') ? document.getElementById('<%= txtPhone.ClientID %>').value : '+1 (555) 019-2834';
                var dobVal = document.getElementById('<%= txtDOB.ClientID %>') ? document.getElementById('<%= txtDOB.ClientID %>').value : '1985-06-15';

                var bloodElem = document.getElementById('<%= ddlBloodGroup.ClientID %>');
                var bloodVal = bloodElem && bloodElem.value ? bloodElem.value : 'A+';

                var heightVal = document.getElementById('<%= txtHeightInput.ClientID %>') ? document.getElementById('<%= txtHeightInput.ClientID %>').value : '182';
                var weightVal = document.getElementById('<%= txtWeightInput.ClientID %>') ? document.getElementById('<%= txtWeightInput.ClientID %>').value : '78';
                var addressVal = document.getElementById('<%= txtAddress.ClientID %>') ? document.getElementById('<%= txtAddress.ClientID %>').value : '742 Evergreen Terrace, San Francisco, CA';

                var qrData = "MedicineAssist AI Verified Profile Pass\n" +
                    "Name: " + (nameVal || 'Rachit Dudhaiya') + "\n" +
                    "Email: " + (emailVal || 'admin@medicineassist.ai') + "\n" +
                    "ID: MED-992011\n" +
                    "Role: Administrator";

                generateQrImageData(qrData, function (qrImgData) {
                    getJsPdfEngine(function (JsPdfClass) {
                        if (!JsPdfClass) {
                            showToast('Unable to initialize PDF engine. Please check your internet connection.');
                            return;
                        }

                        var doc = new JsPdfClass({ orientation: 'portrait', unit: 'mm', format: 'a4' });

                        // Blue Top Header Banner Box
                        doc.setFillColor(11, 99, 229); // #0b63e5
                        doc.rect(0, 0, 210, 36, 'F');

                        doc.setTextColor(255, 255, 255);
                        doc.setFontSize(22);
                        doc.setFont('helvetica', 'bold');
                        doc.text('MedicineAssist AI', 15, 18);

                        doc.setFontSize(10);
                        doc.setFont('helvetica', 'normal');
                        doc.text('VERIFIED DIGITAL HEALTH & PERSONAL PROFILE PASS', 15, 26);

                        // Draw QR Code image in PDF
                        if (qrImgData) {
                            doc.setFillColor(255, 255, 255);
                            doc.roundedRect(150, 42, 45, 45, 3, 3, 'FD');
                            doc.addImage(qrImgData, 'PNG', 152.5, 44.5, 40, 40);
                        }

                        // Section Title
                        doc.setTextColor(15, 23, 42); // #0f172a
                        doc.setFontSize(13);
                        doc.setFont('helvetica', 'bold');
                        doc.text('PERSONAL & CLINICAL INFORMATION', 15, 48);

                        doc.setLineWidth(0.5);
                        doc.setDrawColor(226, 232, 240);
                        doc.line(15, 52, 140, 52);

                        // Helper to draw field boxes
                        function drawFieldBox(x, y, w, h, label, value, valueColor) {
                            doc.setFillColor(248, 250, 252); // #f8fafc
                            doc.setDrawColor(226, 232, 240); // #e2e8f0
                            doc.roundedRect(x, y, w, h, 2, 2, 'FD');

                            doc.setFontSize(8);
                            doc.setFont('helvetica', 'bold');
                            doc.setTextColor(100, 116, 139);
                            doc.text(label.toUpperCase(), x + 4, y + 6);

                            doc.setFontSize(11);
                            doc.setFont('helvetica', 'bold');
                            if (valueColor) {
                                doc.setTextColor(valueColor[0], valueColor[1], valueColor[2]);
                            } else {
                                doc.setTextColor(15, 23, 42);
                            }
                            doc.text(String(value || 'N/A'), x + 4, y + 14);
                        }

                        // Grid Fields
                        drawFieldBox(15, 58, 62, 18, 'Full Name', nameVal);
                        drawFieldBox(81, 58, 62, 18, 'Email Address', emailVal);

                        drawFieldBox(15, 80, 62, 18, 'Phone Number', phoneVal);
                        drawFieldBox(81, 80, 62, 18, 'Date of Birth', dobVal);

                        drawFieldBox(15, 102, 62, 18, 'Blood Group', bloodVal, [239, 68, 68]);
                        drawFieldBox(81, 102, 62, 18, 'Height & Weight', (heightVal || '182') + ' cm / ' + (weightVal || '78') + ' kg');

                        // Address Box
                        drawFieldBox(15, 124, 128, 18, 'Home Address', addressVal);

                        // Account Meta Box
                        doc.setFillColor(248, 250, 252);
                        doc.setDrawColor(226, 232, 240);
                        doc.roundedRect(150, 92, 45, 50, 2, 2, 'FD');

                        doc.setFontSize(8);
                        doc.setFont('helvetica', 'bold');
                        doc.setTextColor(100, 116, 139);
                        doc.text('ACCOUNT META', 154, 98);

                        doc.setFontSize(9);
                        doc.setFont('helvetica', 'normal');
                        doc.setTextColor(15, 23, 42);
                        doc.text('Role: Admin', 154, 106);
                        doc.text('ID: MED-992011', 154, 114);

                        doc.setTextColor(16, 185, 129); // #10b981
                        doc.setFont('helvetica', 'bold');
                        doc.text('[VERIFIED]', 154, 122);

                        // Footer Line & Text
                        doc.setDrawColor(226, 232, 240);
                        doc.line(15, 155, 195, 155);

                        doc.setFontSize(9);
                        doc.setFont('helvetica', 'normal');
                        doc.setTextColor(148, 163, 184);
                        doc.text('MedicineAssist AI Healthcare System | Official Identity Pass', 15, 162);
                        doc.text('Generated: ' + new Date().toLocaleDateString(), 150, 162);

                        // Save PDF File
                        doc.save('My_MedicineAssist_Profile_Pass.pdf');
                    });
                });
            }

            function openAdminExtraModal() {
                var m = document.getElementById('adminExtraModal');
                if (m) m.style.display = 'flex';
            }
            function closeAdminExtraModal() {
                var m = document.getElementById('adminExtraModal');
                if (m) m.style.display = 'none';
            }
        </script>

        <!-- Supplementary Admin Details Modal -->
        <div class="modal-overlay" id="adminExtraModal" style="display:none;position:fixed;top:0;left:0;right:0;bottom:0;background:rgba(15,23,42,0.6);backdrop-filter:blur(4px);z-index:9999;align-items:center;justify-content:center;">
            <div style="background:#ffffff;border-radius:20px;max-width:520px;width:90%;box-shadow:0 20px 40px rgba(0,0,0,0.2);overflow:hidden;">
                <div style="padding:22px 28px;border-bottom:1px solid #e2e8f0;display:flex;justify-content:space-between;align-items:center;">
                    <div>
                        <h3 style="font-size:19px;font-weight:800;color:#0f172a;margin:0 0 4px;">Supplementary Admin Details</h3>
                        <p style="font-size:13px;color:#64748b;margin:0;">Clinical administrative role & credential metadata.</p>
                    </div>
                    <button type="button" onclick="closeAdminExtraModal();" style="background:none;border:none;font-size:24px;color:#64748b;cursor:pointer;">&times;</button>
                </div>
                <div style="padding:22px 28px;display:flex;flex-direction:column;gap:14px;">
                    <div>
                        <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">Administrative Department</label>
                        <asp:TextBox ID="txtAdminDept" runat="server" CssClass="form-control" placeholder="e.g. Chief Medical Informatics"></asp:TextBox>
                    </div>
                    <div style="display:grid;grid-template-columns:1fr 1fr;gap:14px;">
                        <div>
                            <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">License / Badge ID</label>
                            <asp:TextBox ID="txtAdminBadge" runat="server" CssClass="form-control" placeholder="MED-992011"></asp:TextBox>
                        </div>
                        <div>
                            <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">Security Clearance</label>
                            <asp:DropDownList ID="ddlClearance" runat="server" CssClass="form-control">
                                <asp:ListItem Text="Tier 3 (Super Admin)" Value="Tier 3"></asp:ListItem>
                                <asp:ListItem Text="Tier 2 (Clinical Admin)" Value="Tier 2"></asp:ListItem>
                                <asp:ListItem Text="Tier 1 (Audit Log)" Value="Tier 1"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div>
                        <label style="font-size:12px;font-weight:700;color:#475569;display:block;margin-bottom:5px;">Emergency Escalation Contact</label>
                        <asp:TextBox ID="txtAdminEmergency" runat="server" CssClass="form-control" placeholder="e.g. +1 (800) 555-0199"></asp:TextBox>
                    </div>
                </div>
                <div style="padding:16px 28px;background:#f8fafc;border-top:1px solid #e2e8f0;display:flex;justify-content:flex-end;gap:12px;">
                    <button type="button" onclick="closeAdminExtraModal();" style="background:#ffffff;border:1px solid #cbd5e1;color:#475569;padding:9px 18px;border-radius:10px;font-weight:700;cursor:pointer;">Cancel</button>
                    <asp:Button ID="btnSaveExtraAdmin" runat="server" Text="Save Supplementary Details" CausesValidation="false" OnClick="btnSaveExtraAdmin_Click" style="background:#0b63e5;color:#ffffff;border:none;padding:9px 22px;border-radius:10px;font-weight:700;cursor:pointer;" />
                </div>
            </div>
        </div>

    </asp:Content>