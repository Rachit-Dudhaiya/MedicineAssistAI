<%@ Page Title="Health Records & History" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HealthRecord.aspx.cs" Inherits="MedicineAssistAI.Patient.HealthRecord" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .page-top-bar {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 24px;
            gap: 20px;
            flex-wrap: wrap;
        }

        .page-main-title {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 6px 0;
            letter-spacing: -0.5px;
        }

        .page-main-sub {
            font-size: 15px;
            color: #64748b;
            margin: 0;
            max-width: 650px;
            line-height: 1.5;
        }

        .top-action-btns {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn-download-passport {
            background: #006970;
            border: none;
            color: #ffffff;
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
            box-shadow: 0 4px 12px rgba(0, 105, 112, 0.25);
        }
        .btn-download-passport:hover { background: #00545a; transform: translateY(-1px); }

        .btn-new-record {
            background: #006970;
            color: #ffffff;
            border: none;
            padding: 10px 20px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
            box-shadow: 0 4px 12px rgba(0, 105, 112, 0.25);
        }
        .btn-new-record:hover { background: #00545a; transform: translateY(-1px); }

        .btn-sample-data {
            background: #f8fafc;
            border: 1px dashed #94a3b8;
            color: #475569;
            padding: 9px 16px;
            border-radius: 10px;
            font-size: 12px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
        }
        .btn-sample-data:hover { background: #eff6ff; border-color: #0b63e5; color: #0b63e5; }

        /* Alert Banners */
        .health-alert {
            display: flex;
            align-items: center;
            gap: 10px;
            padding: 14px 18px;
            border-radius: 12px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 22px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
        }
        .alert-success { background: #f0fdf4; border: 1px solid #bbf7d0; color: #166534; }
        .alert-error { background: #fef2f2; border: 1px solid #fecaca; color: #991b1b; }

        /* Stat Cards Row */
        .stats-cards-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 24px;
        }

        .stat-card-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px 24px;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.02);
            position: relative;
            transition: box-shadow 0.2s;
        }
        .stat-card-box:hover { box-shadow: 0 4px 14px rgba(15, 23, 42, 0.04); }

        .stat-icon-top {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: #eff6ff;
            color: #0b63e5;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 12px;
        }

        .stat-badge-pill {
            position: absolute;
            top: 20px;
            right: 24px;
            font-size: 10px;
            font-weight: 800;
            padding: 3px 10px;
            border-radius: 20px;
            background: #f1f5f9;
            color: #475569;
            letter-spacing: 0.5px;
        }

        .stat-title-lbl {
            font-size: 11px;
            font-weight: 800;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            margin-bottom: 4px;
        }

        .stat-big-num {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1;
        }

        /* Filter Pills Row */
        .filter-pills-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 24px;
            flex-wrap: wrap;
        }

        .filter-buttons-group {
            display: flex;
            gap: 8px;
            flex-wrap: wrap;
        }

        .btn-filter-pill {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            color: #475569;
            padding: 7px 16px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
            transition: all 0.2s;
        }
        .btn-filter-pill:hover { background: #eff6ff; border-color: #93c5fd; color: #0b63e5; }
        .btn-filter-pill.active { background: #006970; border-color: #006970; color: #ffffff; }

        /* 2 Column Main Layout */
        .records-main-grid {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: 28px;
            align-items: start;
        }

        /* Clinical Timeline */
        .timeline-section-title {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 20px 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .timeline-feed {
            position: relative;
            padding-left: 28px;
        }

        .timeline-feed::before {
            content: '';
            position: absolute;
            left: 7px;
            top: 14px;
            bottom: 24px;
            width: 2px;
            background: #cbd5e1;
        }

        .timeline-card-item {
            position: relative;
            margin-bottom: 24px;
        }

        .timeline-node-dot {
            position: absolute;
            left: -28px;
            top: 16px;
            width: 14px;
            height: 14px;
            border-radius: 50%;
            background: #006970;
            box-shadow: 0 0 0 4px #ffffff, 0 1px 4px rgba(0,0,0,0.15);
        }

        .timeline-card-body {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 22px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.02);
            transition: box-shadow 0.2s;
        }
        .timeline-card-body:hover { box-shadow: 0 4px 16px rgba(15, 23, 42, 0.05); }

        .timeline-card-top {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 12px;
            gap: 12px;
            flex-wrap: wrap;
        }

        .card-icon-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .card-type-icon {
            width: 42px;
            height: 42px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .card-heading {
            font-size: 16px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 2px 0;
            line-height: 1.3;
        }

        .card-date-meta {
            font-size: 12px;
            color: #64748b;
            margin: 0;
            font-weight: 600;
        }

        .badge-type-pill {
            font-size: 11px;
            font-weight: 800;
            padding: 4px 10px;
            border-radius: 20px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }
        .badge-prescription { background: #eff6ff; color: #0b63e5; border: 1px solid #bfdbfe; }
        .badge-lab { background: #f0fdf4; color: #16a34a; border: 1px solid #bbf7d0; }
        .badge-visit { background: #fdf4ff; color: #9333ea; border: 1px solid #f3e8ff; }
        .badge-vaccine { background: #fffbeb; color: #d97706; border: 1px solid #fde68a; }
        .badge-other { background: #f8fafc; color: #475569; border: 1px solid #e2e8f0; }

        .timeline-doctor-row {
            font-size: 12px;
            color: #006970;
            font-weight: 700;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .timeline-card-text {
            font-size: 13px;
            color: #334155;
            line-height: 1.6;
            margin: 0 0 16px 0;
            background: #f8fafc;
            border-radius: 10px;
            padding: 12px 14px;
            border: 1px solid #f1f5f9;
        }

        .timeline-links-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 12px;
            font-weight: 700;
            border-top: 1px solid #f1f5f9;
            padding-top: 12px;
            margin-top: 8px;
        }

        .timeline-link {
            color: #0b63e5;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            font-weight: 700;
        }
        .timeline-link:hover { text-decoration: underline; }

        .btn-del-record {
            color: #dc2626;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            font-size: 11px;
            padding: 3px 8px;
            border-radius: 6px;
            background: #fee2e2;
            transition: all 0.2s;
        }
        .btn-del-record:hover { background: #dc2626; color: #ffffff; }

        /* Right Column: Medications Log */
        .med-log-title {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 20px 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .med-log-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 18px 20px;
            margin-bottom: 16px;
            box-shadow: 0 2px 8px rgba(15, 23, 42, 0.02);
            position: relative;
        }

        .med-status-badge {
            position: absolute;
            top: 18px;
            right: 18px;
            font-size: 10px;
            font-weight: 800;
            padding: 3px 8px;
            border-radius: 6px;
            letter-spacing: 0.5px;
            background: #ecfdf5;
            color: #059669;
            border: 1px solid #a7f3d0;
        }

        .med-log-name {
            font-size: 15px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 2px 0;
        }

        .med-log-sub {
            font-size: 12px;
            color: #64748b;
            margin: 0 0 12px 0;
            font-weight: 600;
        }

        .med-schedule-tag {
            font-size: 11px;
            color: #0b63e5;
            background: #eff6ff;
            padding: 4px 10px;
            border-radius: 6px;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            font-weight: 700;
        }

        .btn-add-past-med {
            width: 100%;
            border: 2px dashed #93c5fd;
            background: #f8fafc;
            color: #0b63e5;
            padding: 16px;
            border-radius: 16px;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
        }
        .btn-add-past-med:hover { border-color: #0b63e5; background: #eff6ff; }

        /* Modal Overlays */
        .record-modal-overlay {
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(15, 23, 42, 0.65);
            backdrop-filter: blur(4px);
            z-index: 10000;
            display: none;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .record-modal-content {
            background: #ffffff;
            border-radius: 20px;
            max-width: 580px;
            width: 100%;
            padding: 28px;
            box-shadow: 0 20px 40px rgba(0,0,0,0.2);
            position: relative;
            max-height: 90vh;
            overflow-y: auto;
        }

        .modal-header-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            border-bottom: 1px solid #e2e8f0;
            padding-bottom: 14px;
        }
        .modal-title-text { font-size: 18px; font-weight: 800; color: #0f172a; margin: 0; display: flex; align-items: center; gap: 8px; }
        .btn-modal-close { background: none; border: none; font-size: 24px; color: #94a3b8; cursor: pointer; line-height: 1; }
        .btn-modal-close:hover { color: #0f172a; }

        .form-grid-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 14px; margin-bottom: 14px; }
        .form-group-custom { margin-bottom: 14px; text-align: left; }
        .form-label-custom { font-size: 11px; font-weight: 700; color: #475569; display: block; margin-bottom: 4px; text-transform: uppercase; letter-spacing: 0.5px; }
        .form-input-custom { width: 100%; min-height: 38px; padding: 8px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13px; box-sizing: border-box; }
        .form-input-custom:focus { outline: none; border-color: #006970; }

        .btn-modal-save {
            background: #006970;
            color: #ffffff;
            border: none;
            padding: 12px 24px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            width: 100%;
            cursor: pointer;
            transition: background 0.2s;
            box-shadow: 0 4px 12px rgba(0, 105, 112, 0.25);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-modal-save:hover { background: #00545a; }

        /* Health Passport Card */
        .passport-card {
            border: 2px solid #006970;
            border-radius: 16px;
            background: linear-gradient(135deg, #ffffff 0%, #f8fbfa 100%);
            padding: 24px;
            margin-bottom: 20px;
            position: relative;
        }

        .passport-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            border-bottom: 2px solid #006970;
            padding-bottom: 12px;
            margin-bottom: 16px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .passport-fields-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 14px 24px;
            font-size: 13px;
        }
        .passport-fld-lbl {
            font-size: 10px;
            font-weight: 800;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            margin-bottom: 3px;
            display: flex;
            align-items: center;
            gap: 4px;
        }
        .passport-fld-val {
            font-size: 14px;
            font-weight: 800;
            color: #0f172a;
            word-break: break-word;
        }
        .passport-fld-full { grid-column: span 2; }

        .passport-badge-verified {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            font-size: 11px;
            font-weight: 800;
            color: #047857;
            background: #d1fae5;
            padding: 4px 8px;
            border-radius: 6px;
            border: 1px solid #a7f3d0;
        }

        .passport-med-pill {
            display: inline-flex;
            align-items: center;
            font-size: 11px;
            font-weight: 700;
            color: #0369a1;
            background: #f0f9ff;
            border: 1px solid #bae6fd;
            border-radius: 6px;
            padding: 3px 8px;
            margin: 2px 4px 2px 0;
        }

        /* Floating Chat FAB */
        .floating-chat-fab {
            position: fixed;
            bottom: 28px;
            right: 28px;
            width: 52px;
            height: 52px;
            border-radius: 50%;
            background: #006970;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 6px 18px rgba(0, 105, 112, 0.4);
            text-decoration: none;
            z-index: 900;
            transition: transform 0.2s;
        }
        .floating-chat-fab:hover { transform: scale(1.08); }

        /* Responsive Media Queries */
        @media (max-width: 992px) {
            .records-main-grid { grid-template-columns: 1fr; }
            .stats-cards-row { grid-template-columns: repeat(2, 1fr); }
            .page-top-bar { flex-direction: column; align-items: stretch; }
        }

        @media (max-width: 768px) {
            .stats-cards-row { grid-template-columns: 1fr; }
            .filter-pills-row { flex-direction: column; align-items: stretch; }
            .top-action-btns { width: 100%; }
            .btn-download-passport, .btn-new-record, .btn-sample-data { width: 100%; justify-content: center; }
            .form-grid-2 { grid-template-columns: 1fr; }
            .passport-fields-grid { grid-template-columns: 1fr; }
            .passport-fld-full { grid-column: span 1; }
        }

        @media (max-width: 576px) {
            .page-main-title { font-size: 24px; }
            .timeline-card-body { padding: 16px; }
            .stat-card-box { padding: 16px; }
        }

        /* Clean Print Styles for Health Passport */
        @media print {
            body {
                background: #ffffff !important;
                margin: 0 !important;
                padding: 0 !important;
            }
            .navbar, .footer, .page-top-bar, .stats-cards-row, .filter-pills-row, 
            .records-main-grid, .floating-chat-fab, #modalAddRecord, .modal-header-row,
            .btn-modal-save, .top-action-btns {
                display: none !important;
            }
            .record-modal-overlay {
                position: static !important;
                background: transparent !important;
                padding: 0 !important;
                display: block !important;
                height: auto !important;
            }
            .record-modal-content {
                box-shadow: none !important;
                border: none !important;
                padding: 0 !important;
                max-width: 100% !important;
                width: 100% !important;
                margin: 0 !important;
                background: transparent !important;
            }
            .passport-card {
                border: 2px solid #006970 !important;
                box-shadow: none !important;
                padding: 24px !important;
                background: #ffffff !important;
                margin: 0 !important;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Top Header Bar -->
    <div class="page-top-bar">
        <div>
            <h1 class="page-main-title">Health Records &amp; Clinical History</h1>
            <p class="page-main-sub">A comprehensive chronological record of your diagnostic reports, prescriptions, clinic consultations, and longitudinal care journey.</p>
        </div>

        <div class="top-action-btns">
            <!-- Sample Data Seeder -->
            <asp:LinkButton ID="btnSeedSample" runat="server" OnClick="btnSeedSample_Click" CssClass="btn-sample-data" CausesValidation="false" title="Populate realistic clinical demo history">
                <span class="material-symbols-outlined" style="font-size: 16px; color: #0b63e5;">science</span>
                <span>Load Sample Records</span>
            </asp:LinkButton>

            <!-- Digital Health Passport Button -->
            <button type="button" class="btn-download-passport" onclick="openPassportModal();" title="View or Print your Official Health Passport">
                <span class="material-symbols-outlined" style="font-size: 18px;">badge</span>
                <span>Health Passport</span>
            </button>

            <!-- Add New Health Record Button -->
            <button type="button" class="btn-new-record" onclick="openAddRecordModal();" title="Add a new clinical condition or consultation">
                <span class="material-symbols-outlined" style="font-size: 18px;">add</span>
                <span>+ Add Record</span>
            </button>
        </div>
    </div>

    <!-- Alert Banner -->
    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>

    <!-- Summary Stat Cards -->
    <div class="stats-cards-row">
        <!-- Stat Card 1 -->
        <div class="stat-card-box">
            <div class="stat-icon-top">
                <span class="material-symbols-outlined">medication</span>
            </div>
            <span class="stat-badge-pill">ACTIVE</span>
            <div class="stat-title-lbl">PRESCRIBED MEDICATIONS</div>
            <div class="stat-big-num" style="color: #0b63e5;">
                <asp:Label ID="lblStatMeds" runat="server" Text="04"></asp:Label>
            </div>
        </div>

        <!-- Stat Card 2 -->
        <div class="stat-card-box">
            <div class="stat-icon-top" style="background: #f0fdf4; color: #16a34a;">
                <span class="material-symbols-outlined">biotech</span>
            </div>
            <span class="stat-badge-pill" style="background: #ecfdf5; color: #059669;">VERIFIED</span>
            <div class="stat-title-lbl">LABORATORY REPORTS</div>
            <div class="stat-big-num" style="color: #16a34a;">
                <asp:Label ID="lblStatReports" runat="server" Text="28"></asp:Label>
            </div>
        </div>

        <!-- Stat Card 3 -->
        <div class="stat-card-box">
            <div class="stat-icon-top" style="background: #fdf4ff; color: #a855f7;">
                <span class="material-symbols-outlined">stethoscope</span>
            </div>
            <span class="stat-badge-pill" style="background: #faf5ff; color: #7e22ce;">TIMELINE</span>
            <div class="stat-title-lbl">CLINICAL INTERVENTIONS</div>
            <div class="stat-big-num" style="color: #006970;">
                <asp:Label ID="lblStatVisits" runat="server" Text="12"></asp:Label>
            </div>
        </div>
    </div>

    <!-- Filter Pills Row -->
    <div class="filter-pills-row">
        <div class="filter-buttons-group">
            <button type="button" class="btn-filter-pill active" onclick="filterTimeline('all', this);">
                <span class="material-symbols-outlined" style="font-size: 16px;">filter_list</span>
                <span>All Records</span>
            </button>
            <button type="button" class="btn-filter-pill" onclick="filterTimeline('doctor visit', this);">
                <span class="material-symbols-outlined" style="font-size: 16px;">stethoscope</span>
                <span>Doctor Visits</span>
            </button>
            <button type="button" class="btn-filter-pill" onclick="filterTimeline('lab report', this);">
                <span class="material-symbols-outlined" style="font-size: 16px;">biotech</span>
                <span>Lab Reports</span>
            </button>
            <button type="button" class="btn-filter-pill" onclick="filterTimeline('prescription', this);">
                <span class="material-symbols-outlined" style="font-size: 16px;">description</span>
                <span>Prescriptions</span>
            </button>
        </div>

        <div style="font-size: 12px; color: #64748b; font-weight: 700;">
            <span class="material-symbols-outlined" style="font-size: 14px; vertical-align: middle; color: #16a34a;">verified</span>
            <span>Secured Longitudinal Health Vault</span>
        </div>
    </div>

    <!-- 2 Column Records Layout -->
    <div class="records-main-grid">
        <!-- Left Column: Clinical Timeline -->
        <div>
            <div class="timeline-section-title">
                <span class="material-symbols-outlined" style="color: #006970;">timeline</span>
                <span>Chronological Clinical Timeline</span>
            </div>

            <!-- Empty State Prompt -->
            <asp:Panel ID="pnlNoRecords" runat="server" Visible="false">
                <div style="background: #ffffff; border: 1.5px dashed #cbd5e1; border-radius: 18px; padding: 40px 24px; text-align: center;">
                    <span class="material-symbols-outlined" style="font-size: 40px; color: #94a3b8; display: block; margin-bottom: 10px;">folder_open</span>
                    <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">No Health Records Logged Yet</h4>
                    <p style="font-size: 13px; color: #64748b; margin: 0 0 18px 0; max-width: 420px; margin-left: auto; margin-right: auto;">
                        Keep all your clinic consultations, prescriptions, and lab tests organized in one secure place.
                    </p>
                    <button type="button" class="btn-new-record" onclick="openAddRecordModal();">+ Log First Record</button>
                </div>
            </asp:Panel>

            <div class="timeline-feed" id="timelineFeedContainer">
                <asp:Repeater ID="rptTimeline" runat="server" OnItemCommand="rptTimeline_ItemCommand">
                    <ItemTemplate>
                        <div class="timeline-card-item" data-category='<%# Eval("Category").ToString().ToLower() %>'>
                            <div class="timeline-node-dot" style='background: <%# Eval("IconColor") %>;'></div>
                            <div class="timeline-card-body">
                                <div class="timeline-card-top">
                                    <div class="card-icon-title">
                                        <div class="card-type-icon" style='background: <%# Eval("IconBg") %>; color: <%# Eval("IconColor") %>;'>
                                            <span class="material-symbols-outlined"><%# Eval("IconName") %></span>
                                        </div>
                                        <div>
                                            <h4 class="card-heading"><%# Eval("Title") %></h4>
                                            <p class="card-date-meta"><%# Eval("DateStr") %></p>
                                        </div>
                                    </div>
                                    <span class='<%# Eval("BadgeClass") %>'><%# Eval("Category") %></span>
                                </div>

                                <div class="timeline-doctor-row">
                                    <span class="material-symbols-outlined" style="font-size: 16px;">medical_services</span>
                                    <span><%# Eval("DoctorFacility") %></span>
                                </div>

                                <div class="timeline-card-text">
                                    <%# Eval("Notes") %>
                                </div>

                                <div class="timeline-links-row">
                                    <div>
                                        <%# (bool)Eval("HasFile") 
                                            ? "<a href='" + ResolveUrl(Eval("FilePath").ToString()) + "' target='_blank' class='timeline-link'><span class='material-symbols-outlined' style='font-size:16px;'>description</span><span>View Attachment</span></a>"
                                            : "<span style='color:#94a3b8;font-size:11px;'><span class='material-symbols-outlined' style='font-size:14px;vertical-align:middle;'>verified_user</span> Verified Clinical Entry</span>"
                                        %>
                                    </div>

                                    <div>
                                        <asp:LinkButton ID="btnDelRecord" runat="server" CommandName="DeleteRecord"
                                            CommandArgument='<%# Eval("RecordID") %>'
                                            Visible='<%# (bool)Eval("CanDelete") %>'
                                            CausesValidation="false"
                                            CssClass="btn-del-record">
                                            <span class="material-symbols-outlined" style="font-size:14px;">delete</span> Delete
                                        </asp:LinkButton>
                                        <asp:HyperLink ID="lnkScanDetails" runat="server"
                                            NavigateUrl='<%# "ReportScan.aspx?reportId=" + Eval("RecordID") %>'
                                            Visible='<%# !(bool)Eval("CanDelete") %>'
                                            style="font-size:11px;color:#0b63e5;text-decoration:none;font-weight:700;">Scan Details &rsaquo;</asp:HyperLink>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>
        </div>

        <!-- Right Column: Medications Log -->
        <div>
            <div class="med-log-title">
                <span class="material-symbols-outlined" style="color: #0b63e5;">medication</span>
                <span>Active Medication Regimen</span>
            </div>

            <!-- Empty Reminders State -->
            <asp:Panel ID="pnlNoMeds" runat="server" Visible="false">
                <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px; text-align: center; margin-bottom: 16px;">
                    <p style="font-size: 13px; color: #64748b; margin: 0 0 12px 0;">No active prescribed medications in your reminder schedule.</p>
                    <a href="MedicineReminder.aspx" style="font-size: 12px; font-weight: 700; color: #0b63e5; text-decoration: none;">+ Add Daily Reminder</a>
                </div>
            </asp:Panel>

            <!-- Medications Repeater -->
            <asp:Repeater ID="rptMedications" runat="server">
                <ItemTemplate>
                    <div class="med-log-card">
                        <span class="med-status-badge">ACTIVE</span>
                        <h4 class="med-log-name"><%# Eval("MedicineName") %></h4>
                        <p class="med-log-sub"><%# Eval("Dosage") %> &bull; <%# Eval("Frequency") %></p>

                        <div style="display: flex; align-items: center; justify-content: space-between; border-top: 1px solid #f1f5f9; padding-top: 12px;">
                            <span class="med-schedule-tag">
                                <span class="material-symbols-outlined" style="font-size: 14px;">alarm</span>
                                <span><%# Eval("ReminderTime") %></span>
                            </span>
                            <a href="MedicineReminder.aspx" style="color: #0b63e5; font-size: 12px; font-weight: 700; text-decoration: none;">Manage &rsaquo;</a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <!-- Add Past Medication Button -->
            <a href="MedicineReminder.aspx" class="btn-add-past-med">
                <span class="material-symbols-outlined" style="font-size: 20px;">add_circle</span>
                <span>Manage Prescriptions &amp; Reminders</span>
            </a>
        </div>
    </div>

    <!-- Modal 1: Add Health Record Modal -->
    <div id="modalAddRecord" class="record-modal-overlay">
        <div class="record-modal-content">
            <div class="modal-header-row">
                <h3 class="modal-title-text">
                    <span class="material-symbols-outlined" style="color: #006970;">note_add</span>
                    <span>Add Clinical Health Record</span>
                </h3>
                <button type="button" class="btn-modal-close" onclick="closeAddRecordModal();">&times;</button>
            </div>

            <!-- Form Inputs -->
            <div class="form-grid-2">
                <div class="form-group-custom">
                    <label class="form-label-custom">Condition / Diagnosis / Title *</label>
                    <asp:TextBox ID="txtCondition" runat="server" CssClass="form-input-custom" placeholder="e.g. Annual Health Checkup"></asp:TextBox>
                </div>
                <div class="form-group-custom">
                    <label class="form-label-custom">Record Category *</label>
                    <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-input-custom">
                        <asp:ListItem Text="Doctor Visit" Value="Doctor Visit"></asp:ListItem>
                        <asp:ListItem Text="Prescription" Value="Prescription"></asp:ListItem>
                        <asp:ListItem Text="Lab Report" Value="Lab Report"></asp:ListItem>
                        <asp:ListItem Text="Vaccination" Value="Vaccination"></asp:ListItem>
                        <asp:ListItem Text="Clinical Note" Value="Clinical Note"></asp:ListItem>
                        <asp:ListItem Text="Surgery / Procedure" Value="Surgery"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="form-grid-2">
                <div class="form-group-custom">
                    <label class="form-label-custom">Attending Physician / Doctor</label>
                    <asp:TextBox ID="txtDoctor" runat="server" CssClass="form-input-custom" placeholder="e.g. Dr. Sarah Jenkins"></asp:TextBox>
                </div>
                <div class="form-group-custom">
                    <label class="form-label-custom">Hospital / Clinic / Lab</label>
                    <asp:TextBox ID="txtHospital" runat="server" CssClass="form-input-custom" placeholder="e.g. MedQuest Diagnostics"></asp:TextBox>
                </div>
            </div>

            <div class="form-grid-2">
                <div class="form-group-custom">
                    <label class="form-label-custom">Date of Record</label>
                    <asp:TextBox ID="txtDate" runat="server" CssClass="form-input-custom" type="date"></asp:TextBox>
                </div>
                <div class="form-group-custom">
                    <label class="form-label-custom">Document / File (Optional)</label>
                    <asp:FileUpload ID="fileAttachment" runat="server" CssClass="form-input-custom" style="padding: 5px;" />
                </div>
            </div>

            <div class="form-group-custom">
                <label class="form-label-custom">Physician Summary / Clinical Notes</label>
                <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-input-custom" placeholder="e.g. Blood pressure stabilized. Follow up scheduled for next quarter."></asp:TextBox>
            </div>

            <asp:Button ID="btnAddRecord" runat="server" Text="Save Health Record to Database" CssClass="btn-modal-save" OnClick="btnAddRecord_Click" />
        </div>
    </div>

    <!-- Modal 2: Patient Health Passport Modal -->
    <div id="modalHealthPassport" class="record-modal-overlay">
        <div class="record-modal-content" style="max-width: 680px;">
            <div class="modal-header-row">
                <h3 class="modal-title-text">
                    <span class="material-symbols-outlined" style="color: #006970;">badge</span>
                    <span>Patient Digital Health Passport</span>
                </h3>
                <button type="button" class="btn-modal-close" onclick="closePassportModal();">&times;</button>
            </div>

            <div class="passport-card" id="printablePassport">
                <div class="passport-header">
                    <div>
                        <div style="font-size: 17px; font-weight: 800; color: #006970; display: flex; align-items: center; gap: 6px;">
                            <span class="material-symbols-outlined" style="font-size: 20px;">health_and_safety</span>
                            <span>MedAssist AI Health Passport</span>
                        </div>
                        <div style="font-size: 10px; color: #64748b; font-weight: 700; text-transform: uppercase; letter-spacing: 0.5px; margin-top: 2px;">
                            Official Verified Medical Identity &bull; Clinical Profile
                        </div>
                    </div>
                    <div style="text-align: right; display: flex; align-items: center; gap: 8px;">
                        <span style="font-size: 12px; font-weight: 800; color: #0f172a; background: #e0f2fe; padding: 4px 10px; border-radius: 6px; border: 1px solid #bae6fd;">
                            <asp:Label ID="lblPassportId" runat="server" Text="MA-00001"></asp:Label>
                        </span>
                        <span class="passport-badge-verified">
                            <span class="material-symbols-outlined" style="font-size: 14px;">verified</span>
                            <span>Verified</span>
                        </span>
                    </div>
                </div>

                <div class="passport-fields-grid">
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px;">person</span> FULL PATIENT NAME</div>
                        <div class="passport-fld-val"><asp:Label ID="lblPassportName" runat="server"></asp:Label></div>
                    </div>
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px; color: #dc2626;">bloodtype</span> BLOOD GROUP</div>
                        <div class="passport-fld-val" style="color: #dc2626;"><asp:Label ID="lblPassportBlood" runat="server"></asp:Label></div>
                    </div>
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px;">calendar_today</span> DATE OF BIRTH &amp; AGE</div>
                        <div class="passport-fld-val"><asp:Label ID="lblPassportDob" runat="server"></asp:Label></div>
                    </div>
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px;">wc</span> GENDER</div>
                        <div class="passport-fld-val"><asp:Label ID="lblPassportGender" runat="server"></asp:Label></div>
                    </div>
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px;">call</span> CONTACT PHONE / EMAIL</div>
                        <div class="passport-fld-val"><asp:Label ID="lblPassportContact" runat="server"></asp:Label></div>
                    </div>
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px; color: #b45309;">e911_emergency</span> EMERGENCY CONTACT</div>
                        <div class="passport-fld-val" style="color: #b45309;"><asp:Label ID="lblPassportEmergency" runat="server"></asp:Label></div>
                    </div>
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px;">home_pin</span> RESIDENTIAL ADDRESS</div>
                        <div class="passport-fld-val" style="font-size: 13px;"><asp:Label ID="lblPassportAddress" runat="server"></asp:Label></div>
                    </div>
                    <div>
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px;">monitor_weight</span> BODY COMPOSITION &amp; BMI</div>
                        <div class="passport-fld-val" style="font-size: 13px; color: #0284c7;"><asp:Label ID="lblPassportVitals" runat="server"></asp:Label></div>
                    </div>
                    <div class="passport-fld-full">
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px;">prescriptions</span> ACTIVE PRESCRIBED MEDICATIONS</div>
                        <div class="passport-fld-val" style="display: flex; flex-wrap: wrap; gap: 4px; padding-top: 2px;">
                            <asp:Literal ID="litPassportMeds" runat="server"></asp:Literal>
                        </div>
                    </div>
                    <div class="passport-fld-full">
                        <div class="passport-fld-lbl"><span class="material-symbols-outlined" style="font-size: 13px; color: #d97706;">warning</span> ALLERGIES &amp; CLINICAL HISTORY</div>
                        <div class="passport-fld-val" style="font-size: 12px; color: #334155; font-weight: 600; line-height: 1.5;"><asp:Label ID="lblPassportHistory" runat="server"></asp:Label></div>
                    </div>
                </div>

                <div style="font-size: 10px; color: #94a3b8; border-top: 1px dashed #cbd5e1; margin-top: 16px; padding-top: 8px; display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 8px;">
                    <span>Generated on: <asp:Label ID="lblPassportGenerated" runat="server"></asp:Label></span>
                    <span style="display: inline-flex; align-items: center; gap: 4px;"><span class="material-symbols-outlined" style="font-size: 12px; color: #006970;">verified_user</span> Encrypted &amp; Clinical AI Certified</span>
                    <span>MedAssist Clinical AI System</span>
                </div>
            </div>

            <button type="button" class="btn-modal-save" onclick="window.print();" style="margin-top: 10px;">
                <span class="material-symbols-outlined" style="font-size: 18px;">print</span>
                <span>Print or Save Passport PDF</span>
            </button>
        </div>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size: 26px;">smart_toy</span>
    </a>

    <script>
        function openAddRecordModal() {
            var m = document.getElementById("modalAddRecord");
            if (m) m.style.display = "flex";
        }

        function closeAddRecordModal() {
            var m = document.getElementById("modalAddRecord");
            if (m) m.style.display = "none";
        }

        function openPassportModal() {
            var m = document.getElementById("modalHealthPassport");
            if (m) m.style.display = "flex";
        }

        function closePassportModal() {
            var m = document.getElementById("modalHealthPassport");
            if (m) m.style.display = "none";
        }

        // Timeline Client Filter
        function filterTimeline(category, btn) {
            var buttons = document.querySelectorAll(".btn-filter-pill");
            buttons.forEach(function (b) { b.classList.remove("active"); });
            if (btn) btn.classList.add("active");

            var cards = document.querySelectorAll(".timeline-card-item");
            cards.forEach(function (card) {
                var cCat = card.getAttribute("data-category") || "";
                if (category === "all" || cCat.includes(category)) {
                    card.style.display = "block";
                } else {
                    card.style.display = "none";
                }
            });
        }

        // Close modal when clicking outside
        window.onclick = function (event) {
            var m1 = document.getElementById("modalAddRecord");
            var m2 = document.getElementById("modalHealthPassport");
            if (event.target == m1) m1.style.display = "none";
            if (event.target == m2) m2.style.display = "none";
        };
    </script>
</asp:Content>
