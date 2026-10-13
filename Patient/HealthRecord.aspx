<%@ Page Title="Health Records & History" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HealthRecord.aspx.cs" Inherits="MedicineAssistAI.Patient.HealthRecord" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .page-top-bar {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 28px;
            gap: 20px;
        }

        .page-main-title {
            font-size: 32px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 6px 0;
            letter-spacing: -0.5px;
        }

        .page-main-sub {
            font-size: 15px;
            color: #64748b;
            margin: 0;
            max-width: 650px;
            line-height: 1.5;
        }

        .btn-download-passport {
            background: #006970;
            color: #ffffff;
            border: none;
            padding: 14px 24px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 10px;
            cursor: pointer;
            text-decoration: none;
            transition: background 0.2s;
            box-shadow: 0 4px 14px rgba(0, 105, 112, 0.25);
        }
        .btn-download-passport:hover { background: #00545a; }

        /* Stat Cards Row */
        .stats-cards-row {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 28px;
        }

        .stat-card-box {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            position: relative;
        }

        .stat-icon-top {
            width: 36px;
            height: 36px;
            border-radius: 8px;
            background: #eff6ff;
            color: #0b63e5;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 12px;
        }

        .stat-badge-pill {
            position: absolute;
            top: 20px;
            right: 24px;
            font-size: 11px;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 20px;
            background: #dcfce7;
            color: #15803d;
        }

        .stat-title-lbl {
            font-size: 11px;
            font-weight: 800;
            color: #64748b;
            text-transform: uppercase;
            letter-spacing: 0.6px;
            margin-bottom: 4px;
        }

        .stat-big-num {
            font-size: 32px;
            font-weight: 800;
            color: #0b63e5;
            line-height: 1;
        }

        /* Filter Pills */
        .filter-pills-row {
            display: flex;
            justify-content: flex-end;
            gap: 12px;
            margin-bottom: 24px;
        }

        .btn-filter-pill {
            background: #ffffff;
            border: 1px solid #cbd5e1;
            color: #334155;
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 6px;
            cursor: pointer;
        }

        /* 2 Column Main Layout */
        .records-main-grid {
            display: grid;
            grid-template-columns: 1fr 380px;
            gap: 28px;
            align-items: start;
        }

        /* Left Timeline */
        .timeline-section-title {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 20px 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .timeline-feed {
            position: relative;
            padding-left: 28px;
        }

        .timeline-feed::before {
            content: '';
            position: absolute;
            left: 7px;
            top: 12px;
            bottom: 20px;
            width: 2px;
            background: #006970;
        }

        .timeline-card-item {
            position: relative;
            margin-bottom: 24px;
        }

        .timeline-node-dot {
            position: absolute;
            left: -28px;
            top: 14px;
            width: 12px;
            height: 12px;
            border-radius: 50%;
            background: #006970;
            box-shadow: 0 0 0 4px #ffffff;
        }

        .timeline-card-body {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
        }

        .timeline-card-top {
            display: flex;
            align-items: flex-start;
            justify-content: space-between;
            margin-bottom: 12px;
        }

        .card-icon-title {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .card-type-icon {
            width: 40px;
            height: 40px;
            border-radius: 10px;
            background: #eff6ff;
            color: #0b63e5;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .card-heading {
            font-size: 16px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 2px 0;
        }

        .card-date-meta {
            font-size: 12px;
            color: #64748b;
            margin: 0;
        }

        .badge-type-pill {
            font-size: 11px;
            font-weight: 700;
            padding: 4px 10px;
            border-radius: 20px;
            background: #dbeafe;
            color: #1d4ed8;
        }

        .badge-lab { background: #dcfce7; color: #15803d; }
        .badge-visit { background: #dbeafe; color: #1d4ed8; }

        .timeline-card-text {
            font-size: 13px;
            color: #334155;
            line-height: 1.6;
            margin: 0 0 16px 0;
        }

        .timeline-links-row {
            display: flex;
            gap: 16px;
            font-size: 13px;
            font-weight: 700;
        }

        .timeline-link {
            color: #0b63e5;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 4px;
        }
        .timeline-link:hover { text-decoration: underline; }

        /* Lab values grid inside timeline card */
        .lab-values-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
            background: #f8fafc;
            padding: 14px;
            border-radius: 10px;
            margin-bottom: 16px;
        }

        .lab-val-lbl {
            font-size: 10px;
            font-weight: 700;
            color: #94a3b8;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 2px;
        }

        .lab-val-num {
            font-size: 14px;
            font-weight: 800;
            color: #0f172a;
        }

        .lab-val-tag {
            font-size: 11px;
            color: #16a34a;
            font-weight: 700;
            margin-left: 4px;
        }

        .btn-detailed-analysis {
            width: 100%;
            background: #eff6ff;
            color: #0b63e5;
            border: none;
            padding: 10px;
            border-radius: 8px;
            font-size: 13px;
            font-weight: 700;
            cursor: pointer;
            transition: background 0.2s;
        }
        .btn-detailed-analysis:hover { background: #dbeafe; }

        /* Right Column: Medication Log */
        .med-log-title {
            font-size: 18px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 20px 0;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .med-log-card {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 20px;
            margin-bottom: 16px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.02);
            position: relative;
        }

        .med-status-badge {
            position: absolute;
            top: 20px;
            right: 20px;
            font-size: 10px;
            font-weight: 800;
            padding: 3px 8px;
            border-radius: 4px;
            letter-spacing: 0.5px;
        }

        .badge-current { background: #dbeafe; color: #1d4ed8; }

        .med-log-name {
            font-size: 16px;
            font-weight: 800;
            color: #0f172a;
            margin: 0 0 4px 0;
        }

        .med-log-sub {
            font-size: 12px;
            color: #64748b;
            margin: 0 0 16px 0;
        }

        .med-doc-row {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 14px;
        }

        .doc-avatar {
            width: 32px;
            height: 32px;
            border-radius: 50%;
            background: #64748b;
            color: #ffffff;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 700;
            font-size: 12px;
        }

        .med-refill-row {
            display: flex;
            align-items: center;
            justify-content: space-between;
            font-size: 12px;
            border-top: 1px solid #f1f5f9;
            padding-top: 12px;
        }

        .btn-add-past-med {
            width: 100%;
            border: 2px dashed #cbd5e1;
            background: #f8fafc;
            color: #334155;
            padding: 18px;
            border-radius: 16px;
            font-size: 14px;
            font-weight: 700;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            cursor: pointer;
            transition: all 0.2s;
        }
        .btn-add-past-med:hover { border-color: #0b63e5; background: #eff6ff; color: #0b63e5; }

        /* Hidden raw Web Forms box collapsible */
        .raw-form-collapse {
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 16px;
            padding: 24px;
            margin-top: 32px;
        }
        
        .form-control-custom { width: 100%; min-height: 44px; padding: 10px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; margin-top: 4px; box-sizing: border-box; }
        .error { color: #dc2626; font-size: 12px; font-weight: 600; margin-top: 4px; display: block; }
        .success { color: #16a34a; font-size: 14px; font-weight: 700; margin-bottom: 16px; display: block; text-align: center; }

        .btn-download-passport, .btn-filter-pill, .btn-detailed-analysis, .btn-add-past-med { min-height: 44px; }

        @media (max-width: 992px) {
            .records-main-grid { grid-template-columns: 1fr; }
            .stats-cards-row { grid-template-columns: repeat(2, 1fr); }
            .page-top-bar { flex-direction: column; align-items: stretch; }
            .btn-download-passport { width: 100%; justify-content: center; }
        }

        @media (max-width: 768px) {
            .stats-cards-row { grid-template-columns: 1fr; }
            .filter-pills-row { justify-content: flex-start; flex-wrap: wrap; }
            .form-grid-2 { grid-template-columns: 1fr !important; }
        }

        @media (max-width: 576px) {
            .page-main-title { font-size: 24px; }
            .timeline-card-body { padding: 16px; }
            .lab-values-row { grid-template-columns: 1fr; }
            .timeline-links-row { flex-direction: column; gap: 8px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Top Header Bar -->
    <div class="page-top-bar">
        <div>
            <h1 class="page-main-title">Health Records & History</h1>
            <p class="page-main-sub">A comprehensive chronological view of your clinical journey, including diagnostic reports, medications, and physician interventions.</p>
        </div>

        <button type="button" class="btn-download-passport" onclick="alert('Downloading Patient Health Passport PDF...');">
            <span class="material-symbols-outlined" style="font-size: 20px;">badge</span>
            <span>Download Health Passport</span>
        </button>
    </div>

    <!-- Summary Stat Cards -->
    <div class="stats-cards-row">
        <!-- Stat Card 1 -->
        <div class="stat-card-box">
            <div class="stat-icon-top">
                <span class="material-symbols-outlined">medication</span>
            </div>
            <span class="stat-badge-pill">+2 This Month</span>
            <div class="stat-title-lbl">ACTIVE MEDICATIONS</div>
            <div class="stat-big-num">04</div>
        </div>

        <!-- Stat Card 2 -->
        <div class="stat-card-box">
            <div class="stat-icon-top" style="background:#f0fdf4;color:#16a34a;">
                <span class="material-symbols-outlined">biotech</span>
            </div>
            <span class="stat-badge-pill" style="background:#f1f5f9;color:#64748b;">Last: June 12</span>
            <div class="stat-title-lbl">LAB REPORTS</div>
            <div class="stat-big-num" style="color:#16a34a;">28</div>
        </div>

        <!-- Stat Card 3 -->
        <div class="stat-card-box">
            <div class="stat-icon-top" style="background:#fdf4ff;color:#c084fc;">
                <span class="material-symbols-outlined">stethoscope</span>
            </div>
            <span class="stat-badge-pill" style="background:#e0f2fe;color:#0369a1;">Next: July 05</span>
            <div class="stat-title-lbl">DOCTOR VISITS</div>
            <div class="stat-big-num" style="color:#0284c7;">12</div>
        </div>
    </div>

    <!-- Filter Pills -->
    <div class="filter-pills-row">
        <button type="button" class="btn-filter-pill">
            <span class="material-symbols-outlined" style="font-size: 18px;">tune</span>
            <span>Category</span>
        </button>
        <button type="button" class="btn-filter-pill">
            <span class="material-symbols-outlined" style="font-size: 18px;">calendar_month</span>
            <span>Date Range</span>
        </button>
    </div>

    <!-- 2 Column Records Layout -->
    <div class="records-main-grid">
        <!-- Left Column: Clinical Timeline -->
        <div>
            <div class="timeline-section-title">
                <span class="material-symbols-outlined" style="color:#006970;">timeline</span>
                <span>Clinical Timeline</span>
                <span style="font-size:10px;font-weight:800;background:#dbeafe;color:#1d4ed8;padding:2px 8px;border-radius:10px;margin-left:8px;">LIVE UPDATES</span>
            </div>

            <div class="timeline-feed">
                <!-- Timeline Card 1: Prescription -->
                <div class="timeline-card-item">
                    <div class="timeline-node-dot"></div>
                    <div class="timeline-card-body">
                        <div class="timeline-card-top">
                            <div class="card-icon-title">
                                <div class="card-type-icon">
                                    <span class="material-symbols-outlined">description</span>
                                </div>
                                <div>
                                    <h4 class="card-heading">New Prescription: Amoxicillin</h4>
                                    <p class="card-date-meta">June 24, 2024 &bull; 10:30 AM</p>
                                </div>
                            </div>
                            <span class="badge-type-pill">Prescription</span>
                        </div>

                        <p class="timeline-card-text">
                            Prescribed for upper respiratory infection by Dr. Sarah Jenkins. Duration: 7 days, 3 times daily after meals.
                        </p>

                        <div class="timeline-links-row">
                            <a href="#" class="timeline-link" onclick="alert('Viewing Prescription PDF'); return false;">
                                <span class="material-symbols-outlined" style="font-size:16px;">download</span>
                                <span>View PDF</span>
                            </a>
                            <a href="#" class="timeline-link" style="color:#475569;" onclick="alert('Sharing with Pharmacy...'); return false;">
                                <span class="material-symbols-outlined" style="font-size:16px;">share</span>
                                <span>Share with Pharmacy</span>
                            </a>
                        </div>
                    </div>
                </div>

                <!-- Timeline Card 2: Blood Panel -->
                <div class="timeline-card-item">
                    <div class="timeline-node-dot" style="background:#16a34a;"></div>
                    <div class="timeline-card-body">
                        <div class="timeline-card-top">
                            <div class="card-icon-title">
                                <div class="card-type-icon" style="background:#f0fdf4;color:#16a34a;">
                                    <span class="material-symbols-outlined">biotech</span>
                                </div>
                                <div>
                                    <h4 class="card-heading">Comprehensive Blood Panel</h4>
                                    <p class="card-date-meta">June 12, 2024 &bull; 08:15 AM</p>
                                </div>
                            </div>
                            <span class="badge-type-pill badge-lab">Lab Report</span>
                        </div>

                        <div class="lab-values-row">
                            <div>
                                <div class="lab-val-lbl">GLUCOSE</div>
                                <div class="lab-val-num">92 mg/dL <span class="lab-val-tag">Normal</span></div>
                            </div>
                            <div>
                                <div class="lab-val-lbl">CHOLESTEROL</div>
                                <div class="lab-val-num">185 mg/dL <span class="lab-val-tag">Normal</span></div>
                            </div>
                        </div>

                        <button type="button" class="btn-detailed-analysis" onclick="location.href='ReportScan.aspx';">Detailed Analysis</button>
                    </div>
                </div>

                <!-- Timeline Card 3: Consultation -->
                <div class="timeline-card-item">
                    <div class="timeline-node-dot" style="background:#0b63e5;"></div>
                    <div class="timeline-card-body">
                        <div class="timeline-card-top">
                            <div class="card-icon-title">
                                <div class="card-type-icon">
                                    <span class="material-symbols-outlined">stethoscope</span>
                                </div>
                                <div>
                                    <h4 class="card-heading">General Consultation</h4>
                                    <p class="card-date-meta">June 05, 2024 &bull; 02:00 PM</p>
                                </div>
                            </div>
                            <span class="badge-type-pill badge-visit">Doctor Visit</span>
                        </div>

                        <p class="timeline-card-text" style="font-style:italic;color:#475569;background:#f8fafc;padding:12px;border-radius:8px;">
                            "Patient reports mild fatigue and seasonal allergies. Vital signs normal. Recommended follow-up in 3 months."
                            <br /><strong style="font-style:normal;font-size:11px;color:#0f172a;display:block;margin-top:6px;">&mdash; Dr. Michael Zhang, Internal Medicine</strong>
                        </p>
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Column: Medication Log -->
        <div>
            <div class="med-log-title">
                <span class="material-symbols-outlined" style="color:#0b63e5;">link</span>
                <span>Medication Log</span>
            </div>

            <!-- Current Lisinopril Card -->
            <div class="med-log-card">
                <span class="med-status-badge badge-current"><span class="material-symbols-outlined" style="font-size:12px;vertical-align:middle;margin-right:2px;">check_circle</span> CURRENT</span>
                <h4 class="med-log-name">Lisinopril</h4>
                <p class="med-log-sub">10mg Oral Tablet &bull; Once Daily</p>

                <div class="med-doc-row">
                    <div class="doc-avatar">Dr</div>
                    <div>
                        <div style="font-size:13px;font-weight:700;color:#0f172a;">Dr.xyz</div>
                        <div style="font-size:11px;color:#64748b;">Cardiology</div>
                    </div>
                </div>

                <div class="med-refill-row">
                    <span style="color:#64748b;">Next Refill: July 15</span>
                    <a href="MedicineReminder.aspx" style="color:#0b63e5;font-weight:700;text-decoration:none;">Order Now</a>
                </div>
            </div>

            <!-- Completed Amoxicillin Card -->
            <div class="med-log-card">
                <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:8px;">
                    <div>
                        <h4 class="med-log-name" style="margin:0;">Amoxicillin</h4>
                        <span style="font-size:10px;font-weight:800;color:#64748b;text-transform:uppercase;">COMPLETED MAY 12</span>
                    </div>
                    <span class="material-symbols-outlined" style="color:#16a34a;font-size:24px;">check_circle</span>
                </div>
                <div style="font-size:12px;color:#475569;margin-bottom:4px;"><strong>Dosage:</strong> 500mg <span style="float:right;">3x Daily</span></div>
                <div style="font-size:11px;color:#64748b;">Prescribed by Dr. Sarah Jenkins for Sinusitis</div>
            </div>

            <!-- Stopped Metformin Card -->
            <div class="med-log-card">
                <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:8px;">
                    <div>
                        <h4 class="med-log-name" style="margin:0;">Metformin</h4>
                        <span style="font-size:10px;font-weight:800;color:#dc2626;text-transform:uppercase;">STOPPED APRIL 20</span>
                    </div>
                    <span class="material-symbols-outlined" style="color:#dc2626;font-size:24px;">cancel</span>
                </div>
                <p style="font-size:12px;color:#64748b;margin:0;line-height:1.4;">
                    Discontinued due to adverse gastrointestinal reactions. Replaced by lifestyle adjustments.
                    <br /><strong style="font-size:11px;color:#334155;">Decision by Dr. Alex Rivers</strong>
                </p>
            </div>

            <!-- Add Past Medication Button -->
            <button type="button" class="btn-add-past-med" onclick="document.getElementById('rawRecordForm').style.display='block';">
                <span class="material-symbols-outlined" style="font-size:20px;">add_circle</span>
                <span>Add Past Medication</span>
            </button>
        </div>
    </div>

    <!-- Collapsible Web Forms Section for Backend Database Integration -->
    <div class="raw-form-collapse" id="rawRecordForm" style="display:none;margin-top:40px;">
        <h3 style="margin-top:0;font-size:18px;font-weight:800;color:#0f172a;">Add Custom Clinical Record</h3>
        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the errors below:" />
        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-grid-2" style="display:grid;grid-template-columns:1fr 1fr;gap:16px;">
            <div>
                <label style="font-size:12px;font-weight:700;color:#475569;">Condition / Diagnosis:</label>
                <asp:TextBox ID="txtCondition" runat="server" CssClass="form-control-custom" placeholder="e.g. Hypertension"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqCondition" runat="server" ControlToValidate="txtCondition" ErrorMessage="Condition is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            <div>
                <label style="font-size:12px;font-weight:700;color:#475569;">Date of Diagnosis:</label>
                <asp:TextBox ID="txtDate" runat="server" TextMode="Date" CssClass="form-control-custom"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqDate" runat="server" ControlToValidate="txtDate" ErrorMessage="Date is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
        </div>

        <div style="margin-top:16px;margin-bottom:16px;">
            <label style="font-size:12px;font-weight:700;color:#475569;">Doctor's Notes (Optional):</label>
            <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control-custom"></asp:TextBox>
        </div>

        <asp:Button ID="btnAddRecord" runat="server" Text="Save Record to Database" CssClass="btn-download-passport" OnClick="btnAddRecord_Click" />

        <div style="margin-top:24px;">
            <h4 style="font-size:14px;font-weight:700;color:#0f172a;margin-bottom:12px;">Database Records View:</h4>
            <div class="table-responsive">
                <asp:GridView ID="gvRecords" runat="server" AutoGenerateColumns="False" DataKeyNames="RecordID" EmptyDataText="No custom records found in database." CssClass="data-table" OnRowDeleting="gvRecords_RowDeleting">
                    <Columns>
                        <asp:BoundField DataField="ConditionName" HeaderText="Condition" />
                        <asp:BoundField DataField="RecordDate" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                        <asp:BoundField DataField="Notes" HeaderText="Notes" />
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDeleteRecord" runat="server" CommandName="Delete"
                                    OnClientClick="return confirm('Are you sure you want to delete this health record from the database?');"
                                    style="color:#ef4444;font-size:12px;text-decoration:none;font-weight:600;display:inline-flex;align-items:center;gap:4px;">
                                    <span class="material-symbols-outlined" style="font-size:14px;">delete</span> Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>
    </div>
</asp:Content>

