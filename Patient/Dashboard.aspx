<%@ Page Title="Patient Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="MedicineAssistAI.Patient.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .dash-top-grid {
            display: grid;
            grid-template-columns: 1fr 300px;
            gap: 24px;
            margin-bottom: 28px;
        }

        /* Blue Hero Banner */
        .dash-hero-card {
            background: linear-gradient(135deg, #0b63e5 0%, #0047ab 100%);
            border-radius: 20px;
            padding: 32px 36px;
            color: #ffffff;
            position: relative;
            box-shadow: 0 10px 25px rgba(11, 99, 229, 0.25);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .dash-hero-title {
            font-size: 32px;
            font-weight: 800;
            margin: 0 0 12px 0;
            line-height: 1.2;
            letter-spacing: -0.5px;
        }

        .dash-hero-sub {
            font-size: 15px;
            color: rgba(255, 255, 255, 0.9);
            margin: 0 0 28px 0;
            max-width: 500px;
            line-height: 1.5;
        }

        .dash-hero-stats {
            display: flex;
            gap: 40px;
            border-top: 1px solid rgba(255, 255, 255, 0.2);
            padding-top: 20px;
        }

        .hero-stat-label {
            font-size: 12px;
            color: rgba(255, 255, 255, 0.8);
            margin-bottom: 4px;
        }

        .hero-stat-val {
            font-size: 18px;
            font-weight: 800;
        }

        /* Health Score Donut Card */
        .health-score-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.02);
        }

        .score-circle-wrap {
            position: relative;
            width: 120px;
            height: 120px;
            margin-bottom: 16px;
        }

        .score-circle-svg {
            transform: rotate(-90deg);
            width: 100%;
            height: 100%;
        }

        .score-circle-bg {
            fill: none;
            stroke: #f1f5f9;
            stroke-width: 10;
        }

        .score-circle-bar {
            fill: none;
            stroke: #006970;
            stroke-width: 10;
            stroke-linecap: round;
            stroke-dasharray: 314;
            stroke-dashoffset: 44; /* 86% of 314 */
        }

        .score-text-inner {
            position: absolute;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            text-align: center;
        }

        .score-num {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1;
        }

        .score-lbl {
            font-size: 9px;
            font-weight: 800;
            color: #64748b;
            letter-spacing: 0.5px;
            margin-top: 2px;
        }

        .score-subtext {
            font-size: 12px;
            color: #64748b;
            line-height: 1.4;
            max-width: 220px;
            margin: 0;
        }

        /* Quick Action Bar */
        .quick-actions-bar {
            display: flex;
            gap: 16px;
            margin-bottom: 32px;
            flex-wrap: wrap;
        }

        .quick-action-pill {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            padding: 14px 20px;
            display: flex;
            align-items: center;
            gap: 12px;
            text-decoration: none;
            color: #1e293b;
            font-weight: 700;
            font-size: 14px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            transition: all 0.2s ease;
            flex: 1;
            min-width: 180px;
        }

        .quick-action-pill:hover {
            border-color: #0b63e5;
            transform: translateY(-2px);
            box-shadow: 0 4px 14px rgba(11, 99, 229, 0.1);
        }

        .action-icon-box {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: #eff6ff;
            color: #0b63e5;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* Main 2-Column Section */
        .dash-main-grid {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 28px;
            align-items: start;
        }

        .dash-section-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 16px;
        }

        .dash-section-title {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .dash-view-all {
            font-size: 13px;
            font-weight: 700;
            color: #0b63e5;
            text-decoration: none;
        }
        .dash-view-all:hover { text-decoration: underline; }

        /* Upcoming Medicines Cards */
        .med-card-row {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 18px 20px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .med-card-left {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .med-avatar {
            width: 44px;
            height: 44px;
            border-radius: 50%;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            color: #0b63e5;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .med-title {
            font-size: 15px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 2px 0;
        }

        .med-desc {
            font-size: 12px;
            color: #64748b;
            margin: 0;
        }

        .btn-take-now {
            background: #006970;
            color: #ffffff;
            border: none;
            padding: 9px 18px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-take-now:hover { background: #005258; }

        .btn-skip {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            color: #64748b;
            padding: 9px 16px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            margin-left: 8px;
        }

        /* AI Insights Cards */
        .insights-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 32px;
        }

        .insight-card {
            background: #f0f7ff;
            border: 1px solid #dbeafe;
            border-radius: 16px;
            padding: 20px;
        }

        .insight-title {
            font-size: 14px;
            font-weight: 700;
            color: #1d4ed8;
            margin: 0 0 8px 0;
        }

        .insight-body {
            font-size: 12px;
            color: #334155;
            line-height: 1.5;
            margin: 0;
        }

        /* Pending Reports */
        .reports-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            margin-bottom: 24px;
        }

        .report-card {
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px;
        }

        .report-badge {
            font-size: 10px;
            font-weight: 800;
            padding: 3px 8px;
            border-radius: 4px;
            letter-spacing: 0.5px;
        }

        .badge-proc { background: #ccfbf1; color: #0f766e; }
        .badge-await { background: #f3e8ff; color: #6b21a8; }

        /* Timeline (Right Column) */
        .timeline-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 24px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.02);
        }

        .timeline-item {
            position: relative;
            padding-left: 28px;
            padding-bottom: 24px;
        }

        .timeline-item:last-child { padding-bottom: 0; }

        .timeline-item::before {
            content: '';
            position: absolute;
            left: 7px;
            top: 10px;
            bottom: 0;
            width: 2px;
            background: #e2e8f0;
        }

        .timeline-item:last-child::before { display: none; }

        .timeline-dot {
            position: absolute;
            left: 0;
            top: 4px;
            width: 16px;
            height: 16px;
            border-radius: 50%;
            background: #cbd5e1;
        }

        .timeline-dot.checked {
            background: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #ffffff;
            font-size: 10px;
        }

        .timeline-dot.active {
            background: #0b63e5;
            box-shadow: 0 0 0 4px rgba(11, 99, 229, 0.2);
        }

        .timeline-time {
            font-size: 12px;
            font-weight: 800;
            color: #64748b;
            margin-bottom: 6px;
        }

        .timeline-box-active {
            background: #0b63e5;
            color: #ffffff;
            border-radius: 14px;
            padding: 16px;
            margin-top: 6px;
        }

        .timeline-box-passive {
            background: #f8fafc;
            border: 1px solid #f1f5f9;
            border-radius: 12px;
            padding: 14px;
            margin-top: 6px;
        }

        .btn-confirm-intake {
            background: #ffffff;
            color: #0b63e5;
            border: none;
            width: 100%;
            padding: 10px;
            border-radius: 8px;
            font-weight: 700;
            font-size: 13px;
            margin-top: 12px;
            cursor: pointer;
        }

        /* Floating Chat Bot FAB */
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

        @media (max-width: 992px) {
            .dash-top-grid { grid-template-columns: 1fr; }
            .dash-main-grid { grid-template-columns: 1fr; }
        }

        @media (max-width: 768px) {
            .insights-grid { grid-template-columns: 1fr; }
            .reports-grid { grid-template-columns: 1fr; }
            .dash-hero-stats { flex-wrap: wrap; gap: 20px; }
        }

        @media (max-width: 576px) {
            .dash-hero-card { padding: 24px 20px; }
            .dash-hero-title { font-size: 24px; }
            .med-card-row { flex-direction: column; align-items: flex-start; gap: 14px; }
            .med-card-row > div:last-child { width: 100%; display: flex; gap: 8px; }
            .btn-take-now, .btn-skip { flex: 1; text-align: center; margin: 0; min-height: 44px; display: inline-flex; align-items: center; justify-content: center; }
            .quick-action-pill { min-width: 100%; min-height: 44px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Top Hero + Score Banner Grid -->
    <div class="dash-top-grid">
        <!-- Blue Hero Card -->
        <div class="dash-hero-card">
            <div>
                <h1 class="dash-hero-title">Good Morning, <asp:Label ID="lblUserName" runat="server" Text="Rachit"></asp:Label></h1>
                <p class="dash-hero-sub">You have 3 medications scheduled for today. Your recovery progress is looking strong at 85%.</p>
            </div>

            <div class="dash-hero-stats">
                <div>
                    <div class="hero-stat-label">Steps Today</div>
                    <div class="hero-stat-val">6,432</div>
                </div>
                <div>
                    <div class="hero-stat-label">Water Intake</div>
                    <div class="hero-stat-val">1.8 L</div>
                </div>
                <div>
                    <div class="hero-stat-label">Sleep Quality</div>
                    <div class="hero-stat-val">Good</div>
                </div>
            </div>
        </div>

        <!-- Health Score Ring Card -->
        <div class="health-score-card">
            <div class="score-circle-wrap">
                <svg class="score-circle-svg" viewBox="0 0 120 120">
                    <circle class="score-circle-bg" cx="60" cy="60" r="50"></circle>
                    <circle class="score-circle-bar" cx="60" cy="60" r="50"></circle>
                </svg>
                <div class="score-text-inner">
                    <div class="score-num">86</div>
                    <div class="score-lbl">HEALTH SCORE</div>
                </div>
            </div>
            <p class="score-subtext">Excellent! You're in the top 10% of health maintainers this week.</p>
        </div>
    </div>

    <!-- Quick Action Pills Bar -->
    <div class="quick-actions-bar">
        <a href="MedicineScan.aspx" class="quick-action-pill">
            <div class="action-icon-box">
                <span class="material-symbols-outlined">upload_file</span>
            </div>
            <span>Upload Prescription</span>
        </a>

        <a href="MedicineScan.aspx" class="quick-action-pill">
            <div class="action-icon-box" style="background:#f0fdf4;color:#16a34a;">
                <span class="material-symbols-outlined">qr_code_scanner</span>
            </div>
            <span>Scan Medicine</span>
        </a>

        <a href="ChatBot.aspx" class="quick-action-pill">
            <div class="action-icon-box" style="background:#fdf4ff;color:#c084fc;">
                <span class="material-symbols-outlined">auto_awesome</span>
            </div>
            <span>Ask MedAssist AI</span>
        </a>

        <a href="MedicineReminder.aspx" class="quick-action-pill">
            <div class="action-icon-box" style="background:#fef2f2;color:#ef4444;">
                <span class="material-symbols-outlined">add_circle</span>
            </div>
            <span>Add Medicine</span>
        </a>
    </div>

    <!-- Main Content 2 Columns -->
    <div class="dash-main-grid">
        <!-- Left Column -->
        <div>
            <!-- Upcoming Medicines -->
            <div style="margin-bottom: 28px;">
                <div class="dash-section-header">
                    <h2 class="dash-section-title">Upcoming Medicines</h2>
                    <a href="MedicineReminder.aspx" class="dash-view-all">View All</a>
                </div>

                <div class="med-card-row">
                    <div class="med-card-left">
                        <div class="med-avatar">
                            <span class="material-symbols-outlined">pill</span>
                        </div>
                        <div>
                            <h4 class="med-title">Metformin 500mg</h4>
                            <p class="med-desc">1 Tablet &bull; After Dinner</p>
                        </div>
                    </div>
                    <div style="display:flex;align-items:center;gap:12px;">
                        <span style="font-size:11px;font-weight:700;color:#dc2626;background:#fef2f2;padding:4px 8px;border-radius:4px;">In 45 Minutes</span>
                        <button type="button" class="btn-take-now" onclick="alert('Metformin dose logged!');">Take Now</button>
                        <button type="button" class="btn-skip" onclick="alert('Dose skipped.');">Skip</button>
                    </div>
                </div>

                <div class="med-card-row">
                    <div class="med-card-left">
                        <div class="med-avatar" style="color:#16a34a;">
                            <span class="material-symbols-outlined">medication</span>
                        </div>
                        <div>
                            <h4 class="med-title">Vitamin D3 Capsule</h4>
                            <p class="med-desc">1 Capsule &bull; Weekly Booster</p>
                        </div>
                    </div>
                    <div style="display:flex;align-items:center;gap:16px;">
                        <span style="font-size:12px;color:#64748b;">Scheduled for Tomorrow</span>
                        <a href="MedicineReminder.aspx" style="font-size:13px;font-weight:700;color:#0b63e5;text-decoration:none;">Details</a>
                    </div>
                </div>
            </div>

            <!-- Recent AI Insights -->
            <div style="margin-bottom: 28px;">
                <div class="dash-section-header">
                    <h2 class="dash-section-title">
                        <span class="material-symbols-outlined" style="color:#0b63e5;">auto_awesome</span>
                        Recent AI Insights
                    </h2>
                </div>

                <div class="insights-grid">
                    <div class="insight-card">
                        <h4 class="insight-title">Blood Sugar Trend</h4>
                        <p class="insight-body">Your average morning glucose levels have stabilized by 12% over the last 14 days. Continue your current diet.</p>
                    </div>

                    <div class="insight-card" style="background:#f0fdf4;border-color:#bbf7d0;">
                        <h4 class="insight-title" style="color:#15803d;">Medication Synergy</h4>
                        <p class="insight-body">No adverse interactions detected between Metformin and your new supplements. System clear.</p>
                    </div>
                </div>
            </div>

            <!-- Pending Reports -->
            <div>
                <div class="dash-section-header">
                    <h2 class="dash-section-title">Pending Reports</h2>
                </div>

                <div class="reports-grid">
                    <div class="report-card">
                        <div style="display:flex;justify-content:space-between;margin-bottom:8px;">
                            <span class="material-symbols-outlined" style="color:#0b63e5;">description</span>
                            <span class="report-badge badge-proc">PROCESSING</span>
                        </div>
                        <h4 style="font-size:14px;font-weight:800;color:#0f172a;margin:0 0 2px 0;">HbA1c Blood Test</h4>
                        <p style="font-size:12px;color:#64748b;margin:0 0 10px 0;">Dr. Lal PathLabs</p>
                        <p style="font-size:11px;color:#94a3b8;margin:0;">Expected by 6:00 PM today</p>
                    </div>

                    <div class="report-card">
                        <div style="display:flex;justify-content:space-between;margin-bottom:8px;">
                            <span class="material-symbols-outlined" style="color:#9333ea;">health_metrics</span>
                            <span class="report-badge badge-await">AWAITING SCAN</span>
                        </div>
                        <h4 style="font-size:14px;font-weight:800;color:#0f172a;margin:0 0 2px 0;">Chest X-Ray Digital</h4>
                        <p style="font-size:12px;color:#64748b;margin:0 0 10px 0;">St. Mary's Diagnostic</p>
                        <p style="font-size:11px;color:#94a3b8;margin:0;">Visit scheduled at 10:00 AM</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Column: Today's Timeline -->
        <div class="timeline-card">
            <h2 class="dash-section-title" style="margin-bottom:20px;">Today's Timeline</h2>

            <div class="timeline-item">
                <div class="timeline-dot checked"><span class="material-symbols-outlined" style="font-size:12px;">check</span></div>
                <div class="timeline-time">08:00 AM</div>
                <div class="timeline-box-passive">
                    <div style="font-size:13px;font-weight:700;color:#1e293b;">Paracetamol 650mg</div>
                    <div style="font-size:11px;color:#16a34a;margin-top:2px;">Taken at 08:05 AM</div>
                </div>
            </div>

            <div class="timeline-item">
                <div class="timeline-dot active"></div>
                <div class="timeline-time" style="color:#0b63e5;">01:00 PM (NOW)</div>
                <div class="timeline-box-active">
                    <div style="font-size:14px;font-weight:800;">Vitamin D3</div>
                    <p style="font-size:11px;opacity:0.9;margin:4px 0 0 0;">Post-lunch capsule for bone health.</p>
                    <button type="button" class="btn-confirm-intake" onclick="alert('Dose intake confirmed!');">Confirm Intake</button>
                </div>
            </div>

            <div class="timeline-item">
                <div class="timeline-dot"></div>
                <div class="timeline-time">09:00 PM</div>
                <div class="timeline-box-passive">
                    <div style="font-size:13px;font-weight:700;color:#1e293b;">Metformin 500mg</div>
                    <div style="font-size:11px;color:#64748b;margin-top:2px;">Prepare for bedtime dose.</div>
                </div>
            </div>

            <div class="timeline-item">
                <div class="timeline-dot"></div>
                <div class="timeline-time">10:30 PM</div>
                <div class="timeline-box-passive">
                    <div style="font-size:13px;font-weight:700;color:#1e293b;">Sleep Tracker Auto-sync</div>
                    <div style="font-size:11px;color:#64748b;margin-top:2px;">Wear your device for sleep analysis.</div>
                </div>
            </div>
        </div>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size:26px;">smart_toy</span>
    </a>
</asp:Content>
