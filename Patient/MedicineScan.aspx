<%@ Page Title="Medicine Scanner" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MedicineScan.aspx.cs" Inherits="MedicineAssistAI.Patient.MedicineScan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .scanner-header { margin-bottom: 24px; }
        .scanner-title { font-size: 32px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0; letter-spacing: -0.5px; }
        .scanner-subtitle { font-size: 15px; color: #64748b; margin: 0; }

        .scanner-tabs { display: flex; gap: 32px; border-bottom: 1px solid #e2e8f0; margin-bottom: 28px; overflow-x: auto; overflow-y: hidden; -webkit-overflow-scrolling: touch; }
        .scanner-tab { padding: 12px 4px; font-size: 14px; font-weight: 600; color: #64748b; text-decoration: none; position: relative; white-space: nowrap; }
        .scanner-tab.active { color: #0b63e5; font-weight: 700; }
        .scanner-tab.active::after { content: ''; position: absolute; bottom: 0; left: 0; right: 0; height: 3px; background: #0b63e5; border-radius: 2px; }

        .scan-grid { display: grid; grid-template-columns: 1fr 440px; gap: 28px; align-items: start; }

        .camera-box { background: #847a76; border-radius: 16px; padding: 54px 24px; text-align: center; color: #ffffff; position: relative; margin-bottom: 20px; box-shadow: 0 4px 14px rgba(0,0,0,0.06); }
        .camera-icon-wrap { width: 56px; height: 56px; background: rgba(255,255,255,0.2); border-radius: 50%; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; }
        .camera-title { font-size: 20px; font-weight: 800; margin: 0 0 6px 0; }
        .camera-sub { font-size: 13px; color: #e2e8f0; margin: 0; }

        .camera-actions { display: flex; gap: 12px; align-items: center; justify-content: center; }
        .btn-take-photo { background: linear-gradient(90deg, #0b63e5 0%, #0e7c6b 100%); color: #ffffff; border: none; padding: 14px 28px; border-radius: 10px; font-size: 15px; font-weight: 700; display: inline-flex; align-items: center; justify-content: center; gap: 8px; cursor: pointer; transition: filter 0.2s; box-shadow: 0 4px 12px rgba(11,99,229,0.25); min-height: 52px; flex: 1; }
        .btn-take-photo:hover { filter: brightness(1.08); }
        .btn-flash-icon { background: transparent; border: none; color: #0b63e5; width: 44px; min-height: 52px; display: inline-flex; align-items: center; justify-content: center; cursor: pointer; border-radius: 10px; flex-shrink: 0; }
        .btn-flash-icon:hover { background: #eff6ff; }
        .btn-flash-icon.flash-on { color: #f59e0b; }
        .cam-card { background: #ffffff; border: 1px solid #eef2f7; border-radius: 20px; padding: 20px; box-shadow: 0 4px 14px rgba(0,0,0,0.04); margin-bottom: 20px; }
        .cam-card .camera-box { margin-bottom: 16px; }
        .btn-flash { width: 44px; height: 44px; border-radius: 10px; border: 1px solid #e2e8f0; background: #ffffff; color: #0b63e5; display: flex; align-items: center; justify-content: center; cursor: pointer; }
        .btn-flash-wide { min-height: 44px; border-radius: 10px; border: 1px solid #e2e8f0; background: #ffffff; color: #0b63e5; display: inline-flex; align-items: center; justify-content: center; gap: 8px; cursor: pointer; padding: 12px 20px; font-size: 14px; font-weight: 700; }
        .btn-flash-wide:hover { border-color: #0b63e5; background: #eff6ff; }

        .btn-choose-photo { background: #ffffff; color: #0b63e5; border: 2px solid #0b63e5; padding: 12px 28px; border-radius: 10px; font-size: 14px; font-weight: 700; display: inline-flex; align-items: center; justify-content: center; gap: 8px; cursor: pointer; transition: all 0.2s; min-height: 48px; margin-top: 4px; }
        .btn-choose-photo:hover { background: #0b63e5; color: #ffffff; }
        #imgPreview { max-width: 100%; max-height: 220px; border-radius: 12px; margin: 12px auto 4px; border: 1px solid #e2e8f0; }
        #fileMeta { font-size: 12px; color: #475569; font-weight: 600; margin-top: 6px; display: none; }
        .dropzone-dragover { border-color: #0b63e5 !important; background: #e0f2fe !important; }

        .dropzone-box { border: 2px dashed #b9cdf3; background: #ffffff; border-radius: 16px; padding: 36px 24px; text-align: center; transition: all 0.2s; }
        .dropzone-box:hover { border-color: #0b63e5; background: #f8fbff; }

        .result-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 26px; box-shadow: 0 4px 16px rgba(15,23,42,0.04); }
        .result-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 12px; flex-wrap: wrap; gap: 8px; }
        .result-title { font-size: 20px; font-weight: 800; color: #0f172a; margin: 0; }
        .match-badge { background: #ecfdf5; color: #059669; padding: 4px 12px; border-radius: 20px; font-size: 11px; font-weight: 800; display: inline-flex; align-items: center; gap: 4px; border: 1px solid #a7f3d0; }
        .match-badge-error { background: #fef2f2 !important; color: #dc2626 !important; border-color: #fecaca !important; }

        .med-name { font-size: 22px; font-weight: 800; color: #0b63e5; margin: 0 0 14px 0; display: block; line-height: 1.25; }
        .med-name.text-error { color: #dc2626 !important; }

        .scan-alert-error {
            background: #fef2f2;
            border: 1px solid #fecaca;
            border-left: 5px solid #dc2626;
            border-radius: 12px;
            padding: 16px 20px;
            margin-bottom: 24px;
            box-shadow: 0 4px 12px rgba(220, 38, 38, 0.08);
        }
        .scan-alert-success {
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-left: 5px solid #16a34a;
            border-radius: 12px;
            padding: 14px 18px;
            margin-bottom: 24px;
            box-shadow: 0 4px 12px rgba(22, 163, 74, 0.08);
        }

        .specs-bar { display: flex; gap: 10px; margin-bottom: 18px; flex-wrap: wrap; }
        .spec-chip { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 8px 12px; flex: 1; min-width: 140px; }
        .spec-label { font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.5px; display: block; margin-bottom: 2px; }
        .spec-val { font-size: 13px; font-weight: 700; color: #1e293b; display: block; }

        .patient-section { margin-bottom: 18px; }
        .section-badge { display: inline-flex; align-items: center; gap: 6px; font-size: 11px; font-weight: 800; text-transform: uppercase; letter-spacing: 0.5px; padding: 4px 10px; border-radius: 6px; margin-bottom: 8px; }
        .section-badge .material-symbols-outlined { font-size: 15px; }

        .badge-blue { background: #eff6ff; color: #1d4ed8; }
        .badge-green { background: #f0fdf4; color: #15803d; }
        .badge-purple { background: #faf5ff; color: #7e22ce; }
        .badge-slate { background: #f1f5f9; color: #475569; }

        .patient-primary-text { font-size: 14px; font-weight: 700; color: #0f172a; line-height: 1.5; margin-bottom: 4px; }
        .patient-secondary-text { font-size: 13px; color: #475569; line-height: 1.5; }

        .condition-pills-wrap { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 4px; }
        .condition-pill { display: inline-flex; align-items: center; gap: 6px; background: #f0fdf4; border: 1px solid #bbf7d0; color: #166534; padding: 6px 12px; border-radius: 20px; font-size: 12px; font-weight: 700; }

        .dosage-grid { display: flex; flex-direction: column; gap: 8px; }
        .dosage-card { display: flex; align-items: flex-start; gap: 12px; background: #faf5ff; border: 1px solid #f3e8ff; border-radius: 10px; padding: 10px 12px; }
        .dosage-icon { font-size: 20px; line-height: 1; flex-shrink: 0; margin-top: 1px; }
        .dosage-info { flex: 1; }
        .dosage-title { font-size: 11px; font-weight: 800; color: #6b21a8; text-transform: uppercase; letter-spacing: 0.4px; display: block; margin-bottom: 2px; }
        .dosage-detail { font-size: 13px; font-weight: 600; color: #1e293b; line-height: 1.4; display: block; }

        .side-effects-container { background: #f8fafc; border: 1px solid #f1f5f9; border-radius: 10px; padding: 10px 14px; }
        .friendly-side-list { list-style: none; padding: 0; margin: 0; display: flex; flex-direction: column; gap: 6px; }
        .friendly-side-list li { display: flex; align-items: center; gap: 8px; font-size: 12px; color: #334155; line-height: 1.4; }
        .friendly-side-list li::before { content: '\2022'; color: #f59e0b; font-size: 18px; line-height: 0; }

        .safety-card { background: #fffbeb; border: 1px solid #fef3c7; border-left: 4px solid #f59e0b; border-radius: 12px; padding: 14px 16px; margin-bottom: 18px; }
        .safety-header { display: flex; align-items: center; gap: 6px; font-size: 11px; font-weight: 800; color: #92400e; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 10px; }
        .safety-list { display: flex; flex-direction: column; gap: 8px; }
        .safety-item { display: flex; align-items: flex-start; gap: 8px; font-size: 12px; color: #78350f; line-height: 1.45; }
        .safety-bullet { font-weight: 800; flex-shrink: 0; }

        .ocr-accordion { border: 1px solid #e2e8f0; border-radius: 10px; margin-bottom: 18px; background: #ffffff; }
        .ocr-accordion summary { padding: 10px 14px; font-size: 12px; font-weight: 700; color: #64748b; cursor: pointer; background: #f8fafc; user-select: none; display: flex; align-items: center; justify-content: space-between; border-radius: 9px; }
        .ocr-accordion summary:hover { background: #f1f5f9; color: #0b63e5; }
        .ocr-accordion-body { padding: 14px; border-top: 1px solid #e2e8f0; }

        .detected-lines-list { list-style: none; padding: 0; margin: 0 0 10px 0; display: flex; flex-direction: column; gap: 6px; font-size: 12px; color: #475569; }
        .detected-lines-list li { display: flex; align-items: center; gap: 6px; }
        .detected-lines-list li::before { content: ''; width: 6px; height: 6px; border-radius: 50%; background: #0b63e5; display: inline-block; flex-shrink: 0; }

        .empty-hint { font-size: 12px; color: #94a3b8; font-style: italic; }

        .btn-add-medicine { width: 100%; min-height: 44px; background: #0b63e5; color: #ffffff; border: none; padding: 14px; border-radius: 12px; font-size: 14px; font-weight: 700; display: flex; align-items: center; justify-content: center; gap: 8px; cursor: pointer; transition: background 0.2s; text-decoration: none; box-shadow: 0 4px 12px rgba(11,99,229,0.25); }
        .btn-add-medicine:hover { background: #084db8; }

        .cabinet-feedback-success { background: #d1fae5; color: #065f46; border: 1px solid #a7f3d0; border-radius: 10px; padding: 12px 16px; font-size: 13px; margin-top: 14px; display: block; text-align: center; }
        .cabinet-feedback-error { background: #fee2e2; color: #991b1b; border: 1px solid #fecaca; border-radius: 10px; padding: 12px 16px; font-size: 13px; margin-top: 14px; display: block; text-align: center; }

        .form-control-custom { width: 100%; min-height: 44px; padding: 10px 14px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; margin-top: 6px; box-sizing: border-box; }
        .ocr-text-box { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 8px; padding: 12px; font-size: 12px; color: #334155; line-height: 1.6; max-height: 180px; overflow-y: auto; white-space: normal; word-wrap: break-word; }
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
            .camera-actions { width: 100%; }
            .btn-take-photo { justify-content: center; }
            .cam-card { padding: 14px; }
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
        <a href="ReportScan.aspx" class="scanner-tab">Report Scanner</a>
    </div>

    <asp:ValidationSummary ID="valSummary" runat="server" ValidationGroup="ScanMedGroup" CssClass="error" HeaderText="Please fix the following errors:" />
    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <!-- Main Content Grid -->
    <div class="scan-grid">
        <!-- Left Side: Camera & Upload -->
        <div>
            <!-- Camera Card (matches design) -->
            <div class="cam-card">
            <!-- Live Camera Preview Box -->
            <div class="camera-box" id="cameraBox">
                <div id="cameraPlaceholder">
                    <div class="camera-icon-wrap">
                        <span class="material-symbols-outlined" style="font-size: 32px; color: #ffffff;">photo_camera</span>
                    </div>
                    <h3 class="camera-title">Camera Off</h3>
                    <p class="camera-sub">Start the camera to preview, or upload a photo below</p>
                </div>
                <video id="cameraVideo" playsinline muted autoplay style="display:none;width:100%;border-radius:12px;max-height:320px;background:#000;"></video>
                <canvas id="cameraCanvas" style="display:none;"></canvas>
                <p id="cameraError" class="error" style="display:none;color:#fecaca;margin:12px 0 0 0;"></p>
                <button type="button" id="btnCameraApp" class="btn-flash-wide" style="display:none;margin:12px auto 0;" onclick="openCameraApp();">
                    <span class="material-symbols-outlined">photo_camera</span>
                    <span>Open Camera App</span>
                </button>
                <input type="file" id="cameraFallbackInput" accept="image/*" capture="environment" style="display:none;" />
            </div>

            <!-- Camera Action Buttons -->
            <div class="camera-actions">
                <button type="button" id="btnStartCamera" class="btn-take-photo" onclick="startCamera();">
                    <span class="material-symbols-outlined">videocam</span>
                    <span>Start Camera</span>
                </button>
                <button type="button" id="btnCapture" class="btn-take-photo" style="display:none;" onclick="capturePhoto();">
                    <span class="material-symbols-outlined">photo_camera</span>
                    <span>Capture Photo</span>
                </button>
                <button type="button" id="btnRetake" class="btn-flash-wide" style="display:none;" onclick="retakePhoto();">
                    <span class="material-symbols-outlined">refresh</span>
                    <span>Retake</span>
                </button>
                <button type="button" id="btnStopCamera" class="btn-flash-wide" style="display:none;" onclick="stopCamera();">
                    <span class="material-symbols-outlined">close</span>
                    <span>Close</span>
                </button>
                <button type="button" id="btnFlash" class="btn-flash-icon" title="Toggle Flash" onclick="toggleFlash();">
                    <span class="material-symbols-outlined" style="font-size:26px;">bolt</span>
                </button>
            </div>
            </div><!-- /cam-card -->

            <!-- Upload / Dropzone Box -->
            <div class="dropzone-box" id="dropzoneBox">
                <div style="width: 48px; height: 48px; background: #dbeafe; border-radius: 50%; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin: 0 auto 12px;">
                    <span class="material-symbols-outlined" style="font-size: 28px;">cloud_upload</span>
                </div>
                <h4 style="font-size: 15px; font-weight: 700; color: #1e293b; margin: 0 0 4px 0;">Drag &amp; drop medicine photos here</h4>
                <p style="font-size: 12px; color: #64748b; margin: 0 0 16px 0;">Supports JPG, PNG (Max 10MB)</p>
                <div>
                    <button type="button" class="btn-choose-photo" onclick="document.getElementById('<%= fileUploadMedicine.ClientID %>').click();">
                        <span class="material-symbols-outlined">folder_open</span>
                        <span>Choose Photo</span>
                    </button>
                </div>
                <span id="clientFileError" class="error" style="display:none;margin-top:8px;"></span>
                <img id="imgPreview" alt="Selected photo preview" style="display:none;" />
                <div id="fileMeta"></div>

                <div style="max-width: 320px; margin: 16px auto 0; text-align: left;">
                    <div style="margin-bottom: 16px;">
                        <asp:FileUpload ID="fileUploadMedicine" runat="server" style="display:none;" />
                        <asp:RequiredFieldValidator ID="reqFile" runat="server" ControlToValidate="fileUploadMedicine" ValidationGroup="ScanMedGroup" ErrorMessage="Please select a file to upload." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                        <asp:CustomValidator ID="cvFile" runat="server" ControlToValidate="fileUploadMedicine" ValidationGroup="ScanMedGroup" ErrorMessage="Invalid file type. Only .jpg, .jpeg, and .png are allowed." CssClass="error" Display="Dynamic" OnServerValidate="cvFile_ServerValidate"></asp:CustomValidator>
                    </div>

                    <asp:Button ID="btnScan" runat="server" Text="Upload & Scan Medicine" CssClass="btn-add-medicine" ValidationGroup="ScanMedGroup" OnClick="btnScan_Click" />
                </div>
            </div>
        </div>

        <!-- Right Side: Scan Result (Patient-Friendly & Clear Details) -->
        <div class="result-card">
            <div class="result-header">
                <h3 class="result-title">Scan Result</h3>
                <span id="badgeWrapper" runat="server" class="match-badge">
                    <span id="badgeIcon" runat="server" class="material-symbols-outlined" style="font-size: 16px;">verified</span>
                    <asp:Label ID="lblMatchBadge" runat="server" Text="Awaiting scan"></asp:Label>
                </span>
            </div>

            <asp:Label ID="lblResultMedName" runat="server" CssClass="med-name" Text="Upload a medicine photo to view details"></asp:Label>

            <!-- Key Specs Chips -->
            <div class="specs-bar">
                <div class="spec-chip">
                    <span class="spec-label">Standard</span>
                    <span class="spec-val"><asp:Label ID="lblManufacturer" runat="server" Text="--"></asp:Label></span>
                </div>
                <div class="spec-chip">
                    <span class="spec-label">Form &amp; Strength</span>
                    <span class="spec-val"><asp:Label ID="lblDoseType" runat="server" Text="--"></asp:Label></span>
                </div>
            </div>

            <!-- Primary Uses (What it does in simple terms) -->
            <div class="patient-section">
                <div class="section-badge badge-blue">
                    <span class="material-symbols-outlined">medical_services</span>
                    <span>What this medicine does</span>
                </div>
                <div class="patient-primary-text">
                    <asp:Literal ID="litPrimaryUses" runat="server" Text="Upload a medicine label to see clear explanations of what it does."></asp:Literal>
                </div>
                <div class="patient-secondary-text">
                    <asp:Literal ID="litSimpleExplanation" runat="server" Text=""></asp:Literal>
                </div>
            </div>

            <!-- Conditions Treated / When to Use (Visual Tag Badges) -->
            <div class="patient-section">
                <div class="section-badge badge-green">
                    <span class="material-symbols-outlined">check_circle</span>
                    <span>Common conditions it treats</span>
                </div>
                <div class="condition-pills-wrap">
                    <asp:Literal ID="litConditionPills" runat="server" Text="<span class='empty-hint'>Conditions will appear as easy-to-read badges after scanning.</span>"></asp:Literal>
                </div>
            </div>

            <!-- How to Take (Simple 3-Point Guide) -->
            <div class="patient-section">
                <div class="section-badge badge-purple">
                    <span class="material-symbols-outlined">schedule</span>
                    <span>How to take safely</span>
                </div>
                <div class="dosage-grid">
                    <div class="dosage-card">
                        <span class="material-symbols-outlined dosage-icon" style="color: #7e22ce;">schedule</span>
                        <div class="dosage-info">
                            <span class="dosage-title">How often</span>
                            <span class="dosage-detail"><asp:Literal ID="litDoseFrequency" runat="server" Text="--"></asp:Literal></span>
                        </div>
                    </div>
                    <div class="dosage-card">
                        <span class="material-symbols-outlined dosage-icon" style="color: #7e22ce;">restaurant</span>
                        <div class="dosage-info">
                            <span class="dosage-title">With food</span>
                            <span class="dosage-detail"><asp:Literal ID="litDoseMeal" runat="server" Text="--"></asp:Literal></span>
                        </div>
                    </div>
                    <div class="dosage-card">
                        <span class="material-symbols-outlined dosage-icon" style="color: #dc2626;">block</span>
                        <div class="dosage-info">
                            <span class="dosage-title">Daily limit</span>
                            <span class="dosage-detail"><asp:Literal ID="litDoseMax" runat="server" Text="--"></asp:Literal></span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Common Side Effects (Reassuring & Clean) -->
            <div class="patient-section">
                <div class="section-badge badge-slate">
                    <span class="material-symbols-outlined">info</span>
                    <span>Possible side effects</span>
                </div>
                <div class="side-effects-container">
                    <asp:Literal ID="litSideEffects" runat="server" Text="<span class='empty-hint'>Possible side effects will show here.</span>"></asp:Literal>
                </div>
            </div>

            <!-- Important Safety Reminders -->
            <div class="safety-card">
                <div class="safety-header">
                    <span class="material-symbols-outlined" style="color:#d97706;font-size:18px;">shield</span>
                    <span>Important Safety Tips</span>
                </div>
                <div class="safety-list">
                    <asp:Literal ID="litPrecautions" runat="server" Text="<span class='empty-hint'>Safety warnings and contraindications will appear here.</span>"></asp:Literal>
                </div>
            </div>

            <!-- Collapsible Raw OCR Verification Section -->
            <details class="ocr-accordion">
                <summary>
                    <span>View original scanned label text (OCR)</span>
                    <span class="material-symbols-outlined" style="font-size:18px;">expand_more</span>
                </summary>
                <div class="ocr-accordion-body">
                    <div style="margin-bottom: 12px;">
                        <div class="meta-label">TOP DETECTED LINES (OCR)</div>
                        <asp:Literal ID="litResultCandidates" runat="server" Text="<p style='font-size:12px;color:#94a3b8;margin:0;'>Detected lines will appear here.</p>"></asp:Literal>
                    </div>
                    <div>
                        <div class="meta-label">RAW EXTRACTED TEXT</div>
                        <div class="ocr-text-box">
                            <asp:Literal ID="litResultOcrText" runat="server" Text="Extracted text will appear here."></asp:Literal>
                        </div>
                    </div>
                </div>
            </details>

            <asp:HiddenField ID="hdnScannedMedName" runat="server" />
            <asp:HiddenField ID="hdnScannedDose" runat="server" />

            <asp:Button ID="btnAddCabinet" runat="server" CssClass="btn-add-medicine" Text="Add to My Medicines" CausesValidation="false" OnClick="btnAddCabinet_Click" />
            <asp:Label ID="lblCabinetFeedback" runat="server" Visible="false"></asp:Label>
        </div>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size:26px;">smart_toy</span>
    </a>

    <script>
        var medStream = null;
        var medFileInputId = '<%= fileUploadMedicine.ClientID %>';

        function setClientError(msg) {
            var e = document.getElementById('clientFileError');
            if (!msg) { e.style.display = 'none'; e.textContent = ''; }
            else { e.textContent = msg; e.style.display = 'block'; }
        }

        function isValidImage(file) {
            if (!/(\.jpg|\.jpeg|\.png)$/i.test(file.name)) {
                setClientError('Invalid file type. Only .jpg, .jpeg and .png are allowed.');
                return false;
            }
            if (file.size > 10 * 1024 * 1024) {
                setClientError('File is too large. Maximum size is 10MB.');
                return false;
            }
            setClientError(null);
            return true;
        }

        function showPreview(file) {
            var img = document.getElementById('imgPreview');
            var meta = document.getElementById('fileMeta');
            var reader = new FileReader();
            reader.onload = function (ev) { img.src = ev.target.result; img.style.display = 'block'; };
            reader.readAsDataURL(file);
            meta.textContent = file.name + ' (' + Math.max(1, Math.round(file.size / 1024)) + ' KB) - ready to scan';
            meta.style.display = 'block';
        }

        function clearSelection() {
            var fi = document.getElementById(medFileInputId);
            fi.value = '';
            document.getElementById('imgPreview').style.display = 'none';
            document.getElementById('fileMeta').style.display = 'none';
        }

        function bindFileInput() {
            var fi = document.getElementById(medFileInputId);
            fi.setAttribute('accept', 'image/*');
            fi.addEventListener('change', function () {
                if (fi.files && fi.files.length > 0) {
                    if (!isValidImage(fi.files[0])) { clearSelection(); return; }
                    showPreview(fi.files[0]);
                }
            });
        }

        function bindDropzone() {
            var dz = document.getElementById('dropzoneBox');
            var fi = document.getElementById(medFileInputId);
            ['dragenter', 'dragover'].forEach(function (evt) {
                dz.addEventListener(evt, function (e) { e.preventDefault(); dz.classList.add('dropzone-dragover'); });
            });
            ['dragleave', 'drop'].forEach(function (evt) {
                dz.addEventListener(evt, function (e) { e.preventDefault(); dz.classList.remove('dropzone-dragover'); });
            });
            dz.addEventListener('drop', function (e) {
                if (e.dataTransfer.files && e.dataTransfer.files.length > 0) {
                    if (!isValidImage(e.dataTransfer.files[0])) return;
                    fi.files = e.dataTransfer.files;
                    showPreview(e.dataTransfer.files[0]);
                }
            });
        }

        function toggleCamButtons(live) {
            document.getElementById('btnStartCamera').style.display = live ? 'none' : '';
            document.getElementById('btnCapture').style.display = live ? '' : 'none';
            document.getElementById('btnStopCamera').style.display = live ? '' : 'none';
            if (!live) document.getElementById('btnRetake').style.display = 'none';
        }

        function stopStreamOnly() {
            if (medStream) { medStream.getTracks().forEach(function (t) { t.stop(); }); medStream = null; }
        }

        function startCamera() {
            var errEl = document.getElementById('cameraError');
            try {
                errEl.style.color = '#e2e8f0';
                errEl.textContent = 'Requesting camera… please allow access when asked.';
                errEl.style.display = 'block';
                document.getElementById('btnCameraApp').style.display = 'none';

                if (!navigator.mediaDevices || !navigator.mediaDevices.getUserMedia) {
                    throw new Error('NO_CAMERA_API');
                }
                navigator.mediaDevices.getUserMedia({ video: { facingMode: 'environment' }, audio: false })
                    .then(function (stream) {
                        medStream = stream;
                        var v = document.getElementById('cameraVideo');
                        v.srcObject = stream;
                        v.style.display = 'block';
                        var pr = v.play();
                        if (pr && pr.catch) pr.catch(function () { });
                        errEl.style.display = 'none';
                        document.getElementById('cameraPlaceholder').style.display = 'none';
                        document.getElementById('cameraCanvas').style.display = 'none';
                        toggleCamButtons(true);
                    })
                    .catch(function (err) {
                        showCameraFallback(err && err.name ? err.name : 'denied');
                    });
            } catch (ex) {
                showCameraFallback(ex && ex.message ? ex.message : 'unavailable');
            }
        }

        function showCameraFallback(reason) {
            var errEl = document.getElementById('cameraError');
            errEl.style.color = '#fecaca';
            if (reason === 'NO_CAMERA_API') {
                errEl.textContent = 'Live camera needs HTTPS or localhost. Use Open Camera App below, or Choose Photo.';
            } else {
                errEl.textContent = 'Cannot access camera (' + reason + '). Tap Open Camera App below, or use Choose Photo.';
            }
            errEl.style.display = 'block';
            document.getElementById('btnCameraApp').style.display = '';
        }

        function openCameraApp() {
            document.getElementById('cameraFallbackInput').click();
        }

        function bindFallbackInput() {
            var fb = document.getElementById('cameraFallbackInput');
            fb.addEventListener('change', function () {
                if (fb.files && fb.files.length > 0) {
                    if (!isValidImage(fb.files[0])) { fb.value = ''; return; }
                    try { document.getElementById(medFileInputId).files = fb.files; } catch (e) { }
                    showPreview(fb.files[0]);
                    setClientError(null);
                }
            });
        }

        function capturePhoto() {
            if (typeof DataTransfer === 'undefined') {
                setClientError('Capture is not supported in this browser. Please use Choose Photo.');
                return;
            }
            var v = document.getElementById('cameraVideo');
            if (!v.videoWidth) {
                setClientError('Camera preview is not ready yet. Wait a second and retry.');
                return;
            }
            var c = document.getElementById('cameraCanvas');
            c.width = v.videoWidth || 1280;
            c.height = v.videoHeight || 720;
            c.getContext('2d').drawImage(v, 0, 0, c.width, c.height);
            stopStreamOnly();
            v.style.display = 'none';
            c.style.display = 'block';
            c.style.width = '100%';
            c.style.borderRadius = '12px';
            c.toBlob(function (blob) {
                if (!blob) { setClientError('Capture failed. Please try again or browse a file.'); return; }
                var file = new File([blob], 'camera-capture.jpg', { type: 'image/jpeg' });
                var dt = new DataTransfer();
                dt.items.add(file);
                document.getElementById(medFileInputId).files = dt.files;
                showPreview(file);
            }, 'image/jpeg', 0.92);
            document.getElementById('btnCapture').style.display = 'none';
            document.getElementById('btnRetake').style.display = '';
            document.getElementById('btnStopCamera').style.display = '';
        }

        var torchOn = false;
        function toggleFlash() {
            var errEl = document.getElementById('cameraError');
            errEl.style.display = 'none';
            if (!medStream) {
                errEl.textContent = 'Start the camera first, then tap flash.';
                errEl.style.display = 'block';
                return;
            }
            var track = medStream.getVideoTracks()[0];
            var caps = (track && track.getCapabilities) ? track.getCapabilities() : {};
            if (!caps.torch) {
                errEl.textContent = 'Flash is not supported on this device.';
                errEl.style.display = 'block';
                return;
            }
            torchOn = !torchOn;
            track.applyConstraints({ advanced: [{ torch: torchOn }] })
                .then(function () { document.getElementById('btnFlash').classList.toggle('flash-on', torchOn); })
                .catch(function () {
                    torchOn = false;
                    errEl.textContent = 'Could not switch flash on this device.';
                    errEl.style.display = 'block';
                });
        }

        function retakePhoto() {
            document.getElementById('cameraCanvas').style.display = 'none';
            document.getElementById('btnRetake').style.display = 'none';
            startCamera();
        }

        function stopCamera() {
            stopStreamOnly();
            torchOn = false;
            document.getElementById('btnFlash').classList.remove('flash-on');
            document.getElementById('cameraVideo').style.display = 'none';
            document.getElementById('cameraCanvas').style.display = 'none';
            document.getElementById('cameraPlaceholder').style.display = '';
            toggleCamButtons(false);
        }

        if (document.readyState === 'loading') {
            document.addEventListener('DOMContentLoaded', function () { bindFileInput(); bindDropzone(); bindFallbackInput(); });
        } else { bindFileInput(); bindDropzone(); bindFallbackInput(); }
    </script>
</asp:Content>

