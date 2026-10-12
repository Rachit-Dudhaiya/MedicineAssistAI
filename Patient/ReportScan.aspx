<%@ Page Title="Report Scanner & Analysis" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ReportScan.aspx.cs" Inherits="MedicineAssistAI.Patient.ReportScan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .scanner-header { margin-bottom: 24px; }
        .scanner-title { font-size: 32px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0; letter-spacing: -0.5px; }
        .scanner-subtitle { font-size: 15px; color: #64748b; margin: 0; }

        .scanner-tabs { display: flex; gap: 32px; border-bottom: 1px solid #e2e8f0; margin-bottom: 28px; overflow-x: auto; -webkit-overflow-scrolling: touch; }
        .scanner-tab { padding: 12px 4px; font-size: 14px; font-weight: 600; color: #64748b; text-decoration: none; position: relative; white-space: nowrap; }
        .scanner-tab.active { color: #0b63e5; font-weight: 700; }
        .scanner-tab.active::after { content: ''; position: absolute; bottom: -1px; left: 0; right: 0; height: 3px; background: #0b63e5; border-radius: 2px; }

        .section-heading-title { font-size: 26px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0; }
        .section-heading-sub { font-size: 14px; color: #64748b; margin: 0 0 28px 0; max-width: 800px; line-height: 1.5; }

        .report-grid { display: grid; grid-template-columns: 360px 1fr; gap: 28px; align-items: start; }

        .upload-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 32px 24px; text-align: center; box-shadow: 0 2px 10px rgba(0,0,0,0.02); margin-bottom: 24px; }
        .upload-icon-circle { width: 54px; height: 54px; background: #eff6ff; border-radius: 50%; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; }

        .recent-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px; }
        .recent-title { font-size: 11px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.8px; margin: 0 0 16px 0; }
        .recent-item { display: flex; align-items: center; justify-content: space-between; padding: 12px; background: #f8fafc; border-radius: 10px; margin-bottom: 10px; text-decoration: none; color: #1e293b; transition: background 0.2s; min-height: 44px; }
        .recent-item:hover { background: #f1f5f9; }

        .extracted-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px; margin-bottom: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .extracted-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; flex-wrap: wrap; gap: 8px; }
        .extracted-title { font-size: 18px; font-weight: 800; color: #0f172a; margin: 0; display: flex; align-items: center; gap: 8px; }

        .lab-table { width: 100%; border-collapse: collapse; font-size: 14px; min-width: 480px; }
        .lab-table th { font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; padding: 12px; text-align: left; border-bottom: 1px solid #e2e8f0; }
        .lab-table td { padding: 14px 12px; border-bottom: 1px solid #f1f5f9; font-weight: 600; }

        .val-normal { color: #16a34a; font-weight: 800; }
        .val-alert { color: #dc2626; font-weight: 800; }

        .ai-analysis-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .ai-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin: 20px 0; }
        .ai-box { background: #f8fafc; border: 1px solid #f1f5f9; border-radius: 14px; padding: 18px; }
        .ai-box-title { font-size: 13px; font-weight: 800; margin: 0 0 8px 0; display: flex; align-items: center; gap: 6px; }

        .disclaimer-card { background: #fef2f2; border: 1px solid #fee2e2; border-radius: 16px; padding: 24px; text-align: center; margin-top: 32px; }
        .disclaimer-title { font-size: 12px; font-weight: 800; color: #dc2626; text-transform: uppercase; letter-spacing: 0.6px; margin: 0 0 8px 0; display: flex; align-items: center; justify-content: center; gap: 6px; }
        .disclaimer-text { font-size: 12px; color: #64748b; line-height: 1.6; margin: 0; max-width: 900px; margin: 0 auto; }

        .btn-select-files { background: #006970; color: #ffffff; border: none; padding: 12px 28px; border-radius: 10px; font-size: 14px; font-weight: 700; cursor: pointer; transition: background 0.2s; display: inline-flex; align-items: center; justify-content: center; gap: 8px; box-shadow: 0 4px 12px rgba(0,105,112,0.2); min-height: 44px; width: 100%; }
        .btn-select-files:hover { background: #00545a; }

        .form-control-custom { width: 100%; min-height: 44px; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; margin-top: 6px; box-sizing: border-box; }
        .error { color: #dc2626; font-size: 12px; font-weight: 600; margin-top: 4px; display: block; }
        .success { color: #16a34a; font-size: 14px; font-weight: 700; margin-bottom: 16px; display: block; text-align: center; }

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
            .report-grid { grid-template-columns: 1fr; }
            .ai-grid { grid-template-columns: 1fr; }
        }

        @media (max-width: 576px) {
            .scanner-title { font-size: 24px; }
            .section-heading-title { font-size: 20px; }
            .upload-card, .recent-card, .extracted-card, .ai-analysis-card, .disclaimer-card { padding: 18px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header Title -->
    <div class="scanner-header">
        <h1 class="scanner-title">Scanner Hub</h1>
        <p class="scanner-subtitle">Instant medicine identification and prescription digitization powered by AI.</p>
    </div>

    <!-- Navigation Tabs -->
    <div class="scanner-tabs">
        <a href="MedicineScan.aspx" class="scanner-tab">Medicine Scanner</a>
        <a href="MedicineScan.aspx" class="scanner-tab">Prescription Digitization</a>
        <a href="ReportScan.aspx" class="scanner-tab active">Report Scanner</a>
    </div>

    <!-- Section Title -->
    <div>
        <h2 class="section-heading-title">Report Scanner & Analysis</h2>
        <p class="section-heading-sub">Upload your clinical laboratory reports for instant AI-driven insights and easy-to-understand breakdowns of your health data.</p>
    </div>

    <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <!-- Main Report Grid -->
    <div class="report-grid">
        <!-- Left Column: Upload & Recent -->
        <div>
            <div class="upload-card">
                <div class="upload-icon-circle">
                    <span class="material-symbols-outlined" style="font-size: 28px;">upload_file</span>
                </div>
                <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">Upload Medical Report</h3>
                <p style="font-size: 13px; color: #64748b; margin: 0 0 20px 0; line-height: 1.5;">Drag and drop your PDF or Image reports (CBC, Liver Function, Lipid Profile, etc.)</p>

                <div style="text-align: left; margin-bottom: 16px;">
                    <label style="font-size: 12px; font-weight: 700; color: #475569;">Report Title / Name (Optional):</label>
                    <asp:TextBox ID="txtReportName" runat="server" CssClass="form-control-custom" placeholder="e.g. CBC Blood Test Jan 2024"></asp:TextBox>
                </div>

                <div style="margin-bottom: 16px;">
                    <asp:FileUpload ID="fileUploadReport" runat="server" CssClass="form-control-custom" />
                    <asp:RequiredFieldValidator ID="reqFile" runat="server" ControlToValidate="fileUploadReport" ErrorMessage="Please select a report file." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                    <asp:CustomValidator ID="cvFile" runat="server" ControlToValidate="fileUploadReport" ErrorMessage="Invalid file type. Only PDF, JPG, and PNG are allowed." CssClass="error" Display="Dynamic" OnServerValidate="cvFile_ServerValidate"></asp:CustomValidator>
                </div>

                <asp:Button ID="btnScan" runat="server" Text="Select Files" CssClass="btn-select-files" OnClick="btnScan_Click" />

                <p style="font-size: 11px; color: #94a3b8; margin: 16px 0 0 0;">Supported: PDF, JPG, PNG (Max 10MB)</p>
            </div>

            <div class="recent-card">
                <div class="recent-title">RECENT ANALYSES</div>
                
                <a href="#" class="recent-item" onclick="alert('Viewing CBC Report'); return false;">
                    <div style="display: flex; align-items: center; gap: 10px;">
                        <span class="material-symbols-outlined" style="color: #0b63e5;">description</span>
                        <div>
                            <div style="font-size: 13px; font-weight: 700;">CBC_Report_Jan2024.pdf</div>
                            <div style="font-size: 11px; color: #64748b;">Analyzed 2 days ago</div>
                        </div>
                    </div>
                    <span class="material-symbols-outlined" style="color: #94a3b8; font-size: 18px;">chevron_right</span>
                </a>

                <a href="#" class="recent-item" onclick="alert('Viewing Lipid Profile'); return false;">
                    <div style="display: flex; align-items: center; gap: 10px;">
                        <span class="material-symbols-outlined" style="color: #0b63e5;">image</span>
                        <div>
                            <div style="font-size: 13px; font-weight: 700;">Lipid_Profile_Dec.jpg</div>
                            <div style="font-size: 11px; color: #64748b;">Analyzed 3 weeks ago</div>
                        </div>
                    </div>
                    <span class="material-symbols-outlined" style="color: #94a3b8; font-size: 18px;">chevron_right</span>
                </a>
            </div>
        </div>

        <!-- Right Column: Extracted Values & AI Analysis -->
        <div>
            <!-- Extracted Values -->
            <div class="extracted-card">
                <div class="extracted-header">
                    <h3 class="extracted-title">
                        <span class="material-symbols-outlined" style="color: #0b63e5;">analytics</span>
                        Extracted Lab Values
                    </h3>
                    <span style="background: #2563eb; color: #ffffff; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 700;">Report: Complete Blood Count</span>
                </div>

                <div class="table-responsive">
                    <table class="lab-table">
                        <thead>
                            <tr>
                                <th>TEST DESCRIPTION</th>
                                <th>VALUE</th>
                                <th>NORMAL RANGE</th>
                            </tr>
                        </thead>
                        <tbody>
                            <tr>
                                <td style="font-weight: 700; color: #1e293b;">Hemoglobin (Hb)</td>
                                <td class="val-normal">14.2 g/dL</td>
                                <td style="color: #64748b;">13.0 - 17.0 g/dL</td>
                            </tr>
                            <tr>
                                <td style="font-weight: 700; color: #1e293b;">Vitamin D (25-OH)</td>
                                <td class="val-alert">12.5 ng/mL</td>
                                <td style="color: #64748b;">30.0 - 100.0 ng/mL</td>
                            </tr>
                            <tr>
                                <td style="font-weight: 700; color: #1e293b;">Total Cholesterol</td>
                                <td class="val-alert">245 mg/dL</td>
                                <td style="color: #64748b;">&lt; 200 mg/dL</td>
                            </tr>
                            <tr>
                                <td style="font-weight: 700; color: #1e293b;">Blood Glucose (Fasting)</td>
                                <td class="val-normal">88 mg/dL</td>
                                <td style="color: #64748b;">70 - 100 mg/dL</td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- AI Health Analysis -->
            <div class="ai-analysis-card">
                <div style="display: flex; align-items: center; justify-content: space-between;">
                    <div>
                        <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; display: flex; align-items: center; gap: 8px;">
                            <span class="material-symbols-outlined" style="color: #0b63e5;">auto_awesome</span>
                            AI Health Analysis
                        </h3>
                        <p style="font-size: 12px; color: #64748b; margin: 0;">Clinical Insights powered by MedAssist-v4</p>
                    </div>
                </div>

                <div class="ai-grid">
                    <div class="ai-box">
                        <div class="ai-box-title" style="color: #16a34a;">
                            <span class="material-symbols-outlined" style="font-size: 18px;">check_circle</span>
                            Normal Findings
                        </div>
                        <p style="font-size: 12px; color: #475569; line-height: 1.5; margin: 0;">Iron levels and RBC count indicate healthy oxygen transport. Glucose levels suggest stable insulin sensitivity.</p>
                    </div>

                    <div class="ai-box">
                        <div class="ai-box-title" style="color: #dc2626;">
                            <span class="material-symbols-outlined" style="font-size: 18px;">warning</span>
                            Critical Concerns
                        </div>
                        <p style="font-size: 12px; color: #475569; line-height: 1.5; margin: 0;">Significant Vitamin D deficiency detected. Elevated cholesterol levels may indicate a risk for cardiovascular stress.</p>
                    </div>

                    <div class="ai-box">
                        <div class="ai-box-title" style="color: #0b63e5;">
                            <span class="material-symbols-outlined" style="font-size: 18px;">lightbulb</span>
                            Action Plan
                        </div>
                        <p style="font-size: 12px; color: #475569; line-height: 1.5; margin: 0 0 6px 0;"><span class="material-symbols-outlined" style="font-size:15px;vertical-align:middle;color:#d97706;margin-right:4px;">wb_sunny</span>Increased sun exposure &amp; supplements.</p>
                        <p style="font-size: 12px; color: #475569; line-height: 1.5; margin: 0;"><span class="material-symbols-outlined" style="font-size:15px;vertical-align:middle;color:#0b63e5;margin-right:4px;">directions_run</span>30 min cardio daily for heart health.</p>
                    </div>
                </div>

                <div style="text-align: right;">
                    <a href="#" onclick="alert('Downloading Full AI Report...'); return false;" style="font-size: 13px; font-weight: 700; color: #0b63e5; text-decoration: none; display: inline-flex; align-items: center; gap: 4px;">
                        <span>Download Full AI Report</span>
                        <span class="material-symbols-outlined" style="font-size: 18px;">download</span>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <!-- Medical Disclaimer -->
    <div class="disclaimer-card">
        <div class="disclaimer-title">
            <span class="material-symbols-outlined" style="font-size: 18px;">medical_services</span>
            MEDICAL DISCLAIMER
        </div>
        <p class="disclaimer-text">
            This AI-generated analysis is for informational purposes only and does not constitute professional medical advice, diagnosis, or treatment. Always seek the advice of your physician or other qualified health provider with any questions you may have regarding a medical condition. Never disregard professional medical advice or delay in seeking it because of something you have read on this platform. MedAssist AI is an assistant tool and is not intended to replace human clinical judgment.
        </p>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size:26px;">smart_toy</span>
    </a>
</asp:Content>

