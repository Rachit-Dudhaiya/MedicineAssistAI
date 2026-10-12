<%@ Page Title="Health Analytics Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HealthAnalytics.aspx.cs" Inherits="MedicineAssistAI.Patient.HealthAnalytics" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .analytics-top-bar {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 28px;
            gap: 20px;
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
            gap: 12px;
        }

        .btn-export-report {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            color: #0b63e5;
            padding: 11px 20px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.2s;
        }
        .btn-export-report:hover { background: #f0f7ff; border-color: #0b63e5; }

        .btn-new-record {
            background: #006970;
            color: #ffffff;
            border: none;
            padding: 11px 22px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.2s;
            box-shadow: 0 4px 12px rgba(0, 105, 112, 0.25);
        }
        .btn-new-record:hover { background: #00545a; }

        /* Main Grid */
        .analytics-grid {
            display: grid;
            grid-template-columns: 1fr 360px;
            gap: 28px;
            align-items: start;
        }

        /* Blood Sugar Card */
        .analytics-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .card-title-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 24px;
        }

        .card-header-lbl {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .select-days-dropdown {
            padding: 6px 12px;
            border: 1px solid #cbd5e1;
            border-radius: 8px;
            font-size: 12px;
            font-weight: 600;
            color: #475569;
            outline: none;
            background: #ffffff;
        }

        /* Bar Chart Visualization */
        .bar-chart-container {
            height: 180px;
            display: flex;
            align-items: flex-end;
            justify-content: space-between;
            gap: 12px;
            padding: 0 16px 10px 16px;
            border-bottom: 1px solid #f1f5f9;
        }

        .chart-bar-item {
            flex: 1;
            background: linear-gradient(180deg, #0b63e5 0%, #60a5fa 100%);
            border-radius: 6px 6px 0 0;
            transition: height 0.3s ease;
            position: relative;
        }
        .chart-bar-item:hover { opacity: 0.85; }

        .chart-labels-row {
            display: flex;
            justify-content: space-between;
            padding: 12px 16px 0 16px;
            font-size: 12px;
            color: #64748b;
            font-weight: 600;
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
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .bp-val-row {
            display: flex;
            align-items: baseline;
            gap: 8px;
            margin: 8px 0 16px 0;
        }
        .bp-num { font-size: 28px; font-weight: 800; color: #0f172a; }
        .bp-unit { font-size: 13px; color: #64748b; font-weight: 600; }

        .bp-wave-svg { width: 100%; height: 50px; }

        /* BMI Progress Bar */
        .bmi-range-bar {
            height: 10px;
            border-radius: 10px;
            background: linear-gradient(90deg, #38bdf8 0%, #22c55e 50%, #f97316 100%);
            position: relative;
            margin: 20px 0 8px 0;
        }

        .bmi-indicator-dot {
            width: 12px;
            height: 12px;
            background: #0f172a;
            border: 2px solid #ffffff;
            border-radius: 50%;
            position: absolute;
            top: -1px;
            left: 55%;
            box-shadow: 0 2px 4px rgba(0,0,0,0.2);
        }

        .bmi-legend-labels {
            display: flex;
            justify-content: space-between;
            font-size: 10px;
            color: #94a3b8;
            font-weight: 700;
        }

        /* Medicine Adherence Card */
        .adherence-main-box {
            display: grid;
            grid-template-columns: 200px 1fr;
            gap: 28px;
            align-items: center;
        }

        .adherence-donut-wrap {
            position: relative;
            width: 140px;
            height: 140px;
            margin: 0 auto;
        }

        .adherence-donut-svg { transform: rotate(-90deg); width: 100%; height: 100%; }
        .donut-bg { fill: none; stroke: #e2e8f0; stroke-width: 12; }
        .donut-fill { fill: none; stroke: #0b63e5; stroke-width: 12; stroke-linecap: round; stroke-dasharray: 314; stroke-dashoffset: 18; }

        .donut-center-text {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            text-align: center;
        }
        .donut-score-num { font-size: 26px; font-weight: 800; color: #0f172a; line-height: 1; }
        .donut-score-sub { font-size: 9px; color: #64748b; font-weight: 700; }

        .adherence-stat-boxes {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .stat-sub-box {
            background: #f8fafc;
            border-radius: 12px;
            padding: 16px;
        }
        .stat-sub-lbl { font-size: 10px; font-weight: 800; color: #94a3b8; text-transform: uppercase; margin-bottom: 4px; }
        .stat-sub-val { font-size: 20px; font-weight: 800; }

        /* Right Panel Cards */
        .right-section-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            margin-bottom: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .refill-row-item {
            display: flex;
            align-items: center;
            gap: 12px;
            padding: 12px 0;
            border-bottom: 1px solid #f1f5f9;
        }
        .refill-row-item:last-child { border-bottom: none; }

        .refill-pill-icon {
            width: 36px;
            height: 36px;
            border-radius: 10px;
            background: #fef2f2;
            color: #ef4444;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .refill-med-name { font-size: 13px; font-weight: 800; color: #0f172a; margin: 0 0 2px 0; }
        .refill-warn-text { font-size: 11px; color: #dc2626; font-weight: 600; margin: 0; }
        .refill-order-link { font-size: 12px; font-weight: 700; color: #0b63e5; text-decoration: none; margin-top: 2px; display: inline-block; }

        /* AI Health Insight Box */
        .ai-insight-box {
            background: #f0f7ff;
            border: 1px solid #dbeafe;
            border-radius: 16px;
            padding: 20px;
        }

        .ai-insight-quote {
            font-size: 13px;
            color: #334155;
            line-height: 1.6;
            font-style: italic;
            margin: 0 0 16px 0;
        }

        .btn-ask-assistant {
            background: #ffffff;
            border: 1px solid #cbd5e1;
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

        /* Upcoming Schedule */
        .schedule-item-row {
            display: flex;
            align-items: center;
            gap: 16px;
            margin-bottom: 16px;
        }
        .schedule-item-row:last-child { margin-bottom: 0; }

        .date-box-mini {
            width: 44px;
            height: 44px;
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

        .sched-title { font-size: 14px; font-weight: 800; color: #0f172a; margin: 0 0 2px 0; }
        .sched-time { font-size: 11px; color: #64748b; margin: 0; }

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

        .btn-export-report, .btn-new-record { min-height: 44px; }
        .btn-ask-assistant { min-height: 44px; }

        @media (max-width: 992px) {
            .analytics-grid { grid-template-columns: 1fr; }
            .analytics-top-bar { flex-direction: column; align-items: stretch; }
        }

        @media (max-width: 768px) {
            .bp-bmi-grid { grid-template-columns: 1fr; }
            .adherence-main-box { grid-template-columns: 1fr; text-align: center; }
            .top-action-btns { flex-direction: column; }
            .btn-export-report, .btn-new-record { width: 100%; justify-content: center; }
        }

        @media (max-width: 576px) {
            .analytics-title { font-size: 24px; }
            .analytics-card, .bp-card, .right-section-card { padding: 18px; }
            .adherence-stat-boxes { grid-template-columns: 1fr; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Top Header -->
    <div class="analytics-top-bar">
        <div>
            <h1 class="analytics-title">Health Analytics Dashboard</h1>
            <p class="analytics-sub">Real-time health trends and clinical metrics overview.</p>
        </div>

        <div class="top-action-btns">
            <button type="button" class="btn-export-report" onclick="alert('Exporting Health Analytics Report PDF...');">
                <span class="material-symbols-outlined" style="font-size: 18px;">download</span>
                <span>Export Report</span>
            </button>
            <a href="HealthRecord.aspx" class="btn-new-record">
                <span class="material-symbols-outlined" style="font-size: 18px;">add</span>
                <span>New Record</span>
            </a>
        </div>
    </div>

    <!-- Main Grid -->
    <div class="analytics-grid">
        <!-- Left Column -->
        <div>
            <!-- Blood Sugar (HbA1c) Card -->
            <div class="analytics-card">
                <div class="card-title-row">
                    <h3 class="card-header-lbl">
                        <span class="material-symbols-outlined" style="color:#0b63e5;">water_drop</span>
                        Blood Sugar (HbA1c)
                    </h3>
                    <select class="select-days-dropdown">
                        <option>Last 30 Days</option>
                        <option>Last 90 Days</option>
                        <option>Last 6 Months</option>
                    </select>
                </div>

                <!-- Bar Chart -->
                <div class="bar-chart-container">
                    <div class="chart-bar-item" style="height: 50%;" title="01 Oct: 95 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 70%;" title="04 Oct: 110 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 55%;" title="07 Oct: 98 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 85%;" title="10 Oct: 125 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 65%;" title="13 Oct: 105 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 48%;" title="16 Oct: 92 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 75%;" title="20 Oct: 118 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 58%;" title="24 Oct: 100 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 90%;" title="28 Oct: 130 mg/dL"></div>
                    <div class="chart-bar-item" style="height: 72%;" title="30 Oct: 115 mg/dL"></div>
                </div>
                <div class="chart-labels-row">
                    <span>01 Oct</span>
                    <span>10 Oct</span>
                    <span>20 Oct</span>
                    <span>30 Oct</span>
                </div>
            </div>

            <!-- BP & BMI 2 Columns Grid -->
            <div class="bp-bmi-grid">
                <!-- Blood Pressure Card -->
                <div class="bp-card">
                    <div style="display:flex;justify-content:space-between;align-items:center;">
                        <span style="font-size:11px;font-weight:800;color:#64748b;text-transform:uppercase;">BLOOD PRESSURE</span>
                        <span style="font-size:11px;font-weight:700;color:#16a34a;background:#f0fdf4;padding:2px 8px;border-radius:10px;">~2%</span>
                    </div>

                    <div class="bp-val-row">
                        <span class="bp-num">118/76</span>
                        <span class="bp-unit">mmHg</span>
                    </div>

                    <svg class="bp-wave-svg" viewBox="0 0 200 40">
                        <path d="M0,25 Q30,5 60,25 T120,25 T180,10 T200,25" fill="none" stroke="#10b981" stroke-width="3" stroke-linecap="round" />
                    </svg>
                </div>

                <!-- BMI Index Card -->
                <div class="bp-card">
                    <div style="display:flex;justify-content:space-between;align-items:center;">
                        <span style="font-size:11px;font-weight:800;color:#64748b;text-transform:uppercase;">BMI INDEX</span>
                        <span style="font-size:11px;font-weight:700;color:#475569;background:#f1f5f9;padding:2px 8px;border-radius:10px;">Healthy Range</span>
                    </div>

                    <div class="bp-val-row">
                        <span class="bp-num">23.4</span>
                        <span class="bp-unit">kg/m&sup2;</span>
                    </div>

                    <div class="bmi-range-bar">
                        <div class="bmi-indicator-dot"></div>
                    </div>
                    <div class="bmi-legend-labels">
                        <span>Underweight</span>
                        <span>Healthy</span>
                        <span>Overweight</span>
                    </div>
                </div>
            </div>

            <!-- Medicine Adherence Card -->
            <div class="analytics-card">
                <div class="card-title-row" style="margin-bottom:16px;">
                    <h3 class="card-header-lbl">Medicine Adherence</h3>
                    <span style="background:#dcfce7;color:#15803d;padding:4px 12px;border-radius:20px;font-size:11px;font-weight:800;">EXCELLENT</span>
                </div>

                <div class="adherence-main-box">
                    <!-- Donut Chart -->
                    <div class="adherence-donut-wrap">
                        <svg class="adherence-donut-svg" viewBox="0 0 120 120">
                            <circle class="donut-bg" cx="60" cy="60" r="50"></circle>
                            <circle class="donut-fill" cx="60" cy="60" r="50"></circle>
                        </svg>
                        <div class="donut-center-text">
                            <div class="donut-score-num">94%</div>
                            <div class="donut-score-sub">Monthly Score</div>
                        </div>
                    </div>

                    <div>
                        <p style="font-size:13px;color:#64748b;margin:0 0 16px 0;line-height:1.5;">
                            You have missed only 2 doses this month. Consistent adherence is improving your cardiovascular metrics.
                        </p>

                        <div class="adherence-stat-boxes">
                            <div class="stat-sub-box">
                                <div class="stat-sub-lbl">COMPLETED</div>
                                <div class="stat-sub-val" style="color:#0b63e5;">58 Doses</div>
                            </div>
                            <div class="stat-sub-box" style="background:#fef2f2;">
                                <div class="stat-sub-lbl" style="color:#ef4444;">MISSED</div>
                                <div class="stat-sub-val" style="color:#dc2626;">2 Doses</div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Column -->
        <div>
            <!-- Refill Alerts -->
            <div class="right-section-card">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:16px;">
                    <h4 style="font-size:15px;font-weight:800;color:#0f172a;margin:0;display:flex;align-items:center;gap:6px;">
                        <span class="material-symbols-outlined" style="color:#0b63e5;font-size:18px;">notifications</span>
                        Refill Alerts
                    </h4>
                    <a href="MedicineReminder.aspx" style="font-size:12px;font-weight:700;color:#0b63e5;text-decoration:none;">View All</a>
                </div>

                <div class="refill-row-item">
                    <div class="refill-pill-icon">
                        <span class="material-symbols-outlined" style="font-size:20px;">medication</span>
                    </div>
                    <div>
                        <h5 class="refill-med-name">Lisinopril 10mg</h5>
                        <p class="refill-warn-text">Only 3 doses remaining</p>
                        <a href="MedicineReminder.aspx" class="refill-order-link">Order Now &rsaquo;</a>
                    </div>
                </div>

                <div class="refill-row-item">
                    <div class="refill-pill-icon" style="background:#f0f7ff;color:#0b63e5;">
                        <span class="material-symbols-outlined" style="font-size:20px;">pill</span>
                    </div>
                    <div>
                        <h5 class="refill-med-name">Metformin HCL</h5>
                        <p style="font-size:11px;color:#64748b;margin:0;">7 days remaining</p>
                    </div>
                </div>
            </div>

            <!-- AI Health Insight -->
            <div class="right-section-card">
                <div style="font-size:11px;font-weight:800;color:#0b63e5;letter-spacing:0.6px;margin-bottom:12px;display:flex;align-items:center;gap:6px;">
                    <span class="material-symbols-outlined" style="font-size:16px;">auto_awesome</span>
                    AI HEALTH INSIGHT
                </div>

                <div class="ai-insight-box">
                    <p class="ai-insight-quote">
                        "Your blood sugar spikes appear to correlate with evening meals on weekends. Consider adjusting carbohydrate intake during these periods."
                    </p>

                    <a href="ChatBot.aspx" class="btn-ask-assistant">
                        <span>Ask Assistant</span>
                        <span class="material-symbols-outlined" style="font-size:16px;">arrow_forward</span>
                    </a>
                </div>
            </div>

            <!-- Upcoming Schedule -->
            <div class="right-section-card">
                <h4 style="font-size:15px;font-weight:800;color:#0f172a;margin:0 0 16px 0;">Upcoming Schedule</h4>

                <div class="schedule-item-row">
                    <div class="date-box-mini">
                        <span style="font-size:9px;">OCT</span>
                        <span style="font-size:16px;">24</span>
                    </div>
                    <div>
                        <h5 class="sched-title">Annual Physical</h5>
                        <p class="sched-time"><span class="material-symbols-outlined" style="font-size:14px;vertical-align:middle;margin-right:2px;">schedule</span>09:30 AM</p>
                    </div>
                </div>

                <div class="schedule-item-row">
                    <div class="date-box-mini" style="background:#f0fdf4;color:#16a34a;">
                        <span style="font-size:9px;">NOV</span>
                        <span style="font-size:16px;">02</span>
                    </div>
                    <div>
                        <h5 class="sched-title">Cardiology Follow-up</h5>
                        <p class="sched-time"><span class="material-symbols-outlined" style="font-size:14px;vertical-align:middle;margin-right:2px;">videocam</span>Virtual Call</p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size:26px;">smart_toy</span>
    </a>
</asp:Content>
