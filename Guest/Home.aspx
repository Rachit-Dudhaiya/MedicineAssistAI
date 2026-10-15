<%@ Page Title="Home - MedAssist AI" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .home-page-container {
            display: flex;
            flex-direction: column;
            gap: 80px;
            padding-bottom: 80px;
            color: #0f172a;
        }

        /* 1. HERO SECTION */
        .figma-hero-grid {
            display: grid;
            grid-template-columns: 1.1fr 1fr;
            gap: 40px;
            align-items: center;
            margin-top: 40px;
        }

        .hero-left-wrap {
            display: flex;
            flex-direction: column;
            align-items: flex-start;
        }

        .hero-info-circle {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: #eff6ff;
            color: #0b63e5;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 24px;
            font-size: 16px;
        }

        .hero-title-main {
            font-size: 50px;
            font-weight: 800;
            color: #0f172a;
            line-height: 1.15;
            margin: 0 0 20px 0;
            letter-spacing: -1.2px;
        }

        .hero-title-main .text-ai-highlight {
            color: #0284c7;
        }

        .hero-subtitle-text {
            font-size: 15.5px;
            color: #64748b;
            line-height: 1.65;
            margin: 0 0 36px 0;
            max-width: 520px;
        }

        .hero-btn-row {
            display: flex;
            align-items: center;
            gap: 16px;
            flex-wrap: wrap;
        }

        .btn-figma-primary {
            background: #006970;
            color: #ffffff;
            padding: 13px 36px;
            border-radius: 25px;
            font-size: 14.5px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            box-shadow: 0 4px 14px rgba(0, 105, 112, 0.25);
            min-height: 48px;
            box-sizing: border-box;
        }

        .btn-figma-primary:hover {
            background: #005258;
            color: #ffffff;
            transform: translateY(-2px);
        }

        .btn-figma-outline {
            background: #ffffff;
            color: #0b63e5;
            border: 1.5px solid #0b63e5;
            padding: 13px 34px;
            border-radius: 25px;
            font-size: 14.5px;
            font-weight: 700;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s ease;
            min-height: 48px;
            box-sizing: border-box;
        }

        .btn-figma-outline:hover {
            background: #eff6ff;
            transform: translateY(-2px);
        }

        /* Hero Right Mac Window Preview */
        .hero-mac-preview-card {
            background: #111827;
            border-radius: 20px;
            padding: 24px;
            color: #ffffff;
            box-shadow: 0 25px 50px -12px rgba(15, 23, 42, 0.35);
            position: relative;
            border: 1px solid rgba(255, 255, 255, 0.08);
        }

        .mac-dots-header {
            display: flex;
            gap: 7px;
            margin-bottom: 22px;
        }

        .mac-dot {
            width: 10px;
            height: 10px;
            border-radius: 50%;
        }

        .mac-dot.red { background: #ef4444; }
        .mac-dot.yellow { background: #eab308; }
        .mac-dot.green { background: #22c55e; }

        .mac-card-item {
            background: #1f2937;
            border-radius: 14px;
            padding: 16px 18px;
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            border: 1px solid rgba(255, 255, 255, 0.05);
        }

        .mac-card-left {
            display: flex;
            align-items: center;
            gap: 14px;
        }

        .mac-icon-square {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: #0284c7;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

        .mac-card-title {
            font-size: 14.5px;
            font-weight: 700;
            color: #ffffff;
            margin: 0 0 3px 0;
        }

        .mac-card-sub {
            font-size: 11.5px;
            color: #9ca3af;
            margin: 0;
        }

        .tag-scheduled-pill {
            background: rgba(34, 197, 94, 0.15);
            color: #4ade80;
            border: 1px solid rgba(34, 197, 94, 0.3);
            font-size: 11px;
            font-weight: 700;
            padding: 4px 12px;
            border-radius: 20px;
            letter-spacing: 0.5px;
        }

        .check-circle-green {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: rgba(34, 197, 94, 0.2);
            color: #4ade80;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
        }

        .mac-wave-box {
            margin-top: 18px;
            padding-top: 14px;
            border-top: 1px solid rgba(255, 255, 255, 0.08);
        }

        .mac-wave-label {
            font-size: 10px;
            font-weight: 800;
            color: #6b7280;
            letter-spacing: 0.8px;
            text-transform: uppercase;
            margin-bottom: 10px;
        }

        /* Floating AI Accuracy Pill Badge */
        .floating-accuracy-pill {
            position: absolute;
            bottom: -16px;
            left: 24px;
            background: #ffffff;
            border-radius: 30px;
            padding: 8px 18px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.12);
            display: inline-flex;
            align-items: center;
            gap: 10px;
            border: 1px solid #e2e8f0;
        }

        .accuracy-icon-wrap {
            width: 24px;
            height: 24px;
            border-radius: 50%;
            background: #dcfce7;
            color: #16a34a;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 14px;
        }

        /* 2. STATS BAR */
        .figma-stats-strip {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            background: #f8fafc;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px 30px;
            text-align: center;
            margin-top: 20px;
        }

        .stat-item-col {
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
        }

        .stat-big-num {
            font-size: 26px;
            font-weight: 800;
            color: #0b63e5;
            margin-bottom: 2px;
            line-height: 1;
        }

        .stat-label-text {
            font-size: 12px;
            color: #64748b;
            font-weight: 600;
        }

        /* 3. SECTION HEADINGS */
        .section-center-heading {
            text-align: center;
            max-width: 680px;
            margin: 0 auto;
        }

        .sec-title-h2 {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 12px 0;
            letter-spacing: -0.5px;
        }

        .sec-subtitle-p {
            font-size: 14.5px;
            color: #64748b;
            line-height: 1.6;
            margin: 0;
        }

        /* 4. WHY MEDASSIST 4 CARDS */
        .why-cards-4-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-top: 36px;
        }

        .why-card-item {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 28px 22px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.02);
            transition: all 0.2s ease;
        }

        .why-card-item:hover {
            transform: translateY(-4px);
            border-color: #0b63e5;
            box-shadow: 0 10px 20px rgba(11, 99, 229, 0.08);
        }

        .why-icon-box {
            width: 44px;
            height: 44px;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 18px;
            font-size: 22px;
        }

        .why-card-title {
            font-size: 17px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 8px 0;
        }

        .why-card-desc {
            font-size: 13px;
            color: #64748b;
            line-height: 1.55;
            margin: 0;
        }

        /* 5. COMPREHENSIVE FEATURES (4x3 Grid) */
        .comp-features-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
            margin-top: 40px;
        }

        .comp-feat-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 14px;
            padding: 22px 20px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.02);
            transition: all 0.2s ease;
        }

        .comp-feat-card:hover {
            transform: translateY(-3px);
            border-color: #0b63e5;
        }

        .comp-card-icon {
            font-size: 22px;
            margin-bottom: 12px;
            display: block;
        }

        .comp-card-title {
            font-size: 15px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 6px 0;
        }

        .comp-card-desc {
            font-size: 12.5px;
            color: #64748b;
            line-height: 1.5;
            margin: 0;
        }

        .card-more-coming {
            background: #f0f7ff;
            border: 1px dashed #bfdbfe;
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            text-align: center;
        }

        /* 6. HOW IT WORKS (Alternating Vertical Timeline) */
        .timeline-section-wrap {
            max-width: 780px;
            margin: 40px auto 0;
            position: relative;
        }

        .timeline-center-line {
            position: absolute;
            left: 50%;
            top: 20px;
            bottom: 20px;
            width: 2px;
            background: #e2e8f0;
            transform: translateX(-50%);
        }

        .timeline-step-row {
            display: grid;
            grid-template-columns: 1fr 60px 1fr;
            align-items: center;
            margin-bottom: 40px;
        }

        .timeline-step-row:last-child {
            margin-bottom: 0;
        }

        .timeline-node-circle {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            color: #ffffff;
            font-size: 14px;
            font-weight: 800;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto;
            position: relative;
            z-index: 2;
            box-shadow: 0 0 0 4px #ffffff;
        }

        .timeline-content-box {
            padding: 8px 16px;
        }

        .timeline-content-box.align-right {
            text-align: right;
        }

        .timeline-step-title {
            font-size: 16px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 4px 0;
        }

        .timeline-step-desc {
            font-size: 13px;
            color: #64748b;
            line-height: 1.5;
            margin: 0;
        }

        /* 7. FREQUENTLY ASKED QUESTIONS */
        .faq-accordion-wrap {
            max-width: 820px;
            margin: 36px auto 0;
            display: flex;
            flex-direction: column;
            gap: 14px;
        }

        .faq-accordion-item {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 12px;
            overflow: hidden;
            transition: all 0.2s ease;
        }

        .faq-accordion-item:hover {
            border-color: #cbd5e1;
        }

        .faq-question-btn {
            width: 100%;
            padding: 18px 24px;
            background: none;
            border: none;
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 15px;
            font-weight: 700;
            color: #0f172a;
            cursor: pointer;
            text-align: left;
            font-family: inherit;
        }

        .faq-answer-content {
            padding: 0 24px 18px 24px;
            font-size: 13.5px;
            color: #64748b;
            line-height: 1.6;
            display: none;
        }

        .faq-accordion-item.active .faq-answer-content {
            display: block;
        }

        .faq-accordion-item.active .faq-chevron-icon {
            transform: rotate(180deg);
        }

        .faq-chevron-icon {
            transition: transform 0.2s ease;
            font-size: 20px;
            color: #64748b;
        }

        /* Responsive */
        @media (max-width: 992px) {
            .figma-hero-grid { grid-template-columns: 1fr; }
            .why-cards-4-grid { grid-template-columns: repeat(2, 1fr); }
            .comp-features-grid { grid-template-columns: repeat(2, 1fr); }
            .figma-stats-strip { grid-template-columns: repeat(2, 1fr); gap: 16px; }
        }

        @media (max-width: 768px) {
            .hero-title-main { font-size: 36px; }
            .home-page-container { gap: 50px; }
            .timeline-center-line { left: 20px; transform: none; }
            .timeline-step-row { grid-template-columns: 40px 1fr !important; gap: 16px; }
            .timeline-step-row > div:nth-child(1) { order: 2; text-align: left !important; }
            .timeline-step-row > div:nth-child(2) { order: 1; margin: 0; }
            .timeline-step-row > div:nth-child(3) { order: 3; }
            .timeline-content-box.align-right { text-align: left !important; }
        }

        @media (max-width: 576px) {
            .hero-title-main { font-size: 28px; }
            .why-cards-4-grid { grid-template-columns: 1fr; }
            .comp-features-grid { grid-template-columns: 1fr; }
            .figma-stats-strip { grid-template-columns: 1fr; }
            .hero-btn-row { flex-direction: column; width: 100%; }
            .btn-figma-primary, .btn-figma-outline { width: 100%; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="home-page-container">

        <!-- 1. HERO SECTION -->
        <div class="figma-hero-grid">
            <!-- Left Info -->
            <div class="hero-left-wrap">
                <div class="hero-info-circle">
                    <span class="material-symbols-outlined" style="font-size:18px;">info</span>
                </div>

                <h1 class="hero-title-main">
                    Your Personal <span class="text-ai-highlight">AI</span><br />
                    <span class="text-ai-highlight">Healthcare</span> Assistant
                </h1>

                <p class="hero-subtitle-text">
                    Experience seamless management of your medications, clinical reports, and overall health journey. Powered by precision AI to keep you and your family safer.
                </p>

                <div class="hero-btn-row">
                    <a href="SignIn.aspx" class="btn-figma-primary">Get Started</a>
                    <a href="Features.aspx" class="btn-figma-outline">Learn More</a>
                </div>
            </div>

            <!-- Right Mac-Window Preview Card -->
            <div class="hero-mac-preview-card">
                <div class="mac-dots-header">
                    <span class="mac-dot red"></span>
                    <span class="mac-dot yellow"></span>
                    <span class="mac-dot green"></span>
                </div>

                <!-- Card Item 1: Amoxicillin -->
                <div class="mac-card-item">
                    <div class="mac-card-left">
                        <div class="mac-icon-square">
                            <span class="material-symbols-outlined" style="font-size:22px;">medication</span>
                        </div>
                        <div>
                            <div class="mac-card-title">Amoxicillin 500mg</div>
                            <div class="mac-card-sub">1 Tablet &bull; After Meal &bull; 08:00 PM</div>
                        </div>
                    </div>
                    <span class="tag-scheduled-pill">SCHEDULED</span>
                </div>

                <!-- Card Item 2: CBC & Glucose Analysis -->
                <div class="mac-card-item">
                    <div class="mac-card-left">
                        <div class="mac-icon-square" style="background:#0f766e;">
                            <span class="material-symbols-outlined" style="font-size:22px;">description</span>
                        </div>
                        <div>
                            <div class="mac-card-title">CBC &amp; Blood Glucose Analysis</div>
                            <div class="mac-card-sub" style="color:#38bdf8;">AI Note: Parameters within normal range.</div>
                            <div style="font-size:10px;color:#94a3b8;margin-top:2px;">OCR extracted on 17 Aug 2026</div>
                        </div>
                    </div>
                    <div class="check-circle-green">
                        <span class="material-symbols-outlined" style="font-size:16px;">check</span>
                    </div>
                </div>

                <!-- Bottom Wave Chart -->
                <div class="mac-wave-box">
                    <div class="mac-wave-label">HEALTH METRICS TREND (BLOOD SUGAR)</div>
                    <svg viewBox="0 0 360 60" style="width:100%;height:45px;overflow:visible;">
                        <path d="M 0 45 Q 60 10, 120 35 T 240 20 T 360 30" fill="none" stroke="#2dd4bf" stroke-width="3" stroke-linecap="round" />
                        <circle cx="120" cy="35" r="4" fill="#2dd4bf" />
                        <circle cx="240" cy="20" r="4" fill="#2dd4bf" />
                        <circle cx="340" cy="28" r="5" fill="#38bdf8" stroke="#ffffff" stroke-width="2" />
                    </svg>
                </div>

                <!-- Floating Accuracy Badge -->
                <div class="floating-accuracy-pill">
                    <div class="accuracy-icon-wrap">
                        <span class="material-symbols-outlined" style="font-size:14px;">check_circle</span>
                    </div>
                    <div style="font-size:12px;font-weight:700;color:#0f172a;">
                        AI Accuracy: <span style="color:#0284c7;font-weight:800;">99.8% Precision</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- 2. STATS STRIP -->
        <div class="figma-stats-strip">
            <div class="stat-item-col">
                <div class="stat-big-num">10+</div>
                <div class="stat-label-text">AI Features</div>
            </div>
            <div class="stat-item-col">
                <div class="stat-big-num">24/7</div>
                <div class="stat-label-text">Assistance</div>
            </div>
            <div class="stat-item-col">
                <div class="stat-big-num">100%</div>
                <div class="stat-label-text">Secure</div>
            </div>
            <div class="stat-item-col">
                <div class="stat-big-num">&infin;</div>
                <div class="stat-label-text">Unlimited Reports</div>
            </div>
        </div>

        <!-- 3. WHY MEDASSIST AI -->
        <div>
            <div class="section-center-heading">
                <h2 class="sec-title-h2">Why MedAssist AI?</h2>
                <p class="sec-subtitle-p">
                    Combining advanced machine learning with empathetic care to simplify your healthcare management.
                </p>
            </div>

            <div class="why-cards-4-grid">
                <!-- Card 1 -->
                <div class="why-card-item">
                    <div class="why-icon-box" style="background:#eff6ff;color:#0b63e5;">
                        <span class="material-symbols-outlined">auto_awesome</span>
                    </div>
                    <h3 class="why-card-title">AI Powered</h3>
                    <p class="why-card-desc">
                        Intelligent algorithms that learn your health patterns to provide personalized insights.
                    </p>
                </div>

                <!-- Card 2 -->
                <div class="why-card-item">
                    <div class="why-icon-box" style="background:#f0fdfa;color:#0f766e;">
                        <span class="material-symbols-outlined">qr_code_scanner</span>
                    </div>
                    <h3 class="why-card-title">OCR Enabled</h3>
                    <p class="why-card-desc">
                        Easily digitize handwritten prescriptions and printed lab reports with high accuracy.
                    </p>
                </div>

                <!-- Card 3 -->
                <div class="why-card-item">
                    <div class="why-icon-box" style="background:#f0fdf4;color:#16a34a;">
                        <span class="material-symbols-outlined">lock</span>
                    </div>
                    <h3 class="why-card-title">Secure Storage</h3>
                    <p class="why-card-desc">
                        HIPAA-compliant cloud storage ensuring your medical data is always encrypted and private.
                    </p>
                </div>

                <!-- Card 4 -->
                <div class="why-card-item">
                    <div class="why-icon-box" style="background:#f8fafc;color:#0284c7;border:1px solid #e2e8f0;">
                        <span class="material-symbols-outlined">alarm</span>
                    </div>
                    <h3 class="why-card-title">Smart Mgmt</h3>
                    <p class="why-card-desc">
                        Never miss a dose with our adaptive medication reminder and management system.
                    </p>
                </div>
            </div>
        </div>

        <!-- 4. COMPREHENSIVE FEATURES (4x3 Grid) -->
        <div>
            <div class="section-center-heading">
                <h2 class="sec-title-h2">Comprehensive Features</h2>
                <p class="sec-subtitle-p">
                    Everything you need for full health autonomy in one intuitive platform.
                </p>
            </div>

            <div class="comp-features-grid">
                <!-- 1 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0b63e5;">medication</span>
                    <h4 class="comp-card-title">Smart Medicine Manager</h4>
                    <p class="comp-card-desc">Catalog all medications with dosages.</p>
                </div>

                <!-- 2 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0f766e;">schedule</span>
                    <h4 class="comp-card-title">Medication Reminders</h4>
                    <p class="comp-card-desc">Custom alerts and notifications.</p>
                </div>

                <!-- 3 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#16a34a;">photo_camera</span>
                    <h4 class="comp-card-title">Medicine Scanner</h4>
                    <p class="comp-card-desc">Scan packaging to identify drugs.</p>
                </div>

                <!-- 4 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0284c7;">document_scanner</span>
                    <h4 class="comp-card-title">Report Scanner</h4>
                    <p class="comp-card-desc">Instantly digitize lab results.</p>
                </div>

                <!-- 5 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#059669;">analytics</span>
                    <h4 class="comp-card-title">AI Report Analysis</h4>
                    <p class="comp-card-desc">Understand your metrics in plain English.</p>
                </div>

                <!-- 6 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0d9488;">folder_shared</span>
                    <h4 class="comp-card-title">Digital Health Records</h4>
                    <p class="comp-card-desc">Centralized portal for all records.</p>
                </div>

                <!-- 7 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#2563eb;">trending_up</span>
                    <h4 class="comp-card-title">Health Timeline</h4>
                    <p class="comp-card-desc">Visual history of your health journey.</p>
                </div>

                <!-- 8 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0f766e;">smart_toy</span>
                    <h4 class="comp-card-title">AI Health Assistant</h4>
                    <p class="comp-card-desc">24/7 chat for non-emergency queries.</p>
                </div>

                <!-- 9 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#16a34a;">warning</span>
                    <h4 class="comp-card-title">Drug Interaction Checker</h4>
                    <p class="comp-card-desc">Safety checks between your meds.</p>
                </div>

                <!-- 10 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0b63e5;">group</span>
                    <h4 class="comp-card-title">Family Health Profiles</h4>
                    <p class="comp-card-desc">Manage care for your loved ones.</p>
                </div>

                <!-- 11 -->
                <div class="comp-feat-card">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0f766e;">badge</span>
                    <h4 class="comp-card-title">Health Passport</h4>
                    <p class="comp-card-desc">Emergency info accessible instantly.</p>
                </div>

                <!-- 12 Coming Soon -->
                <div class="comp-feat-card card-more-coming">
                    <span class="material-symbols-outlined comp-card-icon" style="color:#0b63e5;">support_agent</span>
                    <h4 class="comp-card-title">More Coming Soon</h4>
                    <p class="comp-card-desc" style="color:#0284c7;font-weight:600;">Always evolving for you.</p>
                </div>
            </div>
        </div>

        <!-- 5. HOW IT WORKS (Alternating Vertical Timeline) -->
        <div>
            <div class="section-center-heading">
                <h2 class="sec-title-h2">How It Works</h2>
                <p class="sec-subtitle-p">
                    Seamlessly transition to a tech-enabled health lifestyle in four simple steps.
                </p>
            </div>

            <div class="timeline-section-wrap">
                <div class="timeline-center-line"></div>

                <!-- Step 1: Left Content, Right Empty -->
                <div class="timeline-step-row">
                    <div class="timeline-content-box align-right">
                        <h4 class="timeline-step-title">Create Account</h4>
                        <p class="timeline-step-desc">Securely register with your email and set up your private health profile.</p>
                    </div>
                    <div>
                        <div class="timeline-node-circle" style="background:#0b63e5;">1</div>
                    </div>
                    <div></div>
                </div>

                <!-- Step 2: Left Empty, Right Content -->
                <div class="timeline-step-row">
                    <div></div>
                    <div>
                        <div class="timeline-node-circle" style="background:#0f766e;">2</div>
                    </div>
                    <div class="timeline-content-box">
                        <h4 class="timeline-step-title">Add Medicines</h4>
                        <p class="timeline-step-desc">Input current prescriptions manually or scan the packaging with your camera.</p>
                    </div>
                </div>

                <!-- Step 3: Left Content, Right Empty -->
                <div class="timeline-step-row">
                    <div class="timeline-content-box align-right">
                        <h4 class="timeline-step-title">Upload Reports</h4>
                        <p class="timeline-step-desc">Digitize medical records, lab reports, and doctor's notes for AI analysis.</p>
                    </div>
                    <div>
                        <div class="timeline-node-circle" style="background:#16a34a;">3</div>
                    </div>
                    <div></div>
                </div>

                <!-- Step 4: Left Empty, Right Content -->
                <div class="timeline-step-row">
                    <div></div>
                    <div>
                        <div class="timeline-node-circle" style="background:#0284c7;">4</div>
                    </div>
                    <div class="timeline-content-box">
                        <h4 class="timeline-step-title">Receive Insights</h4>
                        <p class="timeline-step-desc">Get a clear understanding of your health data with actionable AI-driven summaries.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- 6. FREQUENTLY ASKED QUESTIONS -->
        <div>
            <div class="section-center-heading">
                <h2 class="sec-title-h2">Frequently Asked Questions</h2>
            </div>

            <div class="faq-accordion-wrap">
                <!-- Item 1 -->
                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>Is my medical data safe?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        Yes, MedAssist AI complies with stringent HIPAA and GDPR standards. All your medical prescriptions, lab reports, and personal metrics are encrypted both at rest and in transit.
                    </div>
                </div>

                <!-- Item 2 -->
                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>Can I share my reports with my doctor?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        Absolutely. You can generate and export comprehensive clinical PDF summaries with one click to share directly with your healthcare providers during appointments.
                    </div>
                </div>

                <!-- Item 3 -->
                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>Does this AI give medical advice?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        MedAssist AI provides informational analysis, reminders, and educational synthesis based on verified clinical guidelines. It is designed to assist you and your doctor, not replace professional medical judgment.
                    </div>
                </div>
            </div>
        </div>

    </div>

    <!-- Vanilla JS for Accordion -->
    <script type="text/javascript">
        function toggleFaq(btn) {
            var item = btn.parentElement;
            var wasActive = item.classList.contains('active');
            
            // Close all items
            var allItems = document.querySelectorAll('.faq-accordion-item');
            allItems.forEach(function (el) {
                el.classList.remove('active');
            });

            // Toggle clicked item
            if (!wasActive) {
                item.classList.add('active');
            }
        }
    </script>
</asp:Content>