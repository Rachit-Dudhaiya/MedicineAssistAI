<%@ Page Title="Features" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Features.aspx.cs" Inherits="MedicineAssistAI.Guest.Features" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .features-page-wrap { display: flex; flex-direction: column; gap: 80px; padding-bottom: 60px; }

        .features-hero-header { text-align: center; max-width: 750px; margin: 40px auto 0; }
        .features-badge { display: inline-flex; align-items: center; gap: 6px; background: #eff6ff; color: #0b63e5; font-size: 12px; font-weight: 800; letter-spacing: 0.8px; text-transform: uppercase; padding: 6px 16px; border-radius: 20px; margin-bottom: 16px; border: 1px solid #bfdbfe; }
        .features-hero-title { font-size: 44px; font-weight: 800; color: #0f172a; line-height: 1.2; margin: 0 0 16px 0; letter-spacing: -1px; }
        .features-hero-title span { color: #0b63e5; }
        .features-hero-sub { font-size: 16px; color: #64748b; line-height: 1.6; margin: 0 0 28px 0; }

        .hero-action-btns { display: flex; justify-content: center; gap: 14px; }

        /* Highlight Section Cards */
        .feature-hero-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 36px; box-shadow: 0 2px 10px rgba(0,0,0,0.02); display: grid; grid-template-columns: 1fr 1fr; gap: 40px; align-items: center; }
        
        .f-icon-box { width: 44px; height: 44px; border-radius: 12px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin-bottom: 20px; }
        .f-title { font-size: 24px; font-weight: 800; color: #0f172a; margin: 0 0 12px 0; }
        .f-desc { font-size: 14px; color: #64748b; line-height: 1.6; margin: 0 0 20px 0; }

        .f-bullet-list { list-style: none; padding: 0; margin: 0; display: flex; flex-direction: column; gap: 10px; }
        .f-bullet-item { display: flex; align-items: center; gap: 8px; font-size: 13px; font-weight: 700; color: #1e293b; }

        /* Mobile Mockup Card Box */
        .mobile-mockup-box { background: #f1f5f9; border-radius: 16px; padding: 24px; text-align: center; border: 1px solid #e2e8f0; }
        .app-screen-card { background: #ffffff; border-radius: 12px; padding: 16px; box-shadow: 0 4px 14px rgba(0,0,0,0.05); text-align: left; margin: 0 auto; max-width: 280px; }

        /* Split 2 Column Cards Grid */
        .split-feature-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 28px; }

        /* Core Feature Suite (3 cols) */
        .core-suite-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; }
        .suite-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 28px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); transition: transform 0.2s, border-color 0.2s; }
        .suite-card:hover { transform: translateY(-3px); border-color: #0b63e5; }
        .suite-title { font-size: 18px; font-weight: 800; color: #0f172a; margin: 0 0 8px 0; }
        .suite-desc { font-size: 13px; color: #64748b; line-height: 1.6; margin: 0 0 16px 0; }

        /* Bottom Callout */
        .bottom-callout-card { background: linear-gradient(135deg, #0b63e5 0%, #006970 100%); border-radius: 20px; padding: 48px 36px; text-align: center; color: #ffffff; box-shadow: 0 10px 25px rgba(11,99,229,0.25); }

        .btn-hero-primary, .btn-hero-outline { display: inline-flex; align-items: center; justify-content: center; min-height: 44px; }

        @media (max-width: 992px) {
            .feature-hero-card { grid-template-columns: 1fr; gap: 24px; }
            .split-feature-grid { grid-template-columns: 1fr; }
            .core-suite-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 768px) {
            .features-hero-title { font-size: 32px; }
            .features-page-wrap { gap: 48px; }
            .core-suite-grid { grid-template-columns: 1fr; }
            .hero-action-btns { flex-direction: column; align-items: stretch; }
            .bottom-callout-card { padding: 32px 20px; }
            .bottom-callout-btns { flex-direction: column; align-items: stretch; }
        }

        @media (max-width: 576px) {
            .features-hero-title { font-size: 26px; }
            .feature-hero-card { padding: 20px; }
            .suite-card { padding: 20px !important; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="features-page-wrap">
        <!-- 1. Hero Header -->
        <div class="features-hero-header">
            <div class="features-badge">PLATFORM CAPABILITIES</div>
            <h1 class="features-hero-title">
                A clinical ecosystem designed for <span>Precision Care</span>
            </h1>
            <p class="features-hero-sub">
                Discover how MedAssist AI combines high-fidelity data visualization with empathetic intelligence to transform the healthcare experience.
            </p>
            <div class="hero-action-btns">
                <a href="#core-suite" class="btn-hero-primary" style="background:#0b63e5; color:#ffffff; padding:12px 28px; border-radius:30px; font-weight:700; text-decoration:none;">Explore Features</a>
                <a href="HowItWorks.aspx" class="btn-hero-outline" style="border:1px solid #cbd5e1; color:#334155; padding:12px 28px; border-radius:30px; font-weight:700; text-decoration:none;">How It Works</a>
            </div>
        </div>

        <!-- 2. Highlight Row 1: Smart Medicine Manager (2fr) + Precision Reminders (1fr) -->
        <div style="display:grid; grid-template-columns: 1.8fr 1fr; gap:24px;">
            <div class="feature-hero-card" style="display:flex; justify-content:space-between; align-items:center; gap:32px;">
                <div style="flex:1;">
                    <div class="f-icon-box"><span class="material-symbols-outlined">medical_services</span></div>
                    <h2 class="f-title">Smart Medicine Manager</h2>
                    <p class="f-desc">
                        Our intelligent inventory system tracks every pill, dosage, and refill. It learns your schedule and anticipates needs before they become urgent.
                    </p>

                    <ul class="f-bullet-list">
                        <li class="f-bullet-item">
                            <span class="material-symbols-outlined" style="color:#16a34a; font-size:18px;">check_circle</span>
                            Automatic dosage calibration
                        </li>
                        <li class="f-bullet-item">
                            <span class="material-symbols-outlined" style="color:#16a34a; font-size:18px;">check_circle</span>
                            One-tap pharmacy refills
                        </li>
                    </ul>
                </div>

                <div class="mobile-mockup-box" style="flex-shrink:0; width:220px;">
                    <div class="app-screen-card" style="max-width:100%;">
                        <div style="font-size:10px; font-weight:800; color:#64748b; margin-bottom:8px;">MY MEDICATIONS</div>
                        
                        <div style="background:#eff6ff; border-radius:8px; padding:8px; margin-bottom:6px; display:flex; justify-content:space-between; align-items:center;">
                            <div>
                                <div style="font-size:12px; font-weight:800; color:#0f172a;">Lisinopril (20mg)</div>
                                <div style="font-size:9.5px; color:#64748b;">Daily &bull; 8 AM</div>
                            </div>
                            <span style="font-size:9.5px; font-weight:800; background:#0b63e5; color:#ffffff; padding:2px 6px; border-radius:10px;">Taken</span>
                        </div>

                        <div style="background:#f8fafc; border:1px solid #e2e8f0; border-radius:8px; padding:8px; display:flex; justify-content:space-between; align-items:center;">
                            <div>
                                <div style="font-size:12px; font-weight:800; color:#0f172a;">Metformin (500mg)</div>
                                <div style="font-size:9.5px; color:#64748b;">Twice Daily &bull; 8 PM</div>
                            </div>
                            <span style="font-size:9.5px; font-weight:800; background:#f1f5f9; color:#64748b; padding:2px 6px; border-radius:10px;">Upcoming</span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Precision Reminders Card -->
            <div class="suite-card" style="padding:32px; display:flex; flex-direction:column; justify-content:space-between;">
                <div>
                    <div class="f-icon-box" style="color:#0f766e; background:#f0fdfa;"><span class="material-symbols-outlined">notifications_active</span></div>
                    <h3 class="suite-title">Precision Reminders</h3>
                    <p class="suite-desc">Context-aware notifications that respect your sleep cycles and daily routine.</p>
                </div>
                
                <div style="margin-top:20px; padding-top:16px; border-top:1px solid #f1f5f9; font-size:11px; font-weight:800; color:#94a3b8; text-transform:uppercase; letter-spacing:0.5px;">
                    BENEFIT
                    <div style="color:#0b63e5; font-size:18px; font-weight:800; text-transform:none; margin-top:2px;">99.2% Adherence Rate</div>
                </div>
            </div>
        </div>

        <!-- 3. Highlight Row 2: Advanced Scanners (1fr) + Health Timeline (1.8fr) -->
        <div style="display:grid; grid-template-columns: 1fr 1.8fr; gap:24px;">
            <div class="suite-card" style="padding:32px; display:flex; flex-direction:column; justify-content:center;">
                <div class="f-icon-box" style="color:#0f766e; background:#f0fdfa;"><span class="material-symbols-outlined">qr_code_scanner</span></div>
                <h3 class="suite-title">Advanced Scanners</h3>
                <p class="suite-desc">OCR-powered scanning for prescriptions, test results, and drug labels with instant digitization.</p>
            </div>

            <div class="feature-hero-card" style="display:flex; justify-content:space-between; align-items:center; gap:32px;">
                <div style="flex:1;">
                    <h3 class="f-title" style="font-size:22px;">Health Timeline</h3>
                    <p class="f-desc">
                        A unified, chronological view of your entire medical journey. Correlate medications with symptoms and vital trends effortlessly.
                    </p>
                    <div style="display:flex; gap:6px; margin-top:18px;">
                        <div style="width:36px; height:4px; border-radius:2px; background:#0b63e5;"></div>
                        <div style="width:36px; height:4px; border-radius:2px; background:#cbd5e1;"></div>
                        <div style="width:36px; height:4px; border-radius:2px; background:#cbd5e1;"></div>
                    </div>
                </div>

                <div style="flex:1; background:#f8fafc; border:1px solid #e2e8f0; border-radius:14px; padding:20px; display:flex; flex-direction:column; gap:12px;">
                    <div style="display:flex; align-items:center; gap:10px;">
                        <span style="width:8px; height:8px; border-radius:50%; background:#0b63e5;"></span>
                        <div style="height:8px; width:65%; background:#cbd5e1; border-radius:4px;"></div>
                    </div>
                    <div style="display:flex; align-items:center; gap:10px;">
                        <span style="width:8px; height:8px; border-radius:50%; background:#16a34a;"></span>
                        <div style="height:8px; width:85%; background:#cbd5e1; border-radius:4px;"></div>
                    </div>
                    <div style="display:flex; align-items:center; gap:10px;">
                        <span style="width:8px; height:8px; border-radius:50%; background:#0b63e5;"></span>
                        <div style="height:8px; width:50%; background:#cbd5e1; border-radius:4px;"></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 4. Interactive AI Analysis Highlight Card -->
        <div class="feature-hero-card" style="background:#f8fafc;">
            <div>
                <h2 class="f-title">Interactive AI Analysis</h2>
                <p class="f-desc">
                    Experience how MedAssist AI deciphers complex medical reports into plain, actionable language. No more medical jargon confusion.
                </p>

                <ul class="f-bullet-list">
                    <li class="f-bullet-item">
                        <span class="material-symbols-outlined" style="color:#0b63e5; font-size:18px;">psychology</span>
                        Deep Contextual Understanding (Cross-references reports with 20M+ clinical papers)
                    </li>
                    <li class="f-bullet-item">
                        <span class="material-symbols-outlined" style="color:#0b63e5; font-size:18px;">description</span>
                        Actionable Summaries (Get a "What this means for you" section for every lab scan)
                    </li>
                </ul>
            </div>

            <div style="background:#ffffff; border:1px solid #e2e8f0; border-radius:16px; padding:24px; box-shadow:0 4px 14px rgba(0,0,0,0.03);">
                <div style="font-size:10px; font-weight:800; color:#94a3b8; text-transform:uppercase; margin-bottom:8px;">REPORT_V2.04_ANALYSIS</div>
                <h4 style="font-size:15px; font-weight:800; color:#0f172a; margin:0 0 4px 0;">Hematology Panel</h4>
                <p style="font-size:12px; color:#dc2626; font-weight:700; margin:0 0 12px 0;">HbA1c level: 6.2% (Pre-diabetic range)</p>
                
                <div style="background:#eff6ff; border-left:3px solid #0b63e5; padding:12px; border-radius:6px; font-size:12px; color:#1e293b; line-height:1.5;">
                    <strong><span class="material-symbols-outlined" style="font-size:16px;vertical-align:middle;color:#0b63e5;">smart_toy</span> MedAssist AI Assistant:</strong><br />
                    "I've updated your daily goals to include a 20-minute brisk walk. Would you like me to suggest a Mediterranean-style meal plan for this week?"
                </div>
            </div>
        </div>

        <!-- 5. Core Feature Suite Grid -->
        <div id="core-suite">
            <div style="text-align:center; margin-bottom:36px;">
                <h2 style="font-size:32px; font-weight:800; color:#0f172a; margin:0 0 8px 0;">Core Feature Suite</h2>
                <p style="font-size:15px; color:#64748b; margin:0;">The complete toolkit for modern patient empowerment.</p>
            </div>

            <div class="core-suite-grid">
                <div class="suite-card">
                    <div class="f-icon-box"><span class="material-symbols-outlined">folder_shared</span></div>
                    <h3 class="suite-title">Digital Records</h3>
                    <p class="suite-desc">Secure, encrypted cloud storage for all your medical history, imaging, and lab work.</p>
                    <div style="font-size:12px; font-weight:600; color:#475569; display:flex; flex-direction:column; gap:4px;">
                        <span>&bull; 256-bit AES Encryption</span>
                        <span>&bull; One-click PDF sharing</span>
                    </div>
                </div>

                <div class="suite-card">
                    <div class="f-icon-box" style="color:#dc2626; background:#fef2f2;"><span class="material-symbols-outlined">warning</span></div>
                    <h3 class="suite-title">Drug Interaction</h3>
                    <p class="suite-desc">Real-time alerts when new prescriptions might conflict with your existing medication list.</p>
                    <div style="font-size:12px; font-weight:600; color:#475569; display:flex; flex-direction:column; gap:4px;">
                        <span style="color:#dc2626;">&bull; Contraindication alerts</span>
                        <span style="color:#dc2626;">&bull; Food-drug interaction warnings</span>
                    </div>
                </div>

                <div class="suite-card">
                    <div class="f-icon-box"><span class="material-symbols-outlined">group</span></div>
                    <h3 class="suite-title">Family Profiles</h3>
                    <p class="suite-desc">Manage the health of your children, spouse, or elderly parents from a single administrative hub.</p>
                    <div style="font-size:12px; font-weight:600; color:#475569; display:flex; flex-direction:column; gap:4px;">
                        <span>&bull; Switch profiles in one tap</span>
                        <span>&bull; Caregiver access control</span>
                    </div>
                </div>

                <div class="suite-card">
                    <div class="f-icon-box"><span class="material-symbols-outlined">badge</span></div>
                    <h3 class="suite-title">Health Passport</h3>
                    <p class="suite-desc">A simplified, international health summary for travel, translated instantly into multiple languages.</p>
                    <div style="font-size:12px; font-weight:600; color:#475569; display:flex; flex-direction:column; gap:4px;">
                        <span>&bull; QR code access for ERs</span>
                        <span>&bull; Global insurance integration</span>
                    </div>
                </div>

                <div class="suite-card">
                    <div class="f-icon-box"><span class="material-symbols-outlined">smart_toy</span></div>
                    <h3 class="suite-title">AI Assistant</h3>
                    <p class="suite-desc">Available 24/7 to answer basic health queries, find specialists, and organize your medical calendar.</p>
                    <div style="font-size:12px; font-weight:600; color:#475569; display:flex; flex-direction:column; gap:4px;">
                        <span>&bull; Natural language processing</span>
                        <span>&bull; Specialist matching engine</span>
                    </div>
                </div>

                <div class="suite-card">
                    <div class="f-icon-box"><span class="material-symbols-outlined">analytics</span></div>
                    <h3 class="suite-title">Smart Analytics</h3>
                    <p class="suite-desc">Visualized health trends over months and years. See how your lifestyle choices impact your vitals.</p>
                    <div style="font-size:12px; font-weight:600; color:#475569; display:flex; flex-direction:column; gap:4px;">
                        <span>&bull; Predictive trend analysis</span>
                        <span>&bull; Wearable device syncing</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- 6. Bottom Callout -->
        <div class="bottom-callout-card">
            <h2 style="font-size:32px; font-weight:800; margin:0 0 12px 0;">Ready for Smarter Care?</h2>
            <p style="font-size:15px; opacity:0.9; margin:0 0 28px 0;">Join thousands of healthcare professionals and patients who trust MedAssist AI for precision medical management.</p>
            <div class="bottom-callout-btns" style="display:flex; justify-content:center; gap:14px;">
                <a href="SignIn.aspx" style="background:#ffffff; color:#0b63e5; padding:12px 28px; border-radius:30px; font-weight:800; text-decoration:none; min-height:44px; display:inline-flex; align-items:center; justify-content:center;">Get Started Free</a>
                <a href="HowItWorks.aspx" style="border:1px solid #ffffff; color:#ffffff; padding:12px 28px; border-radius:30px; font-weight:700; text-decoration:none; min-height:44px; display:inline-flex; align-items:center; justify-content:center;">How It Works</a>
            </div>
        </div>
    </div>
</asp:Content>
