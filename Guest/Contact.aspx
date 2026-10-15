<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="MedicineAssistAI.Guest.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .contact-page-wrap { display: flex; flex-direction: column; gap: 60px; padding-bottom: 60px; }

        .contact-hero-header { text-align: center; max-width: 750px; margin: 40px auto 0; }
        .contact-hero-title { font-size: 44px; font-weight: 800; color: #0f172a; margin: 0 0 16px 0; letter-spacing: -1px; }
        .contact-hero-sub { font-size: 16px; color: #64748b; line-height: 1.6; margin: 0; }

        /* Top Grid */
        .contact-main-grid { display: grid; grid-template-columns: 1.3fr 1fr; gap: 36px; }
        
        .contact-form-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 36px; box-shadow: 0 2px 10px rgba(0,0,0,0.02); }
        .form-row-2 { display: grid; grid-template-columns: 1fr 1fr; gap: 20px; }
        
        .form-group-item { margin-bottom: 20px; }
        .form-label { display: block; font-size: 13px; font-weight: 700; color: #1e293b; margin-bottom: 8px; }
        .form-input-ctrl { width: 100%; padding: 12px 16px; border: 1px solid #e2e8f0; border-radius: 10px; font-size: 14px; background: #f8fafc; color: #0f172a; outline: none; transition: border-color 0.2s; box-sizing: border-box; }
        .form-input-ctrl:focus { border-color: #0b63e5; background: #ffffff; }

        .btn-submit-contact { background: #006970; color: #ffffff; width: 100%; min-height: 44px; padding: 14px; border: none; border-radius: 10px; font-size: 15px; font-weight: 700; cursor: pointer; transition: background 0.2s; box-shadow: 0 4px 12px rgba(0,105,112,0.25); display: inline-flex; align-items: center; justify-content: center; }
        .btn-submit-contact:hover { background: #00545a; }

        .contact-info-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 36px; box-shadow: 0 2px 10px rgba(0,0,0,0.02); display: flex; flex-direction: column; justify-content: space-between; }
        .info-item-row { display: flex; gap: 16px; margin-bottom: 24px; }
        .info-icon-box { width: 44px; height: 44px; border-radius: 12px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; flex-shrink: 0; }

        /* Categories & FAQ Grid */
        .faq-categories-grid { display: grid; grid-template-columns: 280px 1fr; gap: 36px; margin-top: 20px; }
        
        .cat-nav-menu { list-style: none; padding: 0; margin: 0 0 24px 0; display: flex; flex-direction: column; gap: 8px; }
        .cat-nav-btn { display: flex; align-items: center; justify-content: space-between; min-height: 44px; padding: 12px 16px; border-radius: 10px; font-size: 14px; font-weight: 600; color: #475569; text-decoration: none; cursor: pointer; transition: all 0.2s; }
        .cat-nav-btn.active { background: #0b63e5; color: #ffffff; }
        .cat-nav-btn:hover:not(.active) { background: #f1f5f9; color: #0b63e5; }

        .accuracy-callout-box { background: #e0f2fe; border-radius: 14px; padding: 20px; color: #0369a1; border: 1px solid #bae6fd; }

        .faq-accordion-wrap { display: flex; flex-direction: column; gap: 14px; }
        .faq-accordion-item { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; overflow: hidden; transition: all 0.2s ease; }
        .faq-accordion-item:hover { border-color: #cbd5e1; }
        .faq-accordion-item.active { border-color: #0b63e5; box-shadow: 0 0 0 1px #0b63e5; }
        .faq-question-btn { width: 100%; padding: 18px 24px; background: none; border: none; display: flex; align-items: center; justify-content: space-between; font-size: 15px; font-weight: 700; color: #0f172a; cursor: pointer; text-align: left; font-family: inherit; }
        .faq-answer-content { padding: 0 24px 18px 24px; font-size: 13.5px; color: #64748b; line-height: 1.6; display: none; }
        .faq-accordion-item.active .faq-answer-content { display: block; }
        .faq-accordion-item.active .faq-chevron-icon { transform: rotate(180deg); }
        .faq-chevron-icon { transition: transform 0.2s ease; font-size: 20px; color: #64748b; }

        .error-msg { color: #dc2626; font-size: 12px; margin-top: 4px; display: block; }

        @media (max-width: 992px) {
            .contact-main-grid { grid-template-columns: 1fr; }
            .faq-categories-grid { grid-template-columns: 1fr; }
        }

        @media (max-width: 768px) {
            .contact-hero-title { font-size: 32px; }
            .contact-page-wrap { gap: 40px; }
            .form-row-2 { grid-template-columns: 1fr; gap: 0; }
            .contact-form-card, .contact-info-card { padding: 24px; }
        }

        @media (max-width: 576px) {
            .contact-hero-title { font-size: 26px; }
            .contact-form-card, .contact-info-card { padding: 18px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contact-page-wrap">
        <!-- 1. Hero Header -->
        <div class="contact-hero-header">
            <h1 class="contact-hero-title">Get in Touch</h1>
            <p class="contact-hero-sub">
                Have questions about our precision AI care technology? Our team of clinical and technical experts is here to assist you.
            </p>
        </div>

        <!-- 2. Contact Form & Info Grid -->
        <div class="contact-main-grid">
            <!-- Left Form Card -->
            <div class="contact-form-card">
                <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error-msg" HeaderText="Please resolve the following:" />
                <asp:Label ID="lblMessage" runat="server" Font-Bold="true" Style="display:block; margin-bottom:16px; color:#16a34a;"></asp:Label>

                <div class="form-row-2">
                    <div class="form-group-item">
                        <label class="form-label">Full Name</label>
                        <asp:TextBox ID="txtName" runat="server" CssClass="form-input-ctrl" placeholder="Enter Full Name"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ErrorMessage="Full Name is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="form-group-item">
                        <label class="form-label">Email Address</label>
                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-input-ctrl" placeholder="youremail@example.com"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="error-msg" Display="Dynamic"></asp:RegularExpressionValidator>
                    </div>
                </div>

                <asp:TextBox ID="txtPhone" runat="server" style="display:none;"></asp:TextBox>

                <div class="form-group-item">
                    <label class="form-label">Subject</label>
                    <asp:DropDownList ID="ddlSubject" runat="server" CssClass="form-input-ctrl">
                        <asp:ListItem Text="System Integration Inquiry" Value="System Integration Inquiry"></asp:ListItem>
                        <asp:ListItem Text="General Support" Value="General Support"></asp:ListItem>
                        <asp:ListItem Text="Partnership &amp; Clinical Pilots" Value="Partnership &amp; Clinical Pilots"></asp:ListItem>
                        <asp:ListItem Text="Privacy &amp; Security Question" Value="Privacy &amp; Security Question"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="form-group-item">
                    <label class="form-label">Message</label>
                    <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5" CssClass="form-input-ctrl" placeholder="How can our AI help your clinical workflow?"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqMessage" runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required." CssClass="error-msg" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn-submit-contact" OnClick="btnSubmit_Click" />
            </div>

            <!-- Right Info Card -->
            <div class="contact-info-card">
                <div>
                    <h3 style="font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 24px 0;">Contact Information</h3>

                    <div class="info-item-row">
                        <div class="info-icon-box"><span class="material-symbols-outlined">location_on</span></div>
                        <div>
                            <strong style="font-size: 14px; color: #0f172a; display: block;">Global Headquarters</strong>
                            <p style="font-size: 13px; color: #64748b; margin: 2px 0 0 0; line-height: 1.5;">Precision Way, Suite 400<br />Cambridge, MA 02139</p>
                        </div>
                    </div>

                    <div class="info-item-row">
                        <div class="info-icon-box"><span class="material-symbols-outlined">smartphone</span></div>
                        <div>
                            <strong style="font-size: 14px; color: #0f172a; display: block;">Clinical Support</strong>
                            <p style="font-size: 13px; color: #64748b; margin: 2px 0 0 0;">+1 (800) 555-MEDA</p>
                        </div>
                    </div>

                    <div class="info-item-row">
                        <div class="info-icon-box"><span class="material-symbols-outlined">alternate_email</span></div>
                        <div>
                            <strong style="font-size: 14px; color: #0f172a; display: block;">Inquiries</strong>
                            <p style="font-size: 13px; color: #64748b; margin: 2px 0 0 0;">connect@medassist-ai.com</p>
                        </div>
                    </div>
                </div>

                <div style="border-top: 1px solid #e2e8f0; padding-top: 24px; display: flex; align-items: center; justify-content: space-between;">
                    <span style="font-size: 13px; font-weight: 700; color: #475569;">Follow our progress:</span>
                    <div style="display: flex; gap: 10px;">
                        <div style="width:34px;height:34px;border-radius:50%;background:#e2e8f0;display:flex;align-items:center;justify-content:center;color:#475569;cursor:pointer;"><span class="material-symbols-outlined" style="font-size:18px;">public</span></div>
                        <div style="width:34px;height:34px;border-radius:50%;background:#e2e8f0;display:flex;align-items:center;justify-content:center;color:#475569;cursor:pointer;"><span class="material-symbols-outlined" style="font-size:18px;">smart_display</span></div>
                        <div style="width:34px;height:34px;border-radius:50%;background:#e2e8f0;display:flex;align-items:center;justify-content:center;color:#475569;cursor:pointer;"><span class="material-symbols-outlined" style="font-size:18px;">groups</span></div>
                    </div>
                </div>
            </div>
        </div>

        <!-- 3. FAQ with Categories Grid -->
        <div class="faq-categories-grid">
            <!-- Sidebar Categories -->
            <div>
                <div style="font-size: 11px; font-weight: 800; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.8px; margin-bottom: 12px;">CATEGORIES</div>
                
                <ul class="cat-nav-menu">
                    <li><a class="cat-nav-btn active"><span>General</span> <span class="material-symbols-outlined" style="font-size:16px;">info</span></a></li>
                    <li><a class="cat-nav-btn"><span>Privacy & Security</span> <span class="material-symbols-outlined" style="font-size:16px;">lock</span></a></li>
                    <li><a class="cat-nav-btn"><span>Capabilities</span> <span class="material-symbols-outlined" style="font-size:16px;">bolt</span></a></li>
                    <li><a class="cat-nav-btn"><span>Pricing</span> <span class="material-symbols-outlined" style="font-size:16px;">payments</span></a></li>
                </ul>

                <div class="accuracy-callout-box">
                    <h4 style="font-size: 14px; font-weight: 800; margin: 0 0 6px 0;">Medical Accuracy</h4>
                    <p style="font-size: 12px; margin: 0 0 12px 0; line-height: 1.5;">Our models are fine-tuned on peer-reviewed medical literature and clinical guidelines.</p>
                    <a href="About.aspx" style="font-size: 12px; font-weight: 800; color: #0284c7; text-decoration: none;">Learn about our tech &rarr;</a>
                </div>
            </div>

            <!-- FAQ Questions List -->
            <div class="faq-accordion-wrap">
                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>What is MedAssist AI?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        MedAssist AI is an intelligent medical companion designed to help patients manage medications, digitize health records, and synthesize lab results into clear actionable insights.
                    </div>
                </div>

                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>Does it replace doctors?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        No. MedAssist AI works alongside healthcare professionals. It helps organize data and clarify medical jargon to enable richer, more informed conversations with your physician.
                    </div>
                </div>

                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>How are records secured?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        All patient records are encrypted at rest and in transit using 256-bit AES protocol. Data silos strictly adhere to HIPAA and GDPR compliance regulations.
                    </div>
                </div>

                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>Can I upload PDFs?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        Yes! You can upload lab PDFs, clinic visit summaries, and photos of prescriptions directly into your document scanner.
                    </div>
                </div>

                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>Can AI explain reports?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        Yes. Our AI extracts key clinical markers and provides a plain-language summary detailing what each metric means for your routine.
                    </div>
                </div>

                <div class="faq-accordion-item">
                    <button type="button" class="faq-question-btn" onclick="toggleFaq(this);">
                        <span>Is there a free tier?</span>
                        <span class="material-symbols-outlined faq-chevron-icon">expand_more</span>
                    </button>
                    <div class="faq-answer-content">
                        Yes, our core patient features&mdash;including medication tracking and basic report summaries&mdash;are completely free for individual users.
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Vanilla JS for Accordion (same as Home) -->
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
