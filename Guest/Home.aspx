<%@ Page Title="Home - Intelligent Healthcare Companion" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .home-page-wrap {
            display: flex;
            flex-direction: column;
            gap: 70px;
            padding-bottom: 60px;
        }

        /* 1. Hero Header Section */
        .home-hero-wrap {
            text-align: center;
            max-width: 820px;
            margin: 36px auto 0;
            padding: 0 16px;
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
            font-size: 48px;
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
            max-width: 720px;
            margin-left: auto;
            margin-right: auto;
        }

        .hero-cta-btns {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
            margin-bottom: 36px;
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
            justify-content: center;
            align-items: center;
            gap: 24px;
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

        /* 3. Core Feature Cards (3 columns) */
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

        /* 4. Split Showcase Section */
        .home-showcase-grid {
            display: grid;
            grid-template-columns: 1.1fr 1fr;
            gap: 40px;
            align-items: center;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            padding: 40px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.02);
        }

        .showcase-visual-box {
            background: linear-gradient(135deg, #0b63e5 0%, #0047ab 100%);
            border-radius: 16px;
            padding: 32px;
            color: #ffffff;
            position: relative;
            overflow: hidden;
            box-shadow: 0 8px 24px rgba(11, 99, 229, 0.25);
        }

        .showcase-stat-pill {
            background: rgba(255, 255, 255, 0.15);
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            margin-bottom: 16px;
        }

        .showcase-med-row {
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            border-radius: 12px;
            padding: 14px;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .benefit-checklist {
            list-style: none;
            padding: 0;
            margin: 0;
            display: flex;
            flex-direction: column;
            gap: 16px;
        }

        .benefit-item {
            display: flex;
            gap: 14px;
            align-items: flex-start;
        }

        .benefit-check-icon {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: #dcfce7;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
            margin-top: 2px;
        }

        .benefit-title {
            font-size: 15px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 2px 0;
        }

        .benefit-desc {
            font-size: 13px;
            color: #64748b;
            margin: 0;
            line-height: 1.5;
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
            .home-metrics-grid {
                grid-template-columns: repeat(2, 1fr);
            }
            .feature-cards-grid {
                grid-template-columns: 1fr;
            }
            .home-showcase-grid {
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
            .home-showcase-grid {
                padding: 24px;
            }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="home-page-wrap">
        <!-- 1. Hero Header -->
        <div class="home-hero-wrap">
            <div class="home-badge-pill">
                <span class="material-symbols-outlined" style="font-size:16px;">health_and_safety</span>
                Intelligent Healthcare Companion
            </div>

            <h1 class="home-hero-title">
                Personalized Care, Powered by <span>Clinical AI.</span>
            </h1>

            <p class="home-hero-sub">
                Effortlessly digitize paper prescriptions with precision OCR, stay consistent with automated dosage schedules, and translate clinical diagnostic reports into clear, understandable health actions.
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

        <!-- 3. Core Capability Highlights -->
        <div class="home-features-section">
            <div class="section-header-center">
                <span class="section-tag">System Capabilities</span>
                <h2 class="section-title">Built for Patients & Healthcare Providers</h2>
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
                        <h3 class="feat-title">Medicine Timers & Reminders</h3>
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

        <!-- 4. Split Showcase Section -->
        <div class="home-showcase-grid">
            <!-- Left: Visual Simulation -->
            <div class="showcase-visual-box">
                <div class="showcase-stat-pill">
                    <span class="material-symbols-outlined" style="font-size:14px;">vital_signs</span>
                    <span>PATIENT HEALTHCARE COCKPIT</span>
                </div>
                <h3 style="font-size:24px;font-weight:800;margin:0 0 16px 0;line-height:1.2;">Daily Medication Schedule</h3>
                
                <div class="showcase-med-row">
                    <div>
                        <div style="font-weight:700;font-size:14px;">Amoxicillin 500mg</div>
                        <div style="font-size:12px;opacity:0.85;">After breakfast &bull; With food</div>
                    </div>
                    <span style="font-size:12px;font-weight:800;background:#dcfce7;color:#15803d;padding:4px 10px;border-radius:12px;">TAKEN</span>
                </div>

                <div class="showcase-med-row">
                    <div>
                        <div style="font-weight:700;font-size:14px;">Metformin 500mg</div>
                        <div style="font-size:12px;opacity:0.85;">01:30 PM &bull; With lunch</div>
                    </div>
                    <span style="font-size:12px;font-weight:800;background:#eff6ff;color:#0b63e5;padding:4px 10px;border-radius:12px;">UPCOMING</span>
                </div>

                <div style="margin-top:20px;border-top:1px solid rgba(255,255,255,0.2);padding-top:16px;display:flex;justify-content:space-between;align-items:center;">
                    <span style="font-size:13px;opacity:0.9;">Weekly Adherence Score:</span>
                    <span style="font-size:18px;font-weight:800;">94% on Track</span>
                </div>
            </div>

            <!-- Right: Why Choose MedAssist AI -->
            <div>
                <span class="section-tag">Why Choose Us</span>
                <h2 style="font-size:28px;font-weight:800;color:#0f172a;margin:0 0 16px 0;letter-spacing:-0.5px;">Precision Health Intelligence Made Simple</h2>
                <p style="font-size:14px;color:#64748b;line-height:1.6;margin:0 0 24px 0;">
                    Stop searching through unorganized folders of medical slips. MedAssist AI connects your health history, active prescriptions, and diagnostic labs in one secure place.
                </p>

                <ul class="benefit-checklist">
                    <li class="benefit-item">
                        <div class="benefit-check-icon">
                            <span class="material-symbols-outlined" style="font-size:16px;">check</span>
                        </div>
                        <div>
                            <h4 class="benefit-title">Local OCR Processing</h4>
                            <p class="benefit-desc">Prescription data is extracted safely with optical character recognition without sharing personal information.</p>
                        </div>
                    </li>

                    <li class="benefit-item">
                        <div class="benefit-check-icon">
                            <span class="material-symbols-outlined" style="font-size:16px;">check</span>
                        </div>
                        <div>
                            <h4 class="benefit-title">Family Member Hub</h4>
                            <p class="benefit-desc">Link dependent parents and children under a single account to easily track everyone's wellness.</p>
                        </div>
                    </li>

                    <li class="benefit-item">
                        <div class="benefit-check-icon">
                            <span class="material-symbols-outlined" style="font-size:16px;">check</span>
                        </div>
                        <div>
                            <h4 class="benefit-title">Nearby Healthcare Facilities</h4>
                            <p class="benefit-desc">Instantly locate pharmacies, clinics, and hospitals within a 50 km radius with direct contact and driving directions.</p>
                        </div>
                    </li>
                </ul>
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