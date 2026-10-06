<%@ Page Title="Home - AI Healthcare Assistant" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .guest-home-wrap { display: flex; flex-direction: column; gap: 80px; padding-bottom: 60px; }

        /* Hero Section */
        .home-hero-grid { display: grid; grid-template-columns: 1fr 520px; gap: 40px; align-items: center; padding-top: 40px; }
        
        .hero-tag { display: inline-flex; align-items: center; gap: 6px; background: #eff6ff; color: #0b63e5; font-size: 12px; font-weight: 800; letter-spacing: 0.8px; text-transform: uppercase; padding: 6px 14px; border-radius: 20px; margin-bottom: 16px; border: 1px solid #bfdbfe; }
        
        .hero-main-title { font-size: 48px; font-weight: 800; color: #0f172a; line-height: 1.15; margin: 0 0 20px 0; letter-spacing: -1px; }
        .hero-main-title span { color: #0b63e5; }

        .hero-main-desc { font-size: 16px; color: #475569; line-height: 1.6; margin: 0 0 32px 0; max-width: 520px; }

        .hero-action-btns { display: flex; gap: 14px; align-items: center; }
        .btn-hero-primary { background: #006970; color: #ffffff; padding: 14px 32px; border-radius: 30px; font-weight: 700; font-size: 15px; text-decoration: none; transition: all 0.2s; box-shadow: 0 4px 14px rgba(0, 105, 112, 0.3); display: inline-flex; align-items: center; justify-content: center; }
        .btn-hero-primary:hover { background: #005258; color: #ffffff; transform: translateY(-1px); }

        .btn-hero-outline { border: 1.5px solid #0b63e5; color: #0b63e5; padding: 14px 32px; border-radius: 30px; font-weight: 700; font-size: 15px; text-decoration: none; transition: all 0.2s; display: inline-flex; align-items: center; justify-content: center; }
        .btn-hero-outline:hover { background: #eff6ff; }

        /* Dark Dashboard Preview Card */
        .hero-card-preview { background: #0f172a; border-radius: 20px; padding: 24px; color: #ffffff; box-shadow: 0 20px 40px rgba(15, 23, 42, 0.3); position: relative; border: 1px solid #334155; }
        .portal-header { display: flex; align-items: center; gap: 8px; font-size: 11px; font-weight: 700; color: #94a3b8; margin-bottom: 20px; border-bottom: 1px solid #1e293b; padding-bottom: 12px; }
        .dots-wrap { display: flex; gap: 6px; }
        .dot-circle { width: 10px; height: 10px; border-radius: 50%; }

        .preview-item-card { background: #1e293b; border-radius: 12px; padding: 14px 16px; margin-bottom: 12px; border: 1px solid #334155; display: flex; align-items: center; justify-content: space-between; }
        .preview-med-title { font-size: 14px; font-weight: 700; color: #ffffff; margin: 0 0 4px 0; }
        .preview-med-meta { font-size: 11px; color: #94a3b8; margin: 0; }
        .badge-scheduled { background: rgba(16, 185, 129, 0.15); color: #10b981; font-size: 10px; font-weight: 800; padding: 4px 10px; border-radius: 20px; border: 1px solid rgba(16, 185, 129, 0.3); }

        .preview-trend-box { background: #1e293b; border-radius: 12px; padding: 16px; border: 1px solid #334155; margin-top: 16px; }
        .trend-title { font-size: 10px; font-weight: 800; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 12px; }

        .floating-accuracy-pill { position: absolute; bottom: -20px; left: 24px; background: #ffffff; color: #0f172a; border-radius: 30px; padding: 10px 20px; display: flex; align-items: center; gap: 10px; box-shadow: 0 10px 25px rgba(0,0,0,0.15); border: 1px solid #e2e8f0; }

        /* Stat Bar */
        .stat-bar-strip { background: #f1f5f9; border-radius: 16px; padding: 24px 32px; display: grid; grid-template-columns: repeat(4, 1fr); text-align: center; border: 1px solid #e2e8f0; }
        .stat-num { font-size: 28px; font-weight: 800; color: #0b63e5; margin: 0 0 2px 0; }
        .stat-lbl { font-size: 12px; font-weight: 700; color: #64748b; margin: 0; }

        /* Why Section */
        .section-header-center { text-align: center; max-width: 600px; margin: 0 auto 40px; }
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

        /* How It Works Timeline */
        .how-timeline-wrap { max-width: 700px; margin: 0 auto; display: flex; flex-direction: column; gap: 24px; position: relative; }
        .timeline-step-row { display: flex; items-align: flex-start; gap: 24px; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px 24px; }
        .timeline-num { width: 40px; height: 40px; border-radius: 50%; background: #0b63e5; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; flex-shrink: 0; box-shadow: 0 4px 10px rgba(11,99,229,0.25); }
        .timeline-step-title { font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; }
        .timeline-step-desc { font-size: 13px; color: #64748b; margin: 0; line-height: 1.5; }

        /* FAQ Accordion */
        .faq-wrap { max-width: 800px; margin: 0 auto; display: flex; flex-direction: column; gap: 12px; }
        .faq-item { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 18px 24px; cursor: pointer; transition: border-color 0.2s; }
        .faq-item:hover { border-color: #0b63e5; }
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
                            <p class="preview-med-meta">1 Tablet • After Meal • 08:00 PM</p>
                        </div>
                    </div>
                    <span class="badge-scheduled">Scheduled</span>
                </div>

                <div class="preview-item-card" style="background: #111827;">
                    <div style="display: flex; align-items: center; gap: 12px;">
                        <span class="material-symbols-outlined" style="color: #38bdf8; font-size: 24px;">description</span>
                        <div>
                            <h4 class="preview-med-title">CBC & Blood Glucose Analysis</h4>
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
                        <div style="font-size: 13px; font-weight: 800; color: #0f172a;">99.8% Precision</div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 2. Stat Bar -->
        <div class="stat-bar-strip">
            <div>
                <h3 class="stat-num">10+</h3>
                <p class="stat-lbl">AI Features</p>
            </div>
            <div>
                <h3 class="stat-num">24/7</h3>
                <p class="stat-lbl">Assistance</p>
            </div>
            <div>
                <h3 class="stat-num">100%</h3>
                <p class="stat-lbl">Secure</p>
            </div>
            <div>
                <h3 class="stat-num">∞</h3>
                <p class="stat-lbl">Unlimited Reports</p>
            </div>
        </div>

        <!-- 3. Why MedAssist AI Section -->
        <div>
            <div class="section-header-center">
                <h2 class="section-title">Why MedAssist AI?</h2>
                <p class="section-subtitle">Combining advanced machine learning with empathetic care to simplify your healthcare management.</p>
            </div>

            <div class="why-cards-grid">
                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">psychology</span></div>
                    <h3 class="why-card-title">AI Powered</h3>
                    <p class="why-card-desc">Intelligent algorithms that learn your health patterns to provide personalized insights.</p>
                </div>

                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">document_scanner</span></div>
                    <h3 class="why-card-title">OCR Enabled</h3>
                    <p class="why-card-desc">Easily digitize handwritten prescriptions and printed lab reports with high accuracy.</p>
                </div>

                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">lock</span></div>
                    <h3 class="why-card-title">Secure Storage</h3>
                    <p class="why-card-desc">HIPAA-compliant cloud storage ensuring your medical data is always encrypted and private.</p>
                </div>

                <div class="why-card">
                    <div class="why-icon-box"><span class="material-symbols-outlined">medical_services</span></div>
                    <h3 class="why-card-title">Smart Mgmt</h3>
                    <p class="why-card-desc">Never miss a dose with our adaptive medication reminder and management system.</p>
                </div>
            </div>
        </div>

        <!-- 4. Comprehensive Features -->
        <div>
            <div class="section-header-center">
                <h2 class="section-title">Comprehensive Features</h2>
                <p class="section-subtitle">Everything you need for full health autonomy in one intuitive platform.</p>
            </div>

            <div class="features-grid-12">
                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">medication</span></div>
                    <h4 class="feature-tile-title">Smart Medicine Manager</h4>
                    <p class="feature-tile-desc">Catalog all medications with dosages.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">alarm</span></div>
                    <h4 class="feature-tile-title">Medication Reminders</h4>
                    <p class="feature-tile-desc">Custom alerts and notifications.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">photo_camera</span></div>
                    <h4 class="feature-tile-title">Medicine Scanner</h4>
                    <p class="feature-tile-desc">Scan packaging to identify drugs.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">scanner</span></div>
                    <h4 class="feature-tile-title">Report Scanner</h4>
                    <p class="feature-tile-desc">Instantly digitize lab results.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">analytics</span></div>
                    <h4 class="feature-tile-title">AI Report Analysis</h4>
                    <p class="feature-tile-desc">Understand your metrics in plain English.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">folder_shared</span></div>
                    <h4 class="feature-tile-title">Digital Health Records</h4>
                    <p class="feature-tile-desc">Centralized portal for all records.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">timeline</span></div>
                    <h4 class="feature-tile-title">Health Timeline</h4>
                    <p class="feature-tile-desc">Visual history of your health journey.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">smart_toy</span></div>
                    <h4 class="feature-tile-title">AI Health Assistant</h4>
                    <p class="feature-tile-desc">24/7 chat for non-emergency queries.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">warning</span></div>
                    <h4 class="feature-tile-title">Drug Interaction Checker</h4>
                    <p class="feature-tile-desc">Safety checks between your meds.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">group</span></div>
                    <h4 class="feature-tile-title">Family Health Profiles</h4>
                    <p class="feature-tile-desc">Manage care for your loved ones.</p>
                </div>

                <div class="feature-tile-card">
                    <div class="feature-tile-icon"><span class="material-symbols-outlined">badge</span></div>
                    <h4 class="feature-tile-title">Health Passport</h4>
                    <p class="feature-tile-desc">Emergency info accessible instantly.</p>
                </div>

                <div class="feature-tile-card" style="border-dash: 2px dashed #cbd5e1; background: #f8fafc; text-align: center; display: flex; flex-direction: column; align-items: center; justify-content: center;">
                    <div class="feature-tile-icon" style="background: #ffffff;"><span class="material-symbols-outlined">add_circle</span></div>
                    <h4 class="feature-tile-title">More Coming Soon</h4>
                    <p class="feature-tile-desc">Always evolving for you.</p>
                </div>
            </div>
        </div>

        <!-- 5. How It Works Timeline -->
        <div>
            <div class="section-header-center">
                <h2 class="section-title">How It Works</h2>
                <p class="section-subtitle">Seamlessly transition to a tech-enabled health lifestyle in four simple steps.</p>
            </div>

            <div style="max-width: 800px; margin: 0 auto; position: relative; padding: 20px 0;">
                <!-- Vertical Line -->
                <div style="position: absolute; left: 50%; top: 40px; bottom: 40px; width: 3px; background: #cbd5e1; transform: translateX(-50%); z-index: 1;"></div>

                <div style="display: flex; flex-direction: column; gap: 40px; position: relative; z-index: 2;">
                    <!-- Step 1 -->
                    <div style="display: grid; grid-template-columns: 1fr 60px 1fr; align-items: center; gap: 20px;">
                        <div style="text-align: right;">
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0;">Create Account</h4>
                            <p style="font-size: 13px; color: #64748b; margin: 0; line-height: 1.5;">Securely register with your email and set up your private health profile.</p>
                        </div>
                        <div style="width: 40px; height: 40px; border-radius: 50%; background: #0b63e5; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; margin: 0 auto; box-shadow: 0 4px 10px rgba(11,99,229,0.25);">1</div>
                        <div></div>
                    </div>

                    <!-- Step 2 -->
                    <div style="display: grid; grid-template-columns: 1fr 60px 1fr; align-items: center; gap: 20px;">
                        <div></div>
                        <div style="width: 40px; height: 40px; border-radius: 50%; background: #006970; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; margin: 0 auto; box-shadow: 0 4px 10px rgba(0,105,112,0.25);">2</div>
                        <div style="text-align: left;">
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0;">Add Medicines</h4>
                            <p style="font-size: 13px; color: #64748b; margin: 0; line-height: 1.5;">Input current prescriptions manually or scan the packaging with your camera.</p>
                        </div>
                    </div>

                    <!-- Step 3 -->
                    <div style="display: grid; grid-template-columns: 1fr 60px 1fr; align-items: center; gap: 20px;">
                        <div style="text-align: right;">
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0;">Upload Reports</h4>
                            <p style="font-size: 13px; color: #64748b; margin: 0; line-height: 1.5;">Digitize medical records, lab reports, and doctor's notes for AI analysis.</p>
                        </div>
                        <div style="width: 40px; height: 40px; border-radius: 50%; background: #16a34a; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; margin: 0 auto; box-shadow: 0 4px 10px rgba(22,163,74,0.25);">3</div>
                        <div></div>
                    </div>

                    <!-- Step 4 -->
                    <div style="display: grid; grid-template-columns: 1fr 60px 1fr; align-items: center; gap: 20px;">
                        <div></div>
                        <div style="width: 40px; height: 40px; border-radius: 50%; background: #0284c7; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 800; font-size: 16px; margin: 0 auto; box-shadow: 0 4px 10px rgba(2,132,199,0.25);">4</div>
                        <div style="text-align: left;">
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
                <div class="faq-item" onclick="this.classList.toggle('active');">
                    <div class="faq-question">
                        <span>Is my medical data safe?</span>
                        <span class="material-symbols-outlined">expand_more</span>
                    </div>
                    <p class="faq-answer">Yes, MedAssist AI utilizes bank-grade 256-bit AES encryption and strictly adheres to HIPAA and GDPR privacy frameworks. Your health data is never sold to third parties.</p>
                </div>

                <div class="faq-item" onclick="this.classList.toggle('active');">
                    <div class="faq-question">
                        <span>Can I share my reports with my doctor?</span>
                        <span class="material-symbols-outlined">expand_more</span>
                    </div>
                    <p class="faq-answer">Absolutely. You can generate a secure PDF Health Passport or temporary share link directly from your dashboard to share with healthcare providers.</p>
                </div>

                <div class="faq-item" onclick="this.classList.toggle('active');">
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
