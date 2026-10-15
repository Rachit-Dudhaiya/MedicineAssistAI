<%@ Page Title="Home - Intelligent Healthcare Companion" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .home-page-wrap {
            display: flex;
            flex-direction: column;
            gap: 75px;
            padding-bottom: 60px;
        }

        /* 1. Hero 2-Column Split Section (Figma Exact) */
        .home-hero-split-grid {
            display: grid;
            grid-template-columns: 1.15fr 0.95fr;
            gap: 48px;
            align-items: center;
            margin-top: 24px;
        }

        .hero-left-content {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
        }

        .home-badge-pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: #eff6ff;
            color: #0b63e5;
            font-size: 12px;
            font-weight: 800;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            padding: 7px 18px;
            border-radius: 20px;
            margin-bottom: 20px;
            border: 1px solid #bfdbfe;
        }

        .home-hero-title {
            font-size: 46px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1.18;
            margin: 0 0 18px 0;
            letter-spacing: -1.2px;
        }

        .home-hero-title span {
            color: #006970;
        }

        .home-hero-sub {
            font-size: 16px;
            color: #475569;
            line-height: 1.65;
            margin: 0 0 32px 0;
            max-width: 580px;
        }

        .hero-cta-btns {
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
            margin-bottom: 32px;
        }

        .btn-home-primary {
            background: #006970;
            color: #ffffff;
            padding: 14px 32px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
            box-shadow: 0 4px 14px rgba(0, 105, 112, 0.25);
            min-height: 48px;
            box-sizing: border-box;
        }

        .btn-home-primary:hover {
            background: #00545a;
            color: #ffffff;
            transform: translateY(-2px);
        }

        .btn-home-outline {
            background: #ffffff;
            color: #0f172a;
            border: 1px solid #cbd5e1;
            padding: 14px 28px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
            min-height: 48px;
            box-sizing: border-box;
        }

        .btn-home-outline:hover {
            border-color: #0b63e5;
            color: #0b63e5;
            background: #f8fafc;
        }

        .home-trust-badges {
            display: flex;
            align-items: center;
            gap: 20px;
            flex-wrap: wrap;
            font-size: 12px;
            color: #64748b;
            font-weight: 600;
        }

        .home-trust-item {
            display: inline-flex;
            align-items: center;
            gap: 6px;
        }

        /* Hero Right Dark Interactive Card (Figma Style) */
        .hero-dark-card {
            background: #0b192c;
            border-radius: 24px;
            padding: 32px;
            color: #ffffff;
            box-shadow: 0 20px 40px rgba(11, 25, 44, 0.35);
            border: 1px solid rgba(255, 255, 255, 0.1);
            position: relative;
            overflow: hidden;
        }

        .dark-card-topbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 24px;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            padding-bottom: 16px;
        }

        .dark-card-brand {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            font-weight: 700;
            color: #93c5fd;
        }

        .live-pulse-dot {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            background: #22c55e;
            box-shadow: 0 0 10px #22c55e;
        }

        .dark-card-title {
            font-size: 22px;
            font-weight: 800;
            margin: 0 0 6px 0;
        }

        .dark-card-sub {
            font-size: 12px;
            color: #94a3b8;
            margin: 0 0 20px 0;
        }

        .dark-med-row {
            background: rgba(255, 255, 255, 0.05);
            border: 1px solid rgba(255, 255, 255, 0.1);
            border-radius: 14px;
            padding: 14px 16px;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .dark-med-left {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .dark-med-icon {
            width: 38px;
            height: 38px;
            border-radius: 10px;
            background: rgba(11, 99, 229, 0.25);
            color: #60a5fa;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .badge-pill-taken {
            background: rgba(34, 197, 94, 0.18);
            color: #4ade80;
            border: 1px solid rgba(34, 197, 94, 0.3);
            font-size: 11px;
            font-weight: 800;
            padding: 4px 10px;
            border-radius: 20px;
        }

        .badge-pill-upcoming {
            background: rgba(59, 130, 246, 0.18);
            color: #93c5fd;
            border: 1px solid rgba(59, 130, 246, 0.3);
            font-size: 11px;
            font-weight: 800;
            padding: 4px 10px;
            border-radius: 20px;
        }

        .dark-card-stats {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 12px;
            margin-top: 20px;
            border-top: 1px solid rgba(255, 255, 255, 0.1);
            padding-top: 18px;
        }

        .stat-sub-box {
            background: rgba(255, 255, 255, 0.04);
            border-radius: 10px;
            padding: 10px 14px;
        }

        /* 2. Key Metrics 4-Grid */
        .home-metrics-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .metric-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px;
            text-align: center;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            transition: transform 0.2s, border-color 0.2s;
        }

        .metric-card:hover {
            transform: translateY(-3px);
            border-color: #0b63e5;
        }

        .metric-val {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            margin-bottom: 4px;
            line-height: 1;
        }

        .metric-lbl {
            font-size: 12px;
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* 3. Three-Step Workflow (Figma Timeline Nodes) */
        .workflow-section {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 24px;
            padding: 44px 36px;
            box-shadow: 0 4px 14px rgba(0, 0, 0, 0.02);
        }

        .workflow-steps-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
            margin-top: 36px;
            position: relative;
        }

        .workflow-step-card {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
            position: relative;
        }

        .step-num-badge {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            background: #eff6ff;
            color: #0b63e5;
            font-size: 18px;
            font-weight: 800;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 18px;
            border: 2px solid #bfdbfe;
        }

        .step-card-title {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 8px 0;
        }

        .step-card-desc {
            font-size: 13.5px;
            color: #64748b;
            line-height: 1.6;
            margin: 0;
        }

        /* 4. Core Feature Cards (3 columns) */
        .home-features-section {
            display: flex;
            flex-direction: column;
            gap: 32px;
        }

        .section-header-center {
            text-align: center;
            max-width: 650px;
            margin: 0 auto;
        }

        .section-tag {
            font-size: 12px;
            font-weight: 800;
            color: #006970;
            text-transform: uppercase;
            letter-spacing: 0.8px;
            margin-bottom: 8px;
            display: block;
        }

        .section-title {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 10px 0;
            letter-spacing: -0.5px;
        }

        .section-sub {
            font-size: 15px;
            color: #64748b;
            margin: 0;
            line-height: 1.6;
        }

        .feature-cards-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 24px;
        }

        .home-feat-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 18px;
            padding: 30px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            transition: all 0.2s;
        }

        .home-feat-card:hover {
            transform: translateY(-4px);
            border-color: #006970;
            box-shadow: 0 8px 20px rgba(0, 105, 112, 0.08);
        }

        .feat-icon-box {
            width: 48px;
            height: 48px;
            border-radius: 14px;
            background: #f0fdfa;
            color: #006970;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 20px;
        }

        .feat-title {
            font-size: 19px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 10px 0;
        }

        .feat-desc {
            font-size: 13.5px;
            color: #475569;
            line-height: 1.6;
            margin: 0 0 20px 0;
        }

        .feat-link {
            font-size: 13px;
            font-weight: 800;
            color: #006970;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }

        .feat-link:hover {
            text-decoration: underline;
        }

        /* 5. Bottom Callout Banner */
        .home-cta-banner {
            background: #0f172a;
            border-radius: 20px;
            padding: 50px 36px;
            text-align: center;
            color: #ffffff;
            box-shadow: 0 10px 25px rgba(15, 23, 42, 0.2);
        }

        .cta-banner-title {
            font-size: 34px;
            font-weight: 800;
            margin: 0 0 12px 0;
            letter-spacing: -0.5px;
        }

        .cta-banner-sub {
            font-size: 15px;
            color: #94a3b8;
            margin: 0 0 28px 0;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.6;
        }

        /* Responsive Breakpoints */
        @media (max-width: 992px) {
            .home-hero-split-grid {
                grid-template-columns: 1fr;
            }
            .home-metrics-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            .workflow-steps-grid {
                grid-template-columns: 1fr;
                gap: 24px;
            }
            .feature-cards-grid {
                grid-template-columns: 1fr;
            }
        }

        @media (max-width: 768px) {
            .home-hero-title {
                font-size: 34px;
            }
            .home-page-wrap {
                gap: 48px;
            }
            .hero-cta-btns {
                flex-direction: column;
                align-items: stretch;
            }
            .btn-home-primary, .btn-home-outline {
                width: 100%;
                justify-content: center;
            }
            .home-cta-banner {
                padding: 36px 20px;
            }
            .cta-banner-title {
                font-size: 26px;
            }
        }

        @media (max-width: 576px) {
            .home-metrics-grid {
                grid-template-columns: 1fr;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="home-page-wrap">
        <!-- 1. Hero 2-Column Split Section -->
        <div class="home-hero-split-grid">
            <!-- Left: Hero Text & Actions -->
            <div class="hero-left-content">
                <div class="home-badge-pill">
                    <span class="material-symbols-outlined" style="font-size:16px;">health_and_safety</span>
                    Clinical AI Intelligence
                </div>

                <h1 class="home-hero-title">
                    Personalized Care, Powered by <span>Clinical AI.</span>
                </h1>

                <p class="home-hero-sub">
                    Effortlessly digitize paper prescriptions with Tesseract OCR, stay consistent with automated dosage schedules, and translate clinical diagnostic reports into clear health actions.
                </p>

                <div class="hero-cta-btns">
                    <a href="SignIn.aspx" class="btn-home-primary">
                        <span>Get Started Free</span>
                        <span class="material-symbols-outlined" style="font-size:18px;">arrow_forward</span>
                    </a>
                    <a href="Features.aspx" class="btn-home-outline">
                        <span class="material-symbols-outlined" style="font-size:18px;color:#0b63e5;">explore</span>
                        <span>Explore Platform</span>
                    </a>
                </div>

                <div class="home-trust-badges">
                    <div class="home-trust-item">
                        <span class="material-symbols-outlined" style="font-size:18px;color:#16a34a;">check_circle</span>
                        <span>100% HIPAA Compliant</span>
                    </div>
                    <div class="home-trust-item">
                        <span class="material-symbols-outlined" style="font-size:18px;color:#0b63e5;">verified</span>
                        <span>99.4% OCR Precision</span>
                    </div>
                    <div class="home-trust-item">
                        <span class="material-symbols-outlined" style="font-size:18px;color:#006970;">groups</span>
                        <span>10,000+ Active Patients</span>
                    </div>
                </div>
            </div>

            <!-- Right: Interactive Live Simulation Card (Figma Exact) -->
            <div class="hero-dark-card">
                <div class="dark-card-topbar">
                    <div class="dark-card-brand">
                        <span class="live-pulse-dot"></span>
                        <span>PATIENT CLINICAL COCKPIT</span>
                    </div>
                    <span style="font-size: 11px; color: #94a3b8; font-weight: 700;">OCTOBER 2026</span>
                </div>

                <h3 class="dark-card-title">Daily Medication Schedule</h3>
                <p class="dark-card-sub">Active reminders synchronized with local device time.</p>

                <div class="dark-med-row">
                    <div class="dark-med-left">
                        <div class="dark-med-icon">
                            <span class="material-symbols-outlined" style="font-size:20px;">medication</span>
                        </div>
                        <div>
                            <div style="font-size: 14px; font-weight: 800;">Amoxicillin 500mg</div>
                            <div style="font-size: 11px; color: #94a3b8;">08:00 AM &bull; With Breakfast</div>
                        </div>
                    </div>
                    <span class="badge-pill-taken">TAKEN</span>
                </div>

                <div class="dark-med-row">
                    <div class="dark-med-left">
                        <div class="dark-med-icon" style="background: rgba(14, 165, 233, 0.25); color: #38bdf8;">
                            <span class="material-symbols-outlined" style="font-size:20px;">water_drop</span>
                        </div>
                        <div>
                            <div style="font-size: 14px; font-weight: 800;">Metformin 500mg</div>
                            <div style="font-size: 11px; color: #94a3b8;">01:30 PM &bull; After Lunch</div>
                        </div>
                    </div>
                    <span class="badge-pill-upcoming">UPCOMING</span>
                </div>

                <div class="dark-card-stats">
                    <div class="stat-sub-box">
                        <div style="font-size: 10px; color: #94a3b8; font-weight: 800;">ADHERENCE SCORE</div>
                        <div style="font-size: 18px; font-weight: 800; color: #4ade80;">94% on Track</div>
                    </div>
                    <div class="stat-sub-box">
                        <div style="font-size: 10px; color: #94a3b8; font-weight: 800;">ACTIVE STREAK</div>
                        <div style="font-size: 18px; font-weight: 800; color: #60a5fa;">14 Days Fire</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 2. Metrics Bar -->
        <div class="home-metrics-grid">
            <div class="metric-card">
                <div class="metric-val" style="color:#006970;">99.4%</div>
                <div class="metric-lbl">Extraction Accuracy</div>
            </div>
            <div class="metric-card">
                <div class="metric-val" style="color:#0b63e5;">10,000+</div>
                <div class="metric-lbl">Registered Users</div>
            </div>
            <div class="metric-card">
                <div class="metric-val" style="color:#16a34a;">24 / 7</div>
                <div class="metric-lbl">AI Health Assistant</div>
            </div>
            <div class="metric-card">
                <div class="metric-val" style="color:#d97706;">0</div>
                <div class="metric-lbl">Missed Doses with Alerts</div>
            </div>
        </div>

        <!-- 3. Workflow Section (Step Nodes from Figma) -->
        <div class="workflow-section">
            <div class="section-header-center">
                <span class="section-tag">How MedAssist AI Works</span>
                <h2 class="section-title">Three Steps to Effortless Health Tracking</h2>
                <p class="section-sub">Experience seamless digital healthcare from physical paper to live reminders.</p>
            </div>

            <div class="workflow-steps-grid">
                <div class="workflow-step-card">
                    <div class="step-num-badge">01</div>
                    <h3 class="step-card-title">Upload &amp; Scan Prescription</h3>
                    <p class="step-card-desc">Capture an image of your prescription slip or medicine strip. Tesseract OCR parses dosage and names automatically.</p>
                </div>

                <div class="workflow-step-card">
                    <div class="step-num-badge" style="background:#f0fdf4;color:#16a34a;border-color:#bbf7d0;">02</div>
                    <h3 class="step-card-title">Automate Doses &amp; Alerts</h3>
                    <p class="step-card-desc">Configure calendar durations, before/after meals instructions, and receive timely browser push notifications.</p>
                </div>

                <div class="workflow-step-card">
                    <div class="step-num-badge" style="background:#fdf4ff;color:#c084fc;border-color:#f5d0fe;">03</div>
                    <h3 class="step-card-title">Monitor &amp; Export Clinical PDF</h3>
                    <p class="step-card-desc">Track family members' adherence, find nearby clinics within 50 km, and export verified clinical reports for your physician.</p>
                </div>
            </div>
        </div>

        <!-- 4. Core Capability Highlights -->
        <div class="home-features-section">
            <div class="section-header-center">
                <span class="section-tag">System Capabilities</span>
                <h2 class="section-title">Built for Patients &amp; Healthcare Providers</h2>
                <p class="section-sub">A unified clinical portal designed to make everyday health management effortless, safe, and transparent.</p>
            </div>

            <div class="feature-cards-grid">
                <!-- Card 1 -->
                <div class="home-feat-card">
                    <div>
                        <div class="feat-icon-box">
                            <span class="material-symbols-outlined" style="font-size:26px;">document_scanner</span>
                        </div>
                        <h3 class="feat-title">Smart Prescription Scanner</h3>
                        <p class="feat-desc">
                            Scan physical paper prescriptions or medicine strips using Tesseract OCR. Automatically deciphers dosage strength, timing instructions, and medicine safety guidelines.
                        </p>
                    </div>
                    <a href="Features.aspx" class="feat-link">
                        <span>Learn about OCR Scanner</span>
                        <span class="material-symbols-outlined" style="font-size:16px;">arrow_forward</span>
                    </a>
                </div>

                <!-- Card 2 -->
                <div class="home-feat-card">
                    <div>
                        <div class="feat-icon-box" style="background:#eff6ff;color:#0b63e5;">
                            <span class="material-symbols-outlined" style="font-size:26px;">alarm_on</span>
                        </div>
                        <h3 class="feat-title">Medicine Timers &amp; Reminders</h3>
                        <p class="feat-desc">
                            Personalized dose schedules with browser notifications, refill alerts, and calendar date-pickers so you never miss a life-critical dose.
                        </p>
                    </div>
                    <a href="Features.aspx" class="feat-link" style="color:#0b63e5;">
                        <span>Explore Reminder System</span>
                        <span class="material-symbols-outlined" style="font-size:16px;">arrow_forward</span>
                    </a>
                </div>

                <!-- Card 3 -->
                <div class="home-feat-card">
                    <div>
                        <div class="feat-icon-box" style="background:#f0fdf4;color:#16a34a;">
                            <span class="material-symbols-outlined" style="font-size:26px;">analytics</span>
                        </div>
                        <h3 class="feat-title">Clinical Report Intelligence</h3>
                        <p class="feat-desc">
                            Upload blood tests, lab diagnostics, and pathology reports. The system identifies abnormal biomarkers and translates dense clinical numbers into actionable health advice.
                        </p>
                    </div>
                    <a href="Features.aspx" class="feat-link" style="color:#16a34a;">
                        <span>View Analytics Capabilities</span>
                        <span class="material-symbols-outlined" style="font-size:16px;">arrow_forward</span>
                    </a>
                </div>
            </div>
        </div>

        <!-- 5. Bottom Callout Banner -->
        <div class="home-cta-banner">
            <h2 class="cta-banner-title">Take Control of Your Health Journey Today</h2>
            <p class="cta-banner-sub">
                Join thousands of patients and caregivers who rely on MedAssist AI for daily medication safety and health insights.
            </p>
            <a href="SignIn.aspx" class="btn-home-primary" style="background:#0b63e5;margin:0 auto;">
                <span>Create Free Account</span>
                <span class="material-symbols-outlined" style="font-size:18px;">arrow_forward</span>
            </a>
        </div>
    </div>
</asp:Content>