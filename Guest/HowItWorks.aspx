<%@ Page Title="How It Works" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HowItWorks.aspx.cs" Inherits="MedicineAssistAI.Guest.HowItWorks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .how-page-wrap { display: flex; flex-direction: column; gap: 80px; padding-bottom: 60px; }

        .how-hero-header { text-align: center; max-width: 750px; margin: 40px auto 0; }
        .how-badge { display: inline-flex; align-items: center; gap: 6px; background: #eff6ff; color: #0b63e5; font-size: 12px; font-weight: 800; letter-spacing: 0.8px; text-transform: uppercase; padding: 6px 16px; border-radius: 20px; margin-bottom: 16px; border: 1px solid #bfdbfe; }
        .how-hero-title { font-size: 44px; font-weight: 800; color: #0f172a; line-height: 1.2; margin: 0 0 16px 0; letter-spacing: -1px; }
        .how-hero-sub { font-size: 16px; color: #64748b; line-height: 1.6; margin: 0; }

        /* Step Section Row */
        .step-showcase-row { display: grid; grid-template-columns: 1fr 1fr; gap: 48px; align-items: center; }
        .step-tag-pill { display: inline-flex; align-items: center; gap: 6px; font-size: 11px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 12px; }
        .step-heading { font-size: 32px; font-weight: 800; color: #0f172a; margin: 0 0 12px 0; letter-spacing: -0.5px; }
        .step-text { font-size: 15px; color: #64748b; line-height: 1.6; margin: 0; }

        /* Step Graphic Boxes */
        .step-graphic-wrap { display: flex; justify-content: center; align-items: center; }
        .step-graphic-img { width: 100%; max-width: 460px; height: auto; border-radius: 16px; box-shadow: 0 10px 28px rgba(15, 23, 42, 0.07), 0 2px 6px rgba(15, 23, 42, 0.04); display: block; transition: transform 0.25s ease, box-shadow 0.25s ease; }
        .step-graphic-img:hover { transform: translateY(-4px); box-shadow: 0 16px 36px rgba(15, 23, 42, 0.12); }

        /* Why Trust Grid */
        .trust-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 24px; }
        .trust-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 28px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .trust-icon-box { width: 44px; height: 44px; border-radius: 12px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin-bottom: 16px; }

        /* CTA Banner */
        .how-cta-banner { background: #0b63e5; border-radius: 20px; padding: 48px 36px; text-align: center; color: #ffffff; box-shadow: 0 10px 25px rgba(11,99,229,0.25); }
        .how-cta-btns { display: flex; justify-content: center; gap: 14px; }
        .how-cta-btns a { min-height: 44px; display: inline-flex; align-items: center; justify-content: center; }

        @media (max-width: 992px) {
            .step-showcase-row { grid-template-columns: 1fr; gap: 28px; }
            .step-graphic-wrap { order: 2; }
            .trust-grid { grid-template-columns: repeat(2, 1fr); }
        }

        @media (max-width: 768px) {
            .how-hero-title { font-size: 32px; }
            .how-page-wrap { gap: 48px; }
            .trust-grid { grid-template-columns: 1fr; }
            .step-heading { font-size: 26px; }
            .how-cta-banner { padding: 32px 20px; }
            .how-cta-btns { flex-direction: column; align-items: stretch; }
        }

        @media (max-width: 576px) {
            .how-hero-title { font-size: 26px; }
            .trust-card { padding: 20px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="how-page-wrap">
        <!-- 1. Hero Header -->
        <div class="how-hero-header">
            <div class="how-badge">SEAMLESS HEALTHCARE INTEGRATION</div>
            <h1 class="how-hero-title">
                Precision care, automated for your daily life.
            </h1>
            <p class="how-hero-sub">
                Experience the next generation of health management with AI-driven insights that translate clinical data into actionable wellness steps.
            </p>
        </div>

        <!-- 2. Step 01: Create Your Profile -->
        <div class="step-showcase-row">
            <div>
                <div class="step-tag-pill">
                    <span class="material-symbols-outlined" style="font-size:16px;">person_add</span>
                    STEP 01
                </div>
                <h2 class="step-heading">Create Your Profile</h2>
                <p class="step-text">
                    Begin by setting up your secure, HIPAA-compliant profile. Our streamlined onboarding ensures your medical history and preferences are captured with surgical precision.
                </p>
            </div>

            <div class="step-graphic-wrap">
                <img src='<%= ResolveUrl("~/Content/images/how-it-works-step1.png") %>' alt="Create Your Profile" class="step-graphic-img" />
            </div>
        </div>

        <!-- 3. Step 02: Scan Your Prescriptions -->
        <div class="step-showcase-row">
            <div class="step-graphic-wrap">
                <img src='<%= ResolveUrl("~/Content/images/how-it-works-step2.png") %>' alt="Scan Your Prescriptions" class="step-graphic-img" />
            </div>

            <div>
                <div class="step-tag-pill">
                    <span class="material-symbols-outlined" style="font-size:16px;">qr_code_scanner</span>
                    STEP 02
                </div>
                <h2 class="step-heading">Scan Your Prescriptions</h2>
                <p class="step-text">
                    Point your camera at any medication bottle. Our computer vision engine identifies the drug, dosage, and frequency, automatically populating your digital cabinet.
                </p>
            </div>
        </div>

        <!-- 4. Step 03: Digitize Health Records -->
        <div class="step-showcase-row">
            <div>
                <div class="step-tag-pill">
                    <span class="material-symbols-outlined" style="font-size:16px;">description</span>
                    STEP 03
                </div>
                <h2 class="step-heading">Digitize Health Records</h2>
                <p class="step-text">
                    Upload PDFs or photos of lab results and clinic notes. Our OCR technology extracts clinical markers, creating a longitudinal view of your health markers over time.
                </p>
            </div>

            <div class="step-graphic-wrap">
                <img src='<%= ResolveUrl("~/Content/images/how-it-works-step3.png") %>' alt="Digitize Health Records" class="step-graphic-img" />
            </div>
        </div>

        <!-- 5. Step 04: AI-Powered Synthesis -->
        <div class="step-showcase-row">
            <div class="step-graphic-wrap">
                <img src='<%= ResolveUrl("~/Content/images/how-it-works-step4.png") %>' alt="AI-Powered Synthesis" class="step-graphic-img" />
            </div>

            <div>
                <div class="step-tag-pill">
                    <span class="material-symbols-outlined" style="font-size:16px;">memory</span>
                    STEP 04
                </div>
                <h2 class="step-heading">AI-Powered Synthesis</h2>
                <p class="step-text">
                    This is where the magic happens. Our AI correlates your prescriptions with lab data, checking for potential interactions and emerging health trends specifically tailored to your biology.
                </p>
            </div>
        </div>

        <!-- 6. Step 05: Personalized Health Dashboard -->
        <div class="step-showcase-row">
            <div>
                <div class="step-tag-pill">
                    <span class="material-symbols-outlined" style="font-size:16px;">dashboard</span>
                    STEP 05
                </div>
                <h2 class="step-heading">Personalized Health Dashboard</h2>
                <p class="step-text">
                    Receive daily health scores, medication reminders, and actionable insights. Share professional-grade summaries with your doctor during your next visit.
                </p>
            </div>

            <div class="step-graphic-wrap">
                <img src='<%= ResolveUrl("~/Content/images/how-it-works-step5.png") %>' alt="Personalized Health Dashboard" class="step-graphic-img" />
            </div>
        </div>

        <!-- 7. Why Trust MedAssist AI? -->
        <div>
            <div style="text-align:center; margin-bottom:36px;">
                <h2 style="font-size:32px; font-weight:800; color:#0f172a; margin:0 0 8px 0;">Why Trust MedAssist AI?</h2>
                <p style="font-size:15px; color:#64748b; margin:0;">Engineered for security, built for clinical accuracy.</p>
            </div>

            <div class="trust-grid">
                <div class="trust-card">
                    <div class="trust-icon-box"><span class="material-symbols-outlined">security</span></div>
                    <h3 style="font-size:18px; font-weight:800; color:#0f172a; margin:0 0 8px 0;">Military-Grade Security</h3>
                    <p style="font-size:13px; color:#64748b; line-height:1.6; margin:0;">Your health data is encrypted with AES-256 protocols, ensuring your privacy is never compromised.</p>
                </div>

                <div class="trust-card">
                    <div class="trust-icon-box" style="color:#16a34a; background:#f0fdf4;"><span class="material-symbols-outlined">verified</span></div>
                    <h3 style="font-size:18px; font-weight:800; color:#0f172a; margin:0 0 8px 0;">Clinical Accuracy</h3>
                    <p style="font-size:13px; color:#64748b; line-height:1.6; margin:0;">Our models are trained on peer-reviewed datasets and validated by a network of medical professionals.</p>
                </div>

                <div class="trust-card">
                    <div class="trust-icon-box" style="color:#0284c7; background:#f0f9ff;"><span class="material-symbols-outlined">share</span></div>
                    <h3 style="font-size:18px; font-weight:800; color:#0f172a; margin:0 0 8px 0;">Interoperability</h3>
                    <p style="font-size:13px; color:#64748b; line-height:1.6; margin:0;">Seamlessly export your data in FHIR and HL7 standards for use by any major hospital system.</p>
                </div>
            </div>
        </div>

        <!-- 8. CTA Banner -->
        <div class="how-cta-banner">
            <h2 style="font-size:32px; font-weight:800; margin:0 0 12px 0;">Start your journey to smarter care today.</h2>
            <p style="font-size:15px; opacity:0.9; margin:0 0 28px 0;">Join 50,000+ users managing their health with precision.</p>
            <div class="how-cta-btns">
                <a href="SignIn.aspx" style="background:#ffffff; color:#0b63e5; padding:12px 28px; border-radius:30px; font-weight:800; text-decoration:none;">Get Started Free</a>
                <a href="Contact.aspx" style="border:1px solid #ffffff; color:#ffffff; padding:12px 28px; border-radius:30px; font-weight:700; text-decoration:none;">Contact</a>
            </div>
        </div>
    </div>
</asp:Content>
