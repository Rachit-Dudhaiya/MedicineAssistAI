<%@ Page Title="Medicine Scanner" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MedicineScan.aspx.cs" Inherits="MedicineAssistAI.Patient.MedicineScan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .scanner-header { margin-bottom: 24px; }
        .scanner-title { font-size: 32px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0; letter-spacing: -0.5px; }
        .scanner-subtitle { font-size: 15px; color: #64748b; margin: 0; }

        .scanner-tabs { display: flex; gap: 32px; border-bottom: 1px solid #e2e8f0; margin-bottom: 28px; overflow-x: auto; -webkit-overflow-scrolling: touch; }
        .scanner-tab { padding: 12px 4px; font-size: 14px; font-weight: 600; color: #64748b; text-decoration: none; position: relative; white-space: nowrap; }
        .scanner-tab.active { color: #0b63e5; font-weight: 700; }
        .scanner-tab.active::after { content: ''; position: absolute; bottom: -1px; left: 0; right: 0; height: 3px; background: #0b63e5; border-radius: 2px; }

        .scan-grid { display: grid; grid-template-columns: 1fr 380px; gap: 28px; align-items: start; }

        .camera-box { background: #847a76; border-radius: 16px; padding: 54px 24px; text-align: center; color: #ffffff; position: relative; margin-bottom: 20px; box-shadow: 0 4px 14px rgba(0,0,0,0.06); }
        .camera-icon-wrap { width: 56px; height: 56px; background: rgba(255,255,255,0.2); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; }
        .camera-title { font-size: 20px; font-weight: 800; margin: 0 0 6px 0; }
        .camera-sub { font-size: 13px; color: #e2e8f0; margin: 0; }

        .camera-actions { display: flex; gap: 12px; align-items: center; justify-content: center; }
        .btn-take-photo { background: #006970; color: #ffffff; border: none; padding: 12px 28px; border-radius: 10px; font-size: 14px; font-weight: 700; display: inline-flex; align-items: center; gap: 8px; cursor: pointer; transition: background 0.2s; box-shadow: 0 4px 12px rgba(0,105,112,0.2); min-height: 44px; }
        .btn-take-photo:hover { background: #00545a; }
        .btn-flash { width: 44px; height: 44px; border-radius: 10px; border: 1px solid #e2e8f0; background: #ffffff; color: #0b63e5; display: flex; align-items: center; justify-content: center; cursor: pointer; }

        .dropzone-box { border: 2px dashed #93c5fd; background: #f0f7ff; border-radius: 16px; padding: 36px 24px; text-align: center; transition: all 0.2s; }
        .dropzone-box:hover { border-color: #0b63e5; background: #e0f2fe; }

        .result-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 28px; box-shadow: 0 4px 14px rgba(0,0,0,0.02); }
        .result-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; }
        .result-title { font-size: 20px; font-weight: 800; color: #0f172a; margin: 0; }
        .match-badge { background: #dcfce7; color: #15803d; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 800; display: inline-flex; align-items: center; gap: 4px; }

        .med-name { font-size: 20px; font-weight: 800; color: #0b63e5; margin: 0 0 20px 0; }
        .meta-row { display: grid; grid-template-columns: 1fr 1fr; gap: 16px; margin-bottom: 20px; }
        .meta-label { font-size: 10px; font-weight: 800; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.6px; margin-bottom: 4px; }
        .meta-val { font-size: 14px; font-weight: 800; color: #0f172a; }

        .uses-box { background: #f0f4ff; border-radius: 12px; padding: 16px; margin-bottom: 20px; }
        .uses-title { font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; margin-bottom: 8px; }
        .uses-text { font-size: 12px; color: #334155; line-height: 1.5; margin: 0; }

        .side-effects-title { font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; margin-bottom: 10px; }
        .side-effects-list { list-style: none; padding: 0; margin: 0 0 24px 0; display: flex; flex-direction: column; gap: 8px; font-size: 12px; color: #475569; }
        .side-effects-list li { display: flex; align-items: center; gap: 6px; }
        .side-effects-list li::before { content: ''; width: 6px; height: 6px; border-radius: 50%; background: #ef4444; display: inline-block; }

        .btn-add-medicine { width: 100%; min-height: 44px; background: #0b63e5; color: #ffffff; border: none; padding: 14px; border-radius: 12px; font-size: 14px; font-weight: 700; display: flex; align-items: center; justify-content: center; gap: 8px; cursor: pointer; transition: background 0.2s; text-decoration: none; box-shadow: 0 4px 12px rgba(11,99,229,0.25); }
        .btn-add-medicine:hover { background: #084db8; }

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
            .scan-grid { grid-template-columns: 1fr; }
        }

        @media (max-width: 576px) {
            .scanner-title { font-size: 24px; }
            .camera-box { padding: 36px 16px; }
            .camera-actions { flex-direction: column; width: 100%; }
            .btn-take-photo { width: 100%; justify-content: center; }
            .btn-flash { width: 100%; }
            .meta-row { grid-template-columns: 1fr; gap: 8px; }
            .result-card { padding: 20px; }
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
        <a href="MedicineScan.aspx" class="scanner-tab active">Medicine Scanner</a>
        <a href="MedicineScan.aspx" class="scanner-tab">Prescription Digitization</a>
        <a href="ReportScan.aspx" class="scanner-tab">Report Scanner</a>
    </div>

    <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <!-- Main Content Grid -->
    <div class="scan-grid">
        <!-- Left Side: Camera & Upload -->
        <div>
            <!-- Camera Preview Box -->
            <div class="camera-box">
                <div class="camera-icon-wrap">
                    <span class="material-symbols-outlined" style="font-size: 32px; color: #ffffff;">photo_camera</span>
                </div>
                <h3 class="camera-title">Camera Active</h3>
                <p class="camera-sub">Point your camera at the medicine label</p>
            </div>

            <!-- Action Buttons below Camera -->
            <div class="camera-actions" style="margin-bottom: 24px;">
                <button type="button" class="btn-take-photo" onclick="document.getElementById('<%= fileUploadMedicine.ClientID %>').click();">
                    <span class="material-symbols-outlined">photo_camera</span>
                    <span>Take Photo</span>
                </button>
                <button type="button" class="btn-flash" title="Toggle Flash">
                    <span class="material-symbols-outlined">bolt</span>
                </button>
            </div>

            <!-- Dropzone Box -->
            <div class="dropzone-box">
                <div style="width: 48px; height: 48px; background: #dbeafe; border-radius: 50%; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin: 0 auto 12px;">
                    <span class="material-symbols-outlined" style="font-size: 28px;">cloud_upload</span>
                </div>
                <h4 style="font-size: 15px; font-weight: 700; color: #1e293b; margin: 0 0 4px 0;">Drag & drop medicine photos here</h4>
                <p style="font-size: 12px; color: #64748b; margin: 0 0 16px 0;">Supports JPG, PNG (Max 10MB)</p>
                <a href="javascript:void(0);" onclick="document.getElementById('<%= fileUploadMedicine.ClientID %>').click();" style="font-size:13px;font-weight:700;color:#0b63e5;text-decoration:none;">Browse Files</a>

                <div style="max-width: 320px; margin: 16px auto 0; text-align: left;">
                    <div style="margin-bottom: 12px;">
                        <label style="font-size: 12px; font-weight: 700; color: #475569;">Medicine Name (Optional):</label>
                        <asp:TextBox ID="txtMedicineName" runat="server" CssClass="form-control-custom" placeholder="e.g. Lipitor (Atorvastatin)"></asp:TextBox>
                    </div>

                    <div style="margin-bottom: 16px;">
                        <asp:FileUpload ID="fileUploadMedicine" runat="server" CssClass="form-control-custom" />
                        <asp:RequiredFieldValidator ID="reqFile" runat="server" ControlToValidate="fileUploadMedicine" ErrorMessage="Please select a file to upload." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="cvFile" runat="server" ControlToValidate="fileUploadMedicine" ErrorMessage="Invalid file type. Only .jpg, .jpeg, and .png are allowed." CssClass="error" Display="Dynamic" OnServerValidate="cvFile_ServerValidate"></asp:CustomValidator>
                    </div>

                    <asp:Button ID="btnScan" runat="server" Text="Upload & Scan Medicine" CssClass="btn-add-medicine" OnClick="btnScan_Click" />
                </div>
            </div>
        </div>

        <!-- Right Side: Scan Result -->
        <div class="result-card">
            <div class="result-header">
                <h3 class="result-title">Scan Result</h3>
                <span class="match-badge">
                    <span class="material-symbols-outlined" style="font-size: 16px;">check_circle</span>
                    98.4% Match
                </span>
            </div>

            <div class="med-name">Lipitor (Atorvastatin)</div>

            <div class="meta-row">
                <div>
                    <div class="meta-label">MANUFACTURER</div>
                    <div class="meta-val">Pfizer Inc.</div>
                </div>
                <div>
                    <div class="meta-label">DOSE TYPE</div>
                    <div class="meta-val">Tablet (20mg)</div>
                </div>
            </div>

            <div class="uses-box">
                <div class="uses-title">PRIMARY USES</div>
                <p class="uses-text">Used to treat high cholesterol and to lower the risk of stroke, heart attack, or other heart complications in people with type 2 diabetes.</p>
            </div>

            <div>
                <div class="side-effects-title">COMMON SIDE EFFECTS</div>
                <ul class="side-effects-list">
                    <li>Muscle pain or weakness</li>
                    <li>Mild nausea or stomach pain</li>
                    <li>Unusual tiredness</li>
                </ul>
            </div>

            <button type="button" class="btn-add-medicine" onclick="alert('Medicine saved to your digital cabinet!');">
                <span class="material-symbols-outlined">add_circle</span>
                <span>Add to My Medicines</span>
            </button>
        </div>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size:26px;">smart_toy</span>
    </a>
</asp:Content>

