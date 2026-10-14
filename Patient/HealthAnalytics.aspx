<%@ Page Title="Health Analytics Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HealthAnalytics.aspx.cs" Inherits="MedicineAssistAI.Patient.HealthAnalytics" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .analytics-top-bar {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 24px;
            gap: 20px;
            flex-wrap: wrap;
        }

        .analytics-title {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 6px 0;
            letter-spacing: -0.5px;
        }

        .analytics-sub {
            font-size: 15px;
            color: #64748b;
            margin: 0;
        }

        .top-action-btns {
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }

        .btn-export-report {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            color: #0b63e5;
            padding: 10px 18px;
            border-radius: 10px;
            font-size: 13px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
            box-shadow: 0 2px 6px rgba(0,0,0,0.02);
        }
        .btn-export-report:hover { background: #eff6ff; border-color: #0b63e5; transform: translateY(-1px); }

        .btn-new-record {
            background: #0b63e5;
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
            box-shadow: 0 4px 12px rgba(11, 99, 229, 0.25);
        }
        .btn-new-record:hover { background: #0047ab; transform: translateY(-1px); }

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

        /* Alerts */
        .analytics-alert {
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

        /* Empty Prompt Banner */
        .empty-prompt-card {
            background: linear-gradient(135deg, #eff6ff 0%, #f0fdf4 100%);
            border: 1.5px dashed #93c5fd;
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 24px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 20px;
            flex-wrap: wrap;
        }
        .empty-prompt-title { font-size: 16px; font-weight: 800; color: #1e3a8a; margin: 0 0 4px 0; }
        .empty-prompt-sub { font-size: 13px; color: #475569; margin: 0; line-height: 1.4; }

        /* Main Grid */
        .analytics-grid {
            display: grid;
            grid-template-columns: 1fr 360px;
            gap: 28px;
            align-items: start;
        }

        /* Generic Card Styling */
        .analytics-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.02);
            transition: box-shadow 0.2s;
        }
        .analytics-card:hover { box-shadow: 0 4px 16px rgba(15, 23, 42, 0.04); }

        .card-title-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 12px;
        }

        .card-header-lbl {
            font-size: 17px;
            font-weight: 800;
            color: #0f172a;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .select-days-dropdown {
            padding: 7px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            color: #334155;
            outline: none;
            background: #f8fafc;
            cursor: pointer;
            transition: all 0.2s;
        }
        .select-days-dropdown:focus { border-color: #0b63e5; background: #ffffff; }

        /* Status Badges */
        .badge-status-normal { background: #ecfdf5; color: #059669; border: 1px solid #a7f3d0; padding: 4px 10px; border-radius: 20px; font-size: 11px; font-weight: 800; display: inline-flex; align-items: center; gap: 4px; }
        .badge-status-warning { background: #fffbeb; color: #b45309; border: 1px solid #fde68a; padding: 4px 10px; border-radius: 20px; font-size: 11px; font-weight: 800; display: inline-flex; align-items: center; gap: 4px; }
        .badge-status-alert { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; padding: 4px 10px; border-radius: 20px; font-size: 11px; font-weight: 800; display: inline-flex; align-items: center; gap: 4px; }
        .badge-status-neutral { background: #f1f5f9; color: #64748b; border: 1px solid #e2e8f0; padding: 4px 10px; border-radius: 20px; font-size: 11px; font-weight: 800; display: inline-flex; align-items: center; gap: 4px; }

        /* Summary Stat Row inside Card */
        .card-stats-strip {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
            background: #f8fafc;
            border: 1px solid #f1f5f9;
            border-radius: 12px;
            padding: 12px 16px;
            margin-bottom: 20px;
        }
        .card-stat-col-lbl { font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; margin-bottom: 2px; }
        .card-stat-col-val { font-size: 18px; font-weight: 800; color: #0f172a; line-height: 1.2; }
        .card-stat-col-sub { font-size: 11px; color: #64748b; font-weight: 600; margin-top: 2px; }

        /* Bar Chart Visualization */
        .bar-chart-container {
            height: 190px;
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 12px;
            padding: 24px 16px 10px 16px;
            border-bottom: 1px solid #f1f5f9;
            background: linear-gradient(180deg, #fafcff 0%, #ffffff 100%);
            border-radius: 12px 12px 0 0;
            position: relative;
        }

        .chart-target-guide {
            position: absolute;
            left: 0;
            right: 0;
            bottom: 45%;
            border-top: 1px dashed #cbd5e1;
            z-index: 1;
            pointer-events: none;
        }
        .chart-target-guide span {
            position: absolute;
            right: 12px;
            top: -16px;
            font-size: 9px;
            font-weight: 800;
            color: #94a3b8;
            background: #ffffff;
            padding: 0 4px;
        }

        .chart-bar-item {
            flex: 1;
            border-radius: 6px 6px 0 0;
            transition: all 0.3s ease;
            position: relative;
            z-index: 2;
            cursor: pointer;
            min-width: 14px;
            max-width: 36px;
        }
        .chart-bar-item:hover { opacity: 0.88; transform: scaleY(1.03); }

        .bar-val-popup {
            position: absolute;
            top: -20px;
            left: 50%;
            transform: translateX(-50%);
            font-size: 10px;
            font-weight: 800;
            color: #0f172a;
            white-space: nowrap;
            display: none;
        }
        .chart-bar-item:hover .bar-val-popup { display: block; }

        .chart-labels-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 16px 0 16px;
            font-size: 11px;
            color: #64748b;
            font-weight: 700;
        }

        /* BP & BMI Grid */
        .bp-bmi-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
            margin-bottom: 24px;
        }

        .bp-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.02);
        }

        .bp-val-row {
            display: flex;
            align-items: baseline;
            justify-content: space-between;
            margin: 10px 0 16px 0;
        }
        .bp-num { font-size: 30px; font-weight: 800; color: #0f172a; line-height: 1; letter-spacing: -0.5px; }
        .bp-unit { font-size: 13px; color: #64748b; font-weight: 600; margin-left: 4px; }

        .trend-pill { font-size: 11px; font-weight: 700; padding: 3px 8px; border-radius: 8px; }
        .trend-up { background: #fef2f2; color: #dc2626; }
        .trend-down { background: #f0fdf4; color: #16a34a; }
        .trend-neutral { background: #f1f5f9; color: #64748b; }

        .bp-wave-svg { width: 100%; height: 50px; }

        /* BMI Progress Bar */
        .bmi-range-bar {
            height: 10px;
            border-radius: 10px;
            background: linear-gradient(90deg, #38bdf8 0%, #22c55e 40%, #f59e0b 75%, #ef4444 100%);
            position: relative;
            margin: 24px 0 8px 0;
        }

        .bmi-indicator-dot {
            width: 14px;
            height: 14px;
            background: #0f172a;
            border: 2.5px solid #ffffff;
            border-radius: 50%;
            position: absolute;
            top: -2px;
            left: 50%;
            box-shadow: 0 2px 6px rgba(0,0,0,0.3);
            transition: left 0.4s ease;
            transform: translateX(-50%);
        }

        .bmi-legend-labels {
            display: flex;
            justify-content: space-between;
            font-size: 9px;
            color: #94a3b8;
            font-weight: 800;
            text-transform: uppercase;
        }

        /* Medicine Adherence Card */
        .adherence-main-box {
            display: grid;
            grid-template-columns: 180px 1fr;
            gap: 24px;
            align-items: center;
        }

        .adherence-donut-wrap {
            position: relative;
            width: 130px;
            height: 130px;
            margin: 0 auto;
        }

        .adherence-donut-svg { transform: rotate(-90deg); width: 100%; height: 100%; }
        .donut-bg { fill: none; stroke: #e2e8f0; stroke-width: 12; }
        .donut-fill { fill: none; stroke: #0b63e5; stroke-width: 12; stroke-linecap: round; stroke-dasharray: 314; stroke-dashoffset: 20; transition: stroke-dashoffset 0.5s; }

        .donut-center-text {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            text-align: center;
        }
        .donut-score-num { font-size: 24px; font-weight: 800; color: #0f172a; line-height: 1; }
        .donut-score-sub { font-size: 9px; color: #64748b; font-weight: 800; text-transform: uppercase; margin-top: 2px; }

        .adherence-stat-boxes {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
        }

        .stat-sub-box {
            background: #f8fafc;
            border: 1px solid #f1f5f9;
            border-radius: 12px;
            padding: 14px;
        }
        .stat-sub-lbl { font-size: 10px; font-weight: 800; color: #94a3b8; text-transform: uppercase; margin-bottom: 2px; }
        .stat-sub-val { font-size: 18px; font-weight: 800; }

        /* Right Panel Cards */
        .right-section-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 22px;
            margin-bottom: 24px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.02);
        }

        .refill-row-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 10px 0;
            border-bottom: 1px solid #f1f5f9;
        }
        .refill-row-item:last-child { border-bottom: none; }

        .refill-pill-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .refill-med-name { font-size: 13px; font-weight: 800; color: #0f172a; margin: 0 0 2px 0; }
        .refill-warn-text { font-size: 11px; font-weight: 600; margin: 0; }

        /* AI Health Insight Box */
        .ai-insight-box {
            background: #f0f7ff;
            border: 1px solid #dbeafe;
            border-radius: 14px;
            padding: 18px;
        }

        .ai-insight-text {
            font-size: 13px;
            color: #1e3a8a;
            line-height: 1.5;
            margin: 0 0 16px 0;
        }

        .btn-ask-assistant {
            background: #ffffff;
            border: 1px solid #bfdbfe;
            color: #0b63e5;
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s;
        }
        .btn-ask-assistant:hover { background: #eff6ff; border-color: #0b63e5; }

        /* Schedule Items */
        .schedule-item-row {
            display: flex;
            align-items: center;
            gap: 14px;
            margin-bottom: 14px;
        }
        .schedule-item-row:last-child { margin-bottom: 0; }

        .date-box-mini {
            width: 42px;
            height: 42px;
            border-radius: 10px;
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

        .sched-title { font-size: 13px; font-weight: 800; color: #0f172a; margin: 0 0 2px 0; }
        .sched-time { font-size: 11px; color: #64748b; margin: 0; display: flex; align-items: center; gap: 4px; }

        /* Historical Vitals Table Card */
        .history-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            margin-bottom: 28px;
            box-shadow: 0 2px 10px rgba(15, 23, 42, 0.02);
        }

        .history-table-responsive { width: 100%; overflow-x: auto; }
        .history-table { width: 100%; border-collapse: separate; border-spacing: 0; font-size: 13px; min-width: 650px; }
        .history-table th {
            font-size: 10px;
            font-weight: 800;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            padding: 12px 14px;
            text-align: left;
            background: #f8fafc;
            border-bottom: 2px solid #e2e8f0;
        }
        .history-table th:first-child { border-top-left-radius: 8px; }
        .history-table th:last-child { border-top-right-radius: 8px; }

        .history-row td { padding: 12px 14px; border-bottom: 1px solid #f1f5f9; vertical-align: middle; }
        .history-row:hover { background: #fafcff; }

        .val-normal { color: #16a34a; font-weight: 700; }
        .val-warning { color: #d97706; font-weight: 700; }
        .val-alert { color: #dc2626; font-weight: 700; }

        .btn-del-vital {
            background: #fee2e2;
            border: 1px solid #fecaca;
            color: #dc2626;
            border-radius: 6px;
            padding: 4px 8px;
            font-size: 11px;
            font-weight: 700;
            cursor: pointer;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
            transition: all 0.2s;
        }
        .btn-del-vital:hover { background: #dc2626; color: #ffffff; border-color: #dc2626; }

        /* Modal Popup for Logging Vitals */
        .vitals-modal-overlay {
            position: fixed;
            top: 0; left: 0; right: 0; bottom: 0;
            background: rgba(15, 23, 42, 0.6);
            backdrop-filter: blur(4px);
            z-index: 10000;
            display: none;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }

        .vitals-modal-content {
            background: #ffffff;
            border-radius: 20px;
            max-width: 560px;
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
        .form-input-custom:focus { outline: none; border-color: #0b63e5; }

        .btn-modal-save {
            background: #0b63e5;
            color: #ffffff;
            border: none;
            padding: 12px 24px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            width: 100%;
            cursor: pointer;
            transition: background 0.2s;
            box-shadow: 0 4px 12px rgba(11, 99, 229, 0.25);
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-modal-save:hover { background: #0047ab; }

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
            .analytics-grid { grid-template-columns: 1fr; }
            .analytics-top-bar { flex-direction: column; align-items: stretch; }
        }

        @media (max-width: 768px) {
            .bp-bmi-grid { grid-template-columns: 1fr; }
            .adherence-main-box { grid-template-columns: 1fr; text-align: center; }
            .top-action-btns { flex-direction: column; width: 100%; }
            .btn-export-report, .btn-new-record, .btn-sample-data { width: 100%; justify-content: center; }
            .form-grid-2 { grid-template-columns: 1fr; }
        }

        @media (max-width: 576px) {
            .analytics-title { font-size: 24px; }
            .analytics-card, .bp-card, .right-section-card, .history-card { padding: 18px; }
            .card-stats-strip { grid-template-columns: 1fr; }
            .adherence-stat-boxes { grid-template-columns: 1fr; }
        }

        /* Print Styles */
        @media print {
            body { background: #ffffff !important; }
            .top-action-btns, .btn-export-report, .btn-new-record, .btn-sample-data, .floating-chat-fab, .vitals-modal-overlay, .btn-del-vital { display: none !important; }
            .analytics-card, .bp-card, .right-section-card, .history-card { border: 1px solid #ccc !important; box-shadow: none !important; break-inside: avoid; }
            .analytics-grid { grid-template-columns: 1fr !important; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Top Header -->
    <div class="analytics-top-bar">
        <div>
            <h1 class="analytics-title">Health Analytics Dashboard</h1>
            <p class="analytics-sub">Longitudinal vital tracking, glycemic trends, and clinical AI health intelligence.</p>
        </div>

        <div class="top-action-btns">
            <!-- Sample Data Seeding Button -->
            <asp:LinkButton ID="btnSeedSample" runat="server" OnClick="btnSeedSample_Click" CssClass="btn-sample-data" CausesValidation="false" title="Generate realistic clinical demo data">
                <span class="material-symbols-outlined" style="font-size: 16px; color: #0b63e5;">science</span>
                <span>Load Sample Data</span>
            </asp:LinkButton>

            <!-- Export PDF / Print -->
            <button type="button" class="btn-export-report" onclick="window.print();" title="Print or Save PDF report">
                <span class="material-symbols-outlined" style="font-size: 18px;">download</span>
                <span>Export Report</span>
            </button>

            <!-- Open Log Vitals Modal -->
            <button type="button" class="btn-new-record" onclick="openLogModal();" title="Record new blood sugar, BP, or weight">
                <span class="material-symbols-outlined" style="font-size: 18px;">add</span>
                <span>+ Log Vitals</span>
            </button>
        </div>
    </div>

    <!-- Alert / Status Banner -->
    <asp:Label ID="lblMessage" runat="server" EnableViewState="false"></asp:Label>

    <!-- Empty State Onboarding Prompt -->
    <asp:Panel ID="pnlEmptyPrompt" runat="server" Visible="false">
        <div class="empty-prompt-card">
            <div>
                <h3 class="empty-prompt-title">Ready to Track Your Health Analytics?</h3>
                <p class="empty-prompt-sub">You have not logged any vitals yet. Click <strong>'+ Log Vitals'</strong> to record your latest reading, or click <strong>'Load Sample Data'</strong> to explore realistic clinical charts.</p>
            </div>
            <div style="display: flex; gap: 10px;">
                <button type="button" class="btn-new-record" onclick="openLogModal();">+ Log First Vital</button>
            </div>
        </div>
    </asp:Panel>

    <!-- Main Grid -->
    <div class="analytics-grid">
        <!-- Left Column -->
        <div>
            <!-- Blood Sugar (HbA1c & Fasting Glucose) Card -->
            <div class="analytics-card">
                <div class="card-title-row">
                    <h3 class="card-header-lbl">
                        <span class="material-symbols-outlined" style="color: #0b63e5;">water_drop</span>
                        <span>Blood Glucose &amp; Glycemic Trend</span>
                    </h3>
                    <div style="display: flex; align-items: center; gap: 10px;">
                        <asp:Label ID="lblGlucoseStatusBadge" runat="server" CssClass="badge-status-normal" Text="OPTIMAL"></asp:Label>
                        <asp:DropDownList ID="ddlTimeframe" runat="server" AutoPostBack="true" OnSelectedIndexChanged="ddlTimeframe_SelectedIndexChanged" CssClass="select-days-dropdown">
                            <asp:ListItem Text="Last 7 Days" Value="7"></asp:ListItem>
                            <asp:ListItem Text="Last 30 Days" Value="30" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Last 90 Days" Value="90"></asp:ListItem>
                            <asp:ListItem Text="All Recorded" Value="all"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- Stats Strip -->
                <div class="card-stats-strip">
                    <div>
                        <div class="card-stat-col-lbl">LATEST READING</div>
                        <div class="card-stat-col-val"><asp:Label ID="lblLatestGlucose" runat="server" Text="98"></asp:Label> <span style="font-size:12px;color:#64748b;">mg/dL</span></div>
                        <div class="card-stat-col-sub"><asp:Label ID="lblGlucoseContextSub" runat="server" Text="Fasting / Target: &lt; 100"></asp:Label></div>
                    </div>
                    <div>
                        <div class="card-stat-col-lbl">PERIOD AVERAGE</div>
                        <div class="card-stat-col-val" style="color:#0b63e5;"><asp:Label ID="lblAvgGlucose" runat="server" Text="104 mg/dL"></asp:Label></div>
                        <div class="card-stat-col-sub">Target &lt; 110 mg/dL</div>
                    </div>
                    <div>
                        <div class="card-stat-col-lbl">RECORDED RANGE</div>
                        <div class="card-stat-col-val" style="font-size:15px;margin-top:2px;"><asp:Label ID="lblMinMaxGlucose" runat="server" Text="Min: 92 | Max: 125"></asp:Label></div>
                        <div class="card-stat-col-sub">Variability: Controlled</div>
                    </div>
                </div>

                <!-- Interactive Bar Chart -->
                <div class="bar-chart-container">
                    <div class="chart-target-guide">
                        <span>NORMAL THRESHOLD (100 mg/dL)</span>
                    </div>
                    <asp:Literal ID="litGlucoseBars" runat="server"></asp:Literal>
                </div>
                <div class="chart-labels-row">
                    <asp:Literal ID="litGlucoseLabels" runat="server"></asp:Literal>
                </div>
            </div>

            <!-- BP & BMI 2 Columns Grid -->
            <div class="bp-bmi-grid">
                <!-- Blood Pressure Card -->
                <div class="bp-card">
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <span style="font-size: 11px; font-weight: 800; color: #64748b; text-transform: uppercase;">BLOOD PRESSURE &amp; PULSE</span>
                        <asp:Label ID="lblBpTrend" runat="server" CssClass="trend-pill trend-down" Text="Stable"></asp:Label>
                    </div>

                    <div class="bp-val-row">
                        <div>
                            <asp:Label ID="lblBpNum" runat="server" CssClass="bp-num" Text="118/76"></asp:Label>
                            <span class="bp-unit">mmHg</span>
                        </div>
                        <div style="text-align: right;">
                            <div style="font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase;">PULSE</div>
                            <div style="font-size: 16px; font-weight: 800; color: #0f172a;"><asp:Label ID="lblPulseNum" runat="server" Text="72"></asp:Label> <span style="font-size:11px;color:#64748b;">bpm</span></div>
                        </div>
                    </div>

                    <div style="margin-bottom: 12px;">
                        <asp:Label ID="lblBpCategory" runat="server" CssClass="badge-status-normal" Text="Optimal (Normal)"></asp:Label>
                    </div>

                    <svg class="bp-wave-svg" viewBox="0 0 200 40">
                        <asp:Literal ID="litBpSvgWave" runat="server"></asp:Literal>
                    </svg>
                </div>

                <!-- BMI Index Card -->
                <div class="bp-card">
                    <div style="display: flex; justify-content: space-between; align-items: center;">
                        <span style="font-size: 11px; font-weight: 800; color: #64748b; text-transform: uppercase;">BODY MASS INDEX (BMI)</span>
                        <asp:Label ID="lblBmiCategory" runat="server" CssClass="badge-status-normal" Text="Healthy Range"></asp:Label>
                    </div>

                    <div class="bp-val-row">
                        <div>
                            <asp:Label ID="lblBmiNum" runat="server" CssClass="bp-num" Text="23.4"></asp:Label>
                            <span class="bp-unit">kg/m&sup2;</span>
                        </div>
                        <div style="text-align: right;">
                            <div style="font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase;">WEIGHT</div>
                            <div style="font-size: 14px; font-weight: 800; color: #0f172a;"><asp:Label ID="lblWeightSub" runat="server" Text="69.8 kg | 172 cm"></asp:Label></div>
                        </div>
                    </div>

                    <div class="bmi-range-bar">
                        <div class="bmi-indicator-dot" id="bmiIndicatorDot" runat="server"></div>
                    </div>
                    <div class="bmi-legend-labels">
                        <span>Under</span>
                        <span>Normal (18.5-24.9)</span>
                        <span>Over</span>
                        <span>Obese</span>
                    </div>

                    <div style="font-size: 11px; color: #059669; font-weight: 700; margin-top: 10px; text-align: center;">
                        <asp:Label ID="lblIdealRange" runat="server" Text="Target: 55-73 kg"></asp:Label>
                    </div>
                </div>
            </div>

            <!-- Medicine Adherence Card -->
            <div class="analytics-card">
                <div class="card-title-row" style="margin-bottom: 16px;">
                    <h3 class="card-header-lbl">
                        <span class="material-symbols-outlined" style="color: #0b63e5;">verified</span>
                        <span>Medication Dose Adherence</span>
                    </h3>
                    <asp:Label ID="lblAdherencePill" runat="server" CssClass="badge-status-normal" Text="EXCELLENT"></asp:Label>
                </div>

                <div class="adherence-main-box">
                    <!-- Donut Chart -->
                    <div class="adherence-donut-wrap">
                        <svg class="adherence-donut-svg" viewBox="0 0 120 120">
                            <circle class="donut-bg" cx="60" cy="60" r="50"></circle>
                            <circle class="donut-fill" id="adherenceDonutFill" runat="server" cx="60" cy="60" r="50"></circle>
                        </svg>
                        <div class="donut-center-text">
                            <div class="donut-score-num"><asp:Label ID="lblAdherenceScore" runat="server" Text="94%"></asp:Label></div>
                            <div class="donut-score-sub">30-Day Rate</div>
                        </div>
                    </div>

                    <div>
                        <p style="font-size: 13px; color: #475569; margin: 0 0 14px 0; line-height: 1.5;">
                            <asp:Label ID="lblAdherenceSummary" runat="server" Text="You have taken almost all scheduled medication doses this month. Consistent compliance directly prevents glycemic and cardiovascular spikes."></asp:Label>
                        </p>

                        <div class="adherence-stat-boxes">
                            <div class="stat-sub-box">
                                <div class="stat-sub-lbl">DOSES TAKEN</div>
                                <div class="stat-sub-val" style="color: #0b63e5;"><asp:Label ID="lblDosesTaken" runat="server" Text="58 Doses"></asp:Label></div>
                            </div>
                            <div class="stat-sub-box" style="background: #fef2f2; border-color: #fecaca;">
                                <div class="stat-sub-lbl" style="color: #ef4444;">MISSED DOSES</div>
                                <div class="stat-sub-val" style="color: #dc2626;"><asp:Label ID="lblDosesMissed" runat="server" Text="2 Doses"></asp:Label></div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Historical Vitals Log Table Card -->
            <div class="history-card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px;">
                    <h3 class="card-header-lbl">
                        <span class="material-symbols-outlined" style="color: #0b63e5;">history</span>
                        <span>Recent Vital Readings Log</span>
                    </h3>
                    <button type="button" class="btn-export-report" onclick="openLogModal();" style="padding: 6px 12px; font-size: 12px;">+ Add Entry</button>
                </div>

                <div class="history-table-responsive">
                    <table class="history-table">
                        <thead>
                            <tr>
                                <th style="width: 25%;">DATE &amp; TIME</th>
                                <th style="width: 22%;">BLOOD GLUCOSE</th>
                                <th style="width: 20%;">BLOOD PRESSURE</th>
                                <th style="width: 13%;">PULSE</th>
                                <th style="width: 15%;">WEIGHT / BMI</th>
                                <th style="width: 5%; text-align: center;">ACTION</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptVitalsHistory" runat="server" OnItemCommand="rptVitalsHistory_ItemCommand">
                                <ItemTemplate>
                                    <tr class="history-row">
                                        <td style="font-weight: 700; color: #0f172a;"><%# Eval("DateStr") %></td>
                                        <td class='<%# Eval("GlucoseBadgeClass") %>'><%# Eval("GlucoseStr") %></td>
                                        <td style="font-weight: 700;"><%# Eval("BpStr") %></td>
                                        <td><%# Eval("PulseStr") %></td>
                                        <td><%# Eval("WeightBmiStr") %></td>
                                        <td style="text-align: center;">
                                            <asp:LinkButton ID="btnDelVital" runat="server" CommandName="DeleteVital" CommandArgument='<%# Eval("VitalID") %>' CssClass="btn-del-vital" title="Delete record">
                                                <span class="material-symbols-outlined" style="font-size: 14px;">delete</span>
                                            </asp:LinkButton>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Right Column -->
        <div>
            <!-- Active Prescriptions & Refills -->
            <div class="right-section-card">
                <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 14px;">
                    <h4 style="font-size: 15px; font-weight: 800; color: #0f172a; margin: 0; display: flex; align-items: center; gap: 6px;">
                        <span class="material-symbols-outlined" style="color: #0b63e5; font-size: 18px;">notifications_active</span>
                        <span>Medication Schedule</span>
                    </h4>
                    <a href="MedicineReminder.aspx" style="font-size: 12px; font-weight: 700; color: #0b63e5; text-decoration: none;">Manage &rsaquo;</a>
                </div>

                <asp:Literal ID="litRefillsList" runat="server"></asp:Literal>
            </div>

            <!-- AI Clinical Health Insights -->
            <div class="right-section-card">
                <div style="font-size: 11px; font-weight: 800; color: #0b63e5; letter-spacing: 0.6px; margin-bottom: 12px; display: flex; align-items: center; gap: 6px;">
                    <span class="material-symbols-outlined" style="font-size: 16px;">auto_awesome</span>
                    <span>AI CLINICAL HEALTH INSIGHT</span>
                </div>

                <div class="ai-insight-box">
                    <p class="ai-insight-text">
                        <asp:Literal ID="litAiInsightText" runat="server"></asp:Literal>
                    </p>

                    <a href="ChatBot.aspx" class="btn-ask-assistant">
                        <span>Ask AI Health Assistant</span>
                        <span class="material-symbols-outlined" style="font-size: 16px;">arrow_forward</span>
                    </a>
                </div>
            </div>

            <!-- Clinical Care Routine -->
            <div class="right-section-card">
                <h4 style="font-size: 15px; font-weight: 800; color: #0f172a; margin: 0 0 16px 0;">Preventative Care Plan</h4>

                <div class="schedule-item-row">
                    <div class="date-box-mini">
                        <span style="font-size: 9px;">WEEK</span>
                        <span style="font-size: 15px;">01</span>
                    </div>
                    <div>
                        <h5 class="sched-title">Morning Fasting Glucose Check</h5>
                        <p class="sched-time"><span class="material-symbols-outlined" style="font-size: 14px;">schedule</span>Before breakfast, 3x per week</p>
                    </div>
                </div>

                <div class="schedule-item-row">
                    <div class="date-box-mini" style="background: #f0fdf4; color: #16a34a;">
                        <span style="font-size: 9px;">WEEK</span>
                        <span style="font-size: 15px;">02</span>
                    </div>
                    <div>
                        <h5 class="sched-title">Resting Blood Pressure Log</h5>
                        <p class="sched-time"><span class="material-symbols-outlined" style="font-size: 14px;">vital_signs</span>Evening post-relaxation log</p>
                    </div>
                </div>

                <div class="schedule-item-row">
                    <div class="date-box-mini" style="background: #fffbeb; color: #b45309;">
                        <span style="font-size: 9px;">MON</span>
                        <span style="font-size: 15px;">01</span>
                    </div>
                    <div>
                        <h5 class="sched-title">Weight &amp; BMI Progress</h5>
                        <p class="sched-time"><span class="material-symbols-outlined" style="font-size: 14px;">scale</span>Bi-weekly morning check</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Dialog for Logging New Vitals -->
    <div id="modalLogVitals" class="vitals-modal-overlay">
        <div class="vitals-modal-content">
            <div class="modal-header-row">
                <h3 class="modal-title-text">
                    <span class="material-symbols-outlined" style="color: #0b63e5;">add_circle</span>
                    <span>Log New Health Vitals</span>
                </h3>
                <button type="button" class="btn-modal-close" onclick="closeLogModal();">&times;</button>
            </div>

            <!-- Glucose Inputs -->
            <div class="form-grid-2">
                <div class="form-group-custom">
                    <label class="form-label-custom">Blood Glucose (mg/dL)</label>
                    <asp:TextBox ID="txtLogGlucose" runat="server" CssClass="form-input-custom" placeholder="e.g. 98.5" type="number" step="0.1"></asp:TextBox>
                </div>
                <div class="form-group-custom">
                    <label class="form-label-custom">Meal Context</label>
                    <asp:DropDownList ID="ddlLogContext" runat="server" CssClass="form-input-custom">
                        <asp:ListItem Text="Fasting" Value="Fasting"></asp:ListItem>
                        <asp:ListItem Text="Post-Meal (2h)" Value="Post-meal"></asp:ListItem>
                        <asp:ListItem Text="Bedtime" Value="Bedtime"></asp:ListItem>
                        <asp:ListItem Text="Random" Value="Random"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <!-- Blood Pressure & Pulse -->
            <div class="form-grid-2">
                <div class="form-group-custom">
                    <label class="form-label-custom">Blood Pressure (Sys / Dia)</label>
                    <div style="display: flex; gap: 8px; align-items: center;">
                        <asp:TextBox ID="txtLogSystolic" runat="server" CssClass="form-input-custom" placeholder="Sys (120)" type="number"></asp:TextBox>
                        <span style="font-weight: 800; color: #94a3b8;">/</span>
                        <asp:TextBox ID="txtLogDiastolic" runat="server" CssClass="form-input-custom" placeholder="Dia (80)" type="number"></asp:TextBox>
                    </div>
                </div>
                <div class="form-group-custom">
                    <label class="form-label-custom">Heart Rate / Pulse (bpm)</label>
                    <asp:TextBox ID="txtLogHeartRate" runat="server" CssClass="form-input-custom" placeholder="e.g. 72" type="number"></asp:TextBox>
                </div>
            </div>

            <!-- Weight & Height -->
            <div class="form-grid-2">
                <div class="form-group-custom">
                    <label class="form-label-custom">Body Weight (kg)</label>
                    <asp:TextBox ID="txtLogWeight" runat="server" CssClass="form-input-custom" placeholder="e.g. 69.5" type="number" step="0.1"></asp:TextBox>
                </div>
                <div class="form-group-custom">
                    <label class="form-label-custom">Height (cm)</label>
                    <asp:TextBox ID="txtLogHeight" runat="server" CssClass="form-input-custom" placeholder="e.g. 172" type="number" step="0.5"></asp:TextBox>
                </div>
            </div>

            <!-- Date & Time -->
            <div class="form-group-custom">
                <label class="form-label-custom">Recorded Date &amp; Time</label>
                <asp:TextBox ID="txtLogDate" runat="server" CssClass="form-input-custom" type="datetime-local"></asp:TextBox>
            </div>

            <!-- Notes -->
            <div class="form-group-custom">
                <label class="form-label-custom">Clinical Notes / Symptoms (Optional)</label>
                <asp:TextBox ID="txtLogNotes" runat="server" CssClass="form-input-custom" placeholder="e.g. Felt fine, post morning walk"></asp:TextBox>
            </div>

            <asp:Button ID="btnSaveVitals" runat="server" Text="Save Vital Reading to Database" CssClass="btn-modal-save" OnClick="btnSaveVitals_Click" />
        </div>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size: 26px;">smart_toy</span>
    </a>

    <script>
        function openLogModal() {
            var modal = document.getElementById("modalLogVitals");
            if (modal) modal.style.display = "flex";
        }

        function closeLogModal() {
            var modal = document.getElementById("modalLogVitals");
            if (modal) modal.style.display = "none";
        }

        // Close modal when clicking outside content
        window.onclick = function (event) {
            var modal = document.getElementById("modalLogVitals");
            if (event.target == modal) {
                modal.style.display = "none";
            }
        };
    </script>
</asp:Content>
