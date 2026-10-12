<%@ Page Title="Home - AI Healthcare Assistant" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .guest-home-wrap { display: flex; flex-direction: column; gap: 70px; padding-bottom: 60px; }

        /* Hero Section */
        .home-hero-grid { display: grid; grid-template-columns: 1fr 500px; gap: 40px; align-items: center; padding-top: 32px; }
        
        .hero-tag { display: inline-flex; align-items: center; gap: 6px; background: #eff6ff; color: #0b63e5; font-size: 12px; font-weight: 800; letter-spacing: 0.8px; text-transform: uppercase; padding: 6px 14px; border-radius: 20px; margin-bottom: 16px; border: 1px solid #bfdbfe; }
        
        .hero-main-title { font-size: 48px; font-weight: 800; color: #0f172a; line-height: 1.15; margin: 0 0 20px 0; letter-spacing: -1px; }
        .hero-main-title span { color: #0b63e5; }

        .hero-main-desc { font-size: 16px; color: #475569; line-height: 1.6; margin: 0 0 32px 0; max-width: 520px; }

        .hero-action-btns { display: flex; gap: 14px; align-items: center; flex-wrap: wrap; }
        .btn-hero-primary { background: #006970; color: #ffffff !important; padding: 14px 32px; border-radius: 30px; font-weight: 700; font-size: 15px; text-decoration: none; transition: all 0.2s; box-shadow: 0 4px 14px rgba(0, 105, 112, 0.3); display: inline-flex; align-items: center; justify-content: center; min-height: 44px; }
        .btn-hero-primary:hover { background: #005258; transform: translateY(-1px); }

        .btn-hero-outline { border: 1.5px solid #0b63e5; color: #0b63e5; padding: 14px 32px; border-radius: 30px; font-weight: 700; font-size: 15px; text-decoration: none; transition: all 0.2s; display: inline-flex; align-items: center; justify-content: center; min-height: 44px; }
        .btn-hero-outline:hover { background: #eff6ff; }

        /* Dark Dashboard Preview Card */
        .hero-card-preview { background: #0f172a; border-radius: 20px; padding: 24px; color: #ffffff; box-shadow: 0 20px 40px rgba(15, 23, 42, 0.3); position: relative; border: 1px solid #334155; }
        .portal-header { display: flex; align-items: center; gap: 8px; font-size: 11px; font-weight: 700; color: #94a3b8; margin-bottom: 20px; border-bottom: 1px solid #1e293b; padding-bottom: 12px; }
        .dots-wrap { display: flex; gap: 6px; }
        .dot-circle { width: 10px; height: 10px; border-radius: 50%; }

        .preview-item-card { background: #1e293b; border-radius: 12px; padding: 14px 16px; margin-bottom: 12px; border: 1px solid #334155; display: flex; align-items: center; justify-content: space-between; gap: 12px; }
        .preview-med-title { font-size: 14px; font-weight: 700; color: #ffffff; margin: 0 0 4px 0; }
        .preview-med-meta { font-size: 11px; color: #94a3b8; margin: 0; }
        .badge-scheduled { background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 10px; font-weight: 800; padding: 4px 10px; border-radius: 20px; border: 1px solid rgba(16, 185, 129, 0.3); white-space: nowrap; }

        .preview-trend-box { background: #1e293b; border-radius: 12px; padding: 16px; border: 1px solid #334155; margin-top: 16px; }
        .trend-title { font-size: 10px; font-weight: 800; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 12px; }

        .floating-accuracy-pill { position: absolute; bottom: -20px; left: 24px; background: #ffffff; color: #0f172a; border-radius: 30px; padding: 10px 20px; display: flex; align-items: center; gap: 10px; box-shadow: 0 10px 25px rgba(0,0,0,0.15); border: 1px solid #e2e8f0; }

        /* Stat Bar */
        .stat-bar-strip { background: #f1f5f9; border-radius: 16px; padding: 24px 32px; display: grid; grid-template-columns: repeat(4, 1fr); text-align: center; border: 1px solid #e2e8f0; }
        .stat-num { font-size: 28px; font-weight: 800; color: #0b63e5; margin: 0 0 2px 0; }
        .stat-lbl { font-size: 12px; font-weight: 700; color: #64748b; margin: 0; }

        /* Why Section */
        .section-header-center { text-align: center; max-width: 650px; margin: 0 auto 36px; }
        .section-title { font-size: 32px; font-weight: 800; color: #0f172a; margin: 0 0 12px 0; letter-spacing: -0.5px; }
        .section-subtitle { font-size: 15px; color: #64748b; line-height: 1.6; margin: 0; }

        .why-cards-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .why-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); transition: transform 0.2s, border-color 0.2s; }
        .why-card:hover { transform: translateY(-3px); border-color: #0b63e5; box-shadow: 0 8px 20px rgba(11,99,229,0.08); }
        .why-icon-box { width: 44px; height: 44px; border-radius: 12px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin-bottom: 16px; }
        .why-card-title { font-size: 18px; font-weight: 800; color: #0f172a; margin: 0 0 8px 0; }
        .why-card-desc { font-size: 13px; color: #64748b; line-height: 1.5; margin: 0; }

        /* Comprehensive Features Grid */
        .features-grid-12 { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .feature-tile-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px; transition: all 0.2s; }
        .feature-tile-card:hover { border-color: #0b63e5; background: #f0f7ff; transform: translateY(-2px); }
        .feature-tile-icon { width: 36px; height: 36px; border-radius: 10px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin-bottom: 12px; }
        .feature-tile-title { font-size: 15px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0; }
        .feature-tile-desc { font-size: 12px; color: #64748b; line-height: 1.5; margin: 0; }

        /* How It Works Responsive Timeline */
        .home-timeline-wrap { max-width: 800px; margin: 0 auto; display: flex; flex-direction: column; gap: 24px; }
        .home-step-row { display: grid; grid-template-columns: 1fr 60px 1fr; align-items: center; gap: 20px; }
        .home-step-circle { width: 40px; height: 40px; border-radius: 50%; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; margin: 0 auto; box-shadow: 0 4px 10px rgba(0,0,0,0.15); flex-shrink: 0; }

        @media (max-width: 768px) {
            .home-step-row {
                grid-template-columns: 48px 1fr !important;
                gap: 16px !important;
                text-align: left !important;
                background: #ffffff;
                padding: 18px;
                border-radius: 14px;
                border: 1px solid #e2e8f0;
            }
            .home-step-row > div:empty {
                display: none !important;
            }
            .home-step-row > div {
                text-align: left !important;
            }
            .home-step-circle {
                margin: 0 !important;
            }
            .home-timeline-vertical-line {
                display: none !important;
            }
        }

        /* FAQ Accordion */
        .faq-wrap { max-width: 800px; margin: 0 auto; display: flex; flex-direction: column; gap: 12px; }
        .faq-item { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 18px 24px; cursor: pointer; transition: border-color 0.2s; outline: none; }
        .faq-item:hover, .faq-item:focus-visible { border-color: #0b63e5; }
        .faq-question { font-size: 15px; font-weight: 700; color: #0f172a; display: flex; justify-content: space-between; align-items: center; margin: 0; }
        .faq-answer { font-size: 13px; color: #64748b; margin-top: 10px; line-height: 1.6; display: none; }
        .faq-item.active .faq-answer { display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="guest-home-wrap">
        <!-- 1. Hero Section -->
        <div class="home-hero-grid">
            <div>
                <div class="hero-tag">
                    <span class="material-symbols-outlined" style="font-size: 16px;">medical_services</span>
                    REVOLUTIONIZING HEALTHCARE
                </div>

                <h1 class="hero-main-title">
                    Your Personal <span>AI Healthcare</span> Assistant
                </h1>

                <p class="hero-main-desc">
                    Experience seamless management of your medications, clinical reports, and overall health journey. Powered by precision AI to keep you and your family safer.
                </p>

                <div class="hero-action-btns">
                    <a href="SignIn.aspx" class="btn-hero-primary">Get Started</a>
                    <a href="HowItWorks.aspx" class="btn-hero-outline">Learn More</a>
                </div>
            </div>

            <!-- Right Dark Portal Card -->
            <div class="hero-card-preview">
                <div class="portal-header">
                    <div class="dots-wrap">
                        <div class="dot-circle" style="background: #ef4444;"></div>
                        <div class="dot-circle" style="background: #f59e0b;"></div>
                        <div class="dot-circle" style="background: #10b981;"></div>
                    </div>
                    <span style="margin-left: 8px;">MedAssist Portal v1.0</span>
                </div>

                <div class="preview-item-card">
                    <div style="display: flex; align-items: center; gap: 12px;">
                        <span class="material-symbols-outlined" style="color: #0b63e5; font-size: 24px;">pill</span>
                        <div>
                            <h4 class="preview-med-title">Amoxicillin 500mg</h4>
                            <p class="preview-med-meta">1 Tablet &bull; After Meal &bull; 08:00 PM</p>
                        </div>
                    </div>
                    <span class="badge-scheduled">Scheduled</span>
                </div>

                <div class="preview-item-card" style="background: #111827;">
                    <div style="display: flex; align-items: center; gap: 12px;">
                        <span class="material-symbols-outlined" style="color: #38bdf8; font-size: 24px;">description</span>
                        <div>
                            <h4 class="preview-med-title">CBC &amp; Blood Glucose Analysis</h4>
                            <p class="preview-med-meta" style="color: #38bdf8;">AI Note: Parameters within normal range.</p>
                        </div>
                    </div>
                    <span class="material-symbols-outlined" style="color: #10b981; font-size: 20px;">check_circle</span>
                </div>

                <div class="preview-trend-box">
                    <div class="trend-title">Health Metrics Trend (Blood Sugar)</div>
                    <svg viewBox="0 0 400 60" style="width: 100%; height: 50px;">
                        <path d="M 0,35 Q 80,10 160,40 T 320,20 T 400,30" fill="none" stroke="#06b6d4" stroke-width="3" />
                        <circle cx="360" cy="24" r="5" fill="#38bdf8" />
                    </svg>
                </div>

                <div class="floating-accuracy-pill">
                    <span class="material-symbols-outlined" style="color: #10b981; font-size: 20px;">verified</span>
                    <div>
                        <div style="font-size: 10px; font-weight: 700; color: #64748b;">AI Accuracy</div>
                        <div style="font-size: 13px; font-weight: 800; color: #0f172a;">98.4% Precision</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 2. Stat Bar Strip -->
        <div class="stat-bar-strip">
            <div>
                <div class="stat-num">50k+</div>
                <div class="stat-lbl">Active Patients</div>
            </div>
            <div>
                <div class="stat-num">99.8%</div>
                <div class="stat-lbl">Analysis Uptime</div>
            </div>
            <div>
                <div class="stat-num">2.4M</div>
                <div class="stat-lbl">Medications Managed</div>
            </div>
            <div>
                <div class="stat-num">4.9/5</div>
                <div class="stat-lbl">Clinical Satisfaction</div>
            </div>
        </div>

        <!-- 3. Why Choose MedAssist Section -->
        <div>
            <div class="section-header-center">
                <h2 class="section-title">Why Choose MedAssist AI</h2>
                <p class="section-subtitle">Bridging the gap between complicated clinical data and everyday wellness with cutting-edge artificial intelligence.</p>
            </div>

            <div class="why-cards-grid">
                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">qr_code_scanner</span></div>
                    <h3 class="why-card-title">Instant OCR Scanning</h3>
                    <p class="why-card-desc">Digitize physical prescriptions and medicine bottles with high-precision computer vision in seconds.</p>
                </div>

                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">notifications_active</span></div>
                    <h3 class="why-card-title">Precision Reminders</h3>
                    <p class="why-card-desc">Context-aware dosage alerts prevent missed doses, medication conflicts, and accidental duplicates.</p>
                </div>

                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">insights</span></div>
                    <h3 class="why-card-title">Longitudinal Insights</h3>
                    <p class="why-card-desc">Track biological markers over time and visualize trends across years of laboratory reports.</p>
                </div>

                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">lock</span></div>
                    <h3 class="why-card-title">HIPAA Compliant</h3>
                    <p class="why-card-desc">Enterprise-grade 256-bit encryption safeguards your personal health data at rest and in transit.</p>
                </div>
            </div>
        </div>

        <!-- 4. Comprehensive Features Grid (12 Feature Cards) -->
        <div>
            <div class="section-header-center">
                <h2 class="section-title">Comprehensive AI Care Suite</h2>
                <p class="section-subtitle">A unified clinical toolkit engineered for patients, caregivers, and medical practitioners.</p>
            </div>

            <div class="features-grid-12">
                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">pill</span></div>
                    <h4 class="feature-tile-title">Smart Medicine Cabinet</h4>
                    <p class="feature-tile-desc">Full inventory management with remaining dose tracking and expiration dates.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">description</span></div>
                    <h4 class="feature-tile-title">Lab Report Synthesizer</h4>
                    <p class="feature-tile-desc">Extracts biomarkers from PDF and image files into structured interactive tables.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">smart_toy</span></div>
                    <h4 class="feature-tile-title">AI Scribe Assistant</h4>
                    <p class="feature-tile-desc">Ask medical questions 24/7 with instant citation to authoritative clinical journals.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">warning</span></div>
                    <h4 class="feature-tile-title">Drug Interaction Alert</h4>
                    <p class="feature-tile-desc">Real-time alerts for contradictory medications, food restrictions, and allergy risks.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">group</span></div>
                    <h4 class="feature-tile-title">Multi-Family Hub</h4>
                    <p class="feature-tile-desc">Care for elderly relatives, children, and yourself from a centralized dashboard.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">badge</span></div>
                    <h4 class="feature-tile-title">Digital Health Passport</h4>
                    <p class="feature-tile-desc">Generate instant, multi-language emergency medical cards with secure QR code access.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">location_on</span></div>
                    <h4 class="feature-tile-title">Nearest Clinic Finder</h4>
                    <p class="feature-tile-desc">Locate urgent care, ER facilities, and clinics near your location with real-time wait times.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">monitoring</span></div>
                    <h4 class="feature-tile-title">Vitals Telemetry</h4>
                    <p class="feature-tile-desc">Monitor blood pressure, SpO2, heart rate, and BMI with intelligent anomaly alerts.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">local_pharmacy</span></div>
                    <h4 class="feature-tile-title">Refill Tele-Order</h4>
                    <p class="feature-tile-desc">Automatic alerts when medication is running low with one-tap pharmacy integration.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">share</span></div>
                    <h4 class="feature-tile-title">Clinician Data Sharing</h4>
                    <p class="feature-tile-desc">Export encrypted longitudinal reports formatted for seamless physician review.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">security</span></div>
                    <h4 class="feature-tile-title">Zero-Knowledge Vault</h4>
                    <p class="feature-tile-desc">Your clinical records belong exclusively to you, secured with military-grade cryptography.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">cloud_sync</span></div>
                    <h4 class="feature-tile-title">Multi-Device Cloud Sync</h4>
                    <p class="feature-tile-desc">Access health data smoothly across phone, tablet, and desktop without sync latency.</p>
                </div>
            </div>
        </div>

        <!-- 5. How It Works Responsive Timeline -->
        <div>
            <div class="section-header-center">
                <h2 class="section-title">How MedAssist AI Works</h2>
                <p class="section-subtitle">Four simple steps to transform your clinical workflow into a seamless experience.</p>
            </div>

            <div style="max-width: 800px; margin: 0 auto; position: relative; padding: 10px 0;">
                <!-- Vertical Line -->
                <div class="home-timeline-vertical-line" style="position: absolute; left: 50%; top: 40px; bottom: 40px; width: 3px; background: #cbd5e1; transform: translateX(-50%); z-index: 1;"></div>

                <div class="home-timeline-wrap" style="position: relative; z-index: 2;">
                    <!-- Step 1 -->
                    <div class="home-step-row">
                        <div style="text-align: right;">
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0;">Create Account</h4>
                            <p style="font-size: 13px; color: #64748b; margin: 0; line-height: 1.5;">Securely register with your email and set up your private health profile.</p>
                        </div>
                        <div class="home-step-circle" style="background: #0b63e5;">1</div>
                        <div></div>
                    </div>

                    <!-- Step 2 -->
                    <div class="home-step-row">
                        <div></div>
                        <div class="home-step-circle" style="background: #006970;">2</div>
                        <div>
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0;">Add Medicines</h4>
                            <p style="font-size: 13px; color: #64748b; margin: 0; line-height: 1.5;">Input current prescriptions manually or scan the packaging with your camera.</p>
                        </div>
                    </div>

                    <!-- Step 3 -->
                    <div class="home-step-row">
                        <div style="text-align: right;">
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0;">Upload Reports</h4>
                            <p style="font-size: 13px; color: #64748b; margin: 0; line-height: 1.5;">Digitize medical records, lab reports, and doctor's notes for AI analysis.</p>
                        </div>
                        <div class="home-step-circle" style="background: #16a34a;">3</div>
                        <div></div>
                    </div>

                    <!-- Step 4 -->
                    <div class="home-step-row">
                        <div></div>
                        <div class="home-step-circle" style="background: #0284c7;">4</div>
                        <div>
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0;">Receive Insights</h4>
                            <p style="font-size: 13px; color: #64748b; margin: 0; line-height: 1.5;">Get a clear understanding of your health data with actionable AI-driven summaries.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 6. FAQ Accordion -->
        <div>
            <div class="section-header-center">
                <h2 class="section-title">Frequently Asked Questions</h2>
            </div>

            <div class="faq-wrap">
                <div class="faq-item" role="button" tabindex="0" onclick="this.classList.toggle('active');" onkeydown="if(event.key==='Enter'||event.key===' '){this.classList.toggle('active');event.preventDefault();}">
                    <div class="faq-question">
                        <span>Is my medical data safe?</span>
                        <span class="material-symbols-outlined">expand_more</span>
                    </div>
                    <p class="faq-answer">Yes, MedAssist AI utilizes bank-grade 256-bit AES encryption and strictly adheres to HIPAA and GDPR privacy frameworks. Your health data is never sold to third parties.</p>
                </div>

                <div class="faq-item" role="button" tabindex="0" onclick="this.classList.toggle('active');" onkeydown="if(event.key==='Enter'||event.key===' '){this.classList.toggle('active');event.preventDefault();}">
                    <div class="faq-question">
                        <span>Can I share my reports with my doctor?</span>
                        <span class="material-symbols-outlined">expand_more</span>
                    </div>
                    <p class="faq-answer">Absolutely. You can generate a secure PDF Health Passport or temporary share link directly from your dashboard to share with healthcare providers.</p>
                </div>

                <div class="faq-item" role="button" tabindex="0" onclick="this.classList.toggle('active');" onkeydown="if(event.key==='Enter'||event.key===' '){this.classList.toggle('active');event.preventDefault();}">
                    <div class="faq-question">
                        <span>Does the AI give medical advice?</span>
                        <span class="material-symbols-outlined">expand_more</span>
                    </div>
                    <p class="faq-answer">MedAssist AI provides clinical insights, interaction warnings, and layperson summaries based on peer-reviewed research. It is designed to empower your conversations with medical professionals, not replace them.</p>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
