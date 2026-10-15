<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="MedicineAssistAI.Guest.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .about-page-wrap { display: flex; flex-direction: column; gap: 70px; padding-bottom: 60px; }

        .about-hero-header { text-align: center; max-width: 750px; margin: 32px auto 0; }
        .about-badge { display: inline-flex; align-items: center; gap: 6px; background: #eff6ff; color: #0b63e5; font-size: 12px; font-weight: 800; letter-spacing: 0.8px; text-transform: uppercase; padding: 6px 16px; border-radius: 20px; margin-bottom: 16px; border: 1px solid #bfdbfe; }
        .about-hero-title { font-size: 44px; font-weight: 800; color: #0f172a; line-height: 1.2; margin: 0 0 16px 0; letter-spacing: -1px; }
        .about-hero-title span { color: #006970; }
        .about-hero-sub { font-size: 16px; color: #475569; line-height: 1.6; margin: 0; }

        /* Struggle Section */
        .struggle-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 40px; align-items: center; background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 36px; box-shadow: 0 2px 10px rgba(0,0,0,0.02); }
        .struggle-visual-card { background: linear-gradient(135deg, #0b63e5 0%, #0047ab 100%); border-radius: 16px; padding: 40px 30px; color: #ffffff; position: relative; overflow: hidden; text-align: center; }
        .struggle-title { font-size: 28px; font-weight: 800; color: #0f172a; margin: 0 0 14px 0; }
        .struggle-desc { font-size: 14px; color: #475569; line-height: 1.6; margin: 0 0 24px 0; }
        
        .struggle-point-item { display: flex; gap: 14px; margin-bottom: 16px; }
        .struggle-icon-box { width: 38px; height: 38px; border-radius: 10px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; flex-shrink: 0; font-weight: 700; }
        .struggle-point-title { font-size: 15px; font-weight: 800; color: #0f172a; margin: 0 0 2px 0; }
        .struggle-point-sub { font-size: 12px; color: #64748b; margin: 0; }

        /* Vision & Mission Grid */
        .vision-mission-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 28px; }
        .vm-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 32px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .vm-icon { width: 44px; height: 44px; border-radius: 12px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin-bottom: 20px; }
        .vm-title { font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 10px 0; }
        .vm-desc { font-size: 14px; color: #475569; line-height: 1.6; margin: 0; }

        /* Meet Pioneers */
        .team-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .team-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; overflow: hidden; text-align: center; padding-bottom: 20px; transition: transform 0.2s; }
        .team-card:hover { transform: translateY(-3px); border-color: #0b63e5; }
        .team-avatar-box { width: 100%; height: 200px; background: #f1f5f9; display: flex; align-items: center; justify-content: center; color: #0b63e5; font-size: 48px; font-weight: 800; }
        .team-name { font-size: 16px; font-weight: 800; color: #0f172a; margin: 16px 0 2px 0; }
        .team-role { font-size: 12px; font-weight: 700; color: #0b63e5; margin: 0; }

        /* Journey Timeline */
        .about-timeline-row { display: grid; grid-template-columns: 1fr 40px 1fr; align-items: center; gap: 20px; }

        @media (max-width: 768px) {
            .about-timeline-row {
                grid-template-columns: 1fr !important;
                gap: 12px !important;
            }
            .about-timeline-row > div:nth-child(2) {
                display: none !important;
            }
            .about-timeline-row > div:empty {
                display: none !important;
            }
            .about-timeline-center-line {
                display: none !important;
            }
        }

        /* Bottom Callout Banner */
        .bottom-callout-card { background: #0f172a; border-radius: 20px; padding: 48px 36px; text-align: center; color: #ffffff; box-shadow: 0 10px 25px rgba(15,23,42,0.25); }
        .callout-title { font-size: 32px; font-weight: 800; margin: 0 0 12px 0; }
        .callout-sub { font-size: 15px; color: #94a3b8; margin: 0 0 28px 0; }
        .callout-btns { display: flex; justify-content: center; gap: 14px; flex-wrap: wrap; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="about-page-wrap">
        <!-- 1. Hero Header -->
        <div class="about-hero-header">
            <div class="about-badge">REVOLUTIONIZING HEALTHCARE</div>
            <h1 class="about-hero-title">
                Bridging the Gap Between <span>Data and Care.</span>
            </h1>
            <p class="about-hero-sub">
                We are a team of healthcare veterans and AI pioneers dedicated to solving the world's most fragmented data challenge: your health.
            </p>
        </div>

        <!-- 2. The Struggle Section -->
        <div class="struggle-grid">
            <div class="struggle-visual-card">
                <span class="material-symbols-outlined" style="font-size: 56px; margin-bottom: 16px;">medical_information</span>
                <h3 style="font-size: 24px; font-weight: 800; margin: 0 0 8px 0;">Organizing Patient Health Journeys</h3>
                <p style="font-size: 13px; opacity: 0.9; margin: 0;">Transforming Complex Data into Actionable Insights with Precision AI.</p>
            </div>

            <div>
                <h2 class="struggle-title">The Struggle is Real.</h2>
                <p class="struggle-desc">
                    For decades, healthcare data has been trapped in silos. Patients struggle to recall histories, clinicians waste hours chasing lab results, and critical health trends go unnoticed in the noise of unorganized paperwork.
                </p>

                <div class="struggle-point-item">
                    <div class="struggle-icon-box"><span class="material-symbols-outlined">dataset</span></div>
                    <div>
                        <h4 class="struggle-point-title">Fragmented Records</h4>
                        <p class="struggle-point-sub">Data spread across five different portals and three clinics.</p>
                    </div>
                </div>

                <div class="struggle-point-item">
                    <div class="struggle-icon-box"><span class="material-symbols-outlined">history_toggle_off</span></div>
                    <div>
                        <h4 class="struggle-point-title">Lost Context</h4>
                        <p class="struggle-point-sub">Valuable diagnostic history lost during provider transitions.</p>
                    </div>
                </div>

                <div class="struggle-point-item">
                    <div class="struggle-icon-box"><span class="material-symbols-outlined">warning</span></div>
                    <div>
                        <h4 class="struggle-point-title">Reactive Decisions</h4>
                        <p class="struggle-point-sub">Missing the early signals of chronic conditions due to data gaps.</p>
                    </div>
                </div>
            </div>
        </div>

        <!-- 3. Vision & Mission Grid -->
        <div class="vision-mission-grid">
            <div class="vm-card">
                <div class="vm-icon"><span class="material-symbols-outlined">visibility</span></div>
                <h3 class="vm-title">Our Vision</h3>
                <p class="vm-desc">
                    To create a world where health data is a liquid asset that flows seamlessly with the patient, empowering clinicians with instant, AI-synthesized clinical intelligence for every decision.
                </p>
            </div>

            <div class="vm-card">
                <div class="vm-icon"><span class="material-symbols-outlined">rocket_launch</span></div>
                <h3 class="vm-title">Our Mission</h3>
                <p class="vm-desc">
                    To deliver intelligent, empathetic, and HIPAA-compliant healthcare companions that empower patients to take ownership of their biological data and achieve optimal therapeutic outcomes.
                </p>
            </div>
        </div>

        <!-- 4. Meet Pioneers -->
        <div>
            <div style="text-align: center; margin-bottom: 36px;">
                <h2 style="font-size: 32px; font-weight: 800; color: #0f172a; margin: 0 0 8px 0;">Meet the Pioneers</h2>
                <p style="font-size: 15px; color: #64748b; margin: 0;">Combining medical expertise with cutting-edge artificial intelligence.</p>
            </div>

            <div class="team-grid">
                <div class="team-card">
                    <div style="width: 100%; height: 200px; background: linear-gradient(135deg, #dbeafe 0%, #bfdbfe 100%); display: flex; align-items: center; justify-content: center;">
                        <span class="material-symbols-outlined" style="font-size: 64px; color: #0b63e5;">account_circle</span>
                    </div>
                    <h3 class="team-name">Dr. Sarah Chen</h3>
                    <p class="team-role">CEO &amp; Founder</p>
                    <div style="margin-top:10px;"><span class="material-symbols-outlined" style="font-size:18px;color:#94a3b8;cursor:pointer;">share</span></div>
                </div>

                <div class="team-card">
                    <div style="width: 100%; height: 200px; background: linear-gradient(135deg, #e0e7ff 0%, #c7d2fe 100%); display: flex; align-items: center; justify-content: center;">
                        <span class="material-symbols-outlined" style="font-size: 64px; color: #4338ca;">account_circle</span>
                    </div>
                    <h3 class="team-name">Marcus Thorne</h3>
                    <p class="team-role">CTO</p>
                    <div style="margin-top:10px;"><span class="material-symbols-outlined" style="font-size:18px;color:#94a3b8;cursor:pointer;">share</span></div>
                </div>

                <div class="team-card">
                    <div style="width: 100%; height: 200px; background: linear-gradient(135deg, #ccfbf1 0%, #99f6e4 100%); display: flex; align-items: center; justify-content: center;">
                        <span class="material-symbols-outlined" style="font-size: 64px; color: #0d9488;">account_circle</span>
                    </div>
                    <h3 class="team-name">Dr. Elena Rodriguez</h3>
                    <p class="team-role">Chief Medical Officer</p>
                    <div style="margin-top:10px;"><span class="material-symbols-outlined" style="font-size:18px;color:#94a3b8;cursor:pointer;">share</span></div>
                </div>

                <div class="team-card">
                    <div style="width: 100%; height: 200px; background: linear-gradient(135deg, #fae8ff 0%, #f5d0fe 100%); display: flex; align-items: center; justify-content: center;">
                        <span class="material-symbols-outlined" style="font-size: 64px; color: #c084fc;">account_circle</span>
                    </div>
                    <h3 class="team-name">Julian Vane</h3>
                    <p class="team-role">Head of Design</p>
                    <div style="margin-top:10px;"><span class="material-symbols-outlined" style="font-size:18px;color:#94a3b8;cursor:pointer;">share</span></div>
                </div>
            </div>
        </div>

        <!-- 5. Journey Timeline -->
        <div>
            <div style="text-align: center; margin-bottom: 36px;">
                <h2 style="font-size: 32px; font-weight: 800; color: #0f172a; margin: 0;">The Journey</h2>
            </div>

            <div style="max-width: 800px; margin: 0 auto; position: relative; padding: 10px 0;">
                <!-- Center Line -->
                <div class="about-timeline-center-line" style="position: absolute; left: 50%; top: 20px; bottom: 20px; width: 2px; background: #006970; transform: translateX(-50%); z-index: 1;"></div>

                <div style="display: flex; flex-direction: column; gap: 28px; position: relative; z-index: 2;">
                    <!-- 2021 -->
                    <div class="about-timeline-row">
                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.02);">
                            <div style="font-size: 11px; font-weight: 800; color: #16a34a; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 4px;">2021 &mdash; THE GENESIS</div>
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">Founded in Palo Alto</h4>
                            <p style="font-size: 12px; color: #64748b; margin: 0; line-height: 1.5;">A team of 5 doctors and engineers starts building the first LLM trained exclusively on peer-reviewed medical journals.</p>
                        </div>
                        <div style="width: 14px; height: 14px; border-radius: 50%; background: #ffffff; border: 3px solid #16a34a; margin: 0 auto;"></div>
                        <div></div>
                    </div>

                    <!-- 2022 -->
                    <div class="about-timeline-row">
                        <div></div>
                        <div style="width: 14px; height: 14px; border-radius: 50%; background: #ffffff; border: 3px solid #0b63e5; margin: 0 auto;"></div>
                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.02);">
                            <div style="font-size: 11px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 4px;">2022 &mdash; ALPHA TESTING</div>
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">Clinical Pilot Programs</h4>
                            <p style="font-size: 12px; color: #64748b; margin: 0; line-height: 1.5;">First implementation in 3 major regional hospitals, reducing administrative charting time by 45%.</p>
                        </div>
                    </div>

                    <!-- 2023 -->
                    <div class="about-timeline-row">
                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.02);">
                            <div style="font-size: 11px; font-weight: 800; color: #16a34a; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 4px;">2023 &mdash; EXPANSION</div>
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">Series A &amp; Global Launch</h4>
                            <p style="font-size: 12px; color: #64748b; margin: 0; line-height: 1.5;">Secured ₹25M in funding to scale AI infrastructure and launch the consumer-facing health organizer app.</p>
                        </div>
                        <div style="width: 14px; height: 14px; border-radius: 50%; background: #ffffff; border: 3px solid #16a34a; margin: 0 auto;"></div>
                        <div></div>
                    </div>

                    <!-- Present -->
                    <div class="about-timeline-row">
                        <div></div>
                        <div style="width: 14px; height: 14px; border-radius: 50%; background: #ffffff; border: 3px solid #0b63e5; margin: 0 auto;"></div>
                        <div style="background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.02);">
                            <div style="font-size: 11px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 4px;">PRESENT &mdash; THE STANDARD</div>
                            <h4 style="font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">Precision Care for All</h4>
                            <p style="font-size: 12px; color: #64748b; margin: 0; line-height: 1.5;">Serving over 1M users and 500+ clinics worldwide with HIPAA-compliant intelligence.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 6. Bottom Banner -->
        <div class="bottom-callout-card">
            <h2 class="callout-title">Ready to organize your health?</h2>
            <p class="callout-sub">Join thousands of patients and providers who have switched to the future of healthcare data management.</p>
            <div class="callout-btns">
                <a href="SignIn.aspx" class="btn-hero-primary" style="background:#006970;color:#ffffff;padding:14px 32px;border-radius:30px;font-weight:700;text-decoration:none;min-height:44px;display:inline-flex;align-items:center;justify-content:center;">Get Started Free</a>
                <a href="HowItWorks.aspx" class="btn-hero-outline" style="border:1.5px solid #ffffff; color: #ffffff; padding:14px 32px; border-radius:30px; font-weight:700; text-decoration:none; min-height:44px; display:inline-flex; align-items:center; justify-content:center;">How It Works</a>
            </div>
        </div>
    </div>
</asp:Content>
