<%@ Page Title="Clinical Insights" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true"
    CodeBehind="Clinical.aspx.cs" Inherits="MedicineAssistAI.Admin.Clinical" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
        <style>
            .clinical-metrics-grid {
                display: grid;
                grid-template-columns: repeat(3, 1fr);
                gap: 20px;
                margin-bottom: 24px;
            }

            .metric-card {
                background: #ffffff;
                border-radius: 16px;
                padding: 24px;
                border: 1px solid #e2e8f0;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.02);
                position: relative;
                display: flex;
                flex-direction: column;
                justify-content: space-between;
            }

            .metric-label {
                font-size: 11px;
                font-weight: 800;
                letter-spacing: 0.8px;
                color: #64748b;
                text-transform: uppercase;
                margin-bottom: 12px;
            }

            .metric-value-row {
                display: flex;
                align-items: baseline;
                gap: 12px;
                margin-bottom: 8px;
            }

            .metric-value-large {
                font-size: 32px;
                font-weight: 800;
                color: #0b63e5;
                line-height: 1;
            }

            .metric-value-dark {
                font-size: 28px;
                font-weight: 800;
                color: #1e293b;
                line-height: 1;
            }

            .metric-badge-blue {
                background: #eff6ff;
                color: #2563eb;
                font-size: 12px;
                font-weight: 700;
                padding: 2px 8px;
                border-radius: 12px;
            }

            .metric-badge-red {
                background: #fef2f2;
                color: #dc2626;
                font-size: 12px;
                font-weight: 700;
                padding: 2px 8px;
                border-radius: 12px;
            }

            .metric-subtext {
                font-size: 12px;
                color: #64748b;
            }

            .metric-flame-icon {
                width: 36px;
                height: 36px;
                background: #fff7ed;
                color: #ea580c;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                float: right;
            }

            .metric-progress-track {
                height: 6px;
                background: #e2e8f0;
                border-radius: 3px;
                overflow: hidden;
                margin-top: 16px;
            }

            .metric-progress-fill {
                height: 100%;
                background: linear-gradient(90deg, #2563eb, #3b82f6);
                border-radius: 3px;
            }

            /* Middle Grid */
            .clinical-middle-grid {
                display: grid;
                grid-template-columns: 2fr 1fr;
                gap: 20px;
                margin-bottom: 24px;
            }

            .card-panel {
                background: #ffffff;
                border-radius: 16px;
                padding: 24px;
                border: 1px solid #e2e8f0;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.02);
            }

            .panel-header-row {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                margin-bottom: 20px;
            }

            .panel-title {
                font-size: 18px;
                font-weight: 800;
                color: #1e293b;
                margin: 0 0 4px 0;
            }

            .panel-subtitle {
                font-size: 13px;
                color: #64748b;
                margin: 0;
            }

            .pill-toggle-wrap {
                background: #f1f5f9;
                padding: 4px;
                border-radius: 20px;
                display: flex;
                gap: 4px;
            }

            .pill-toggle-btn {
                border: none;
                background: transparent;
                font-size: 13px;
                font-weight: 600;
                color: #64748b;
                padding: 6px 14px;
                border-radius: 16px;
                cursor: pointer;
            }

            .pill-toggle-btn.active {
                background: #ffffff;
                color: #0b63e5;
                box-shadow: 0 2px 4px rgba(0, 0, 0, 0.06);
            }

            /* Map Container */
            .map-container {
                position: relative;
                width: 100%;
                height: 320px;
                border-radius: 12px;
                overflow: hidden;
                background: #e5e9f0 url('https://tile.openstreetmap.org/13/2412/3079.png') center/cover no-repeat;
                border: 1px solid #cbd5e1;
            }

            .map-overlay-svg {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 100%;
            }

            .map-legend-pill {
                position: absolute;
                bottom: 16px;
                left: 16px;
                background: rgba(255, 255, 255, 0.92);
                backdrop-filter: blur(4px);
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 12px 16px;
                display: flex;
                flex-direction: column;
                gap: 8px;
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
                font-size: 12px;
                font-weight: 600;
                color: #334155;
            }

            .legend-item {
                display: flex;
                align-items: center;
                gap: 8px;
            }

            .dot-blue {
                width: 10px;
                height: 10px;
                border-radius: 50%;
                background: #2563eb;
            }

            .dot-brown {
                width: 10px;
                height: 10px;
                border-radius: 50%;
                background: #b45309;
            }

            .dot-red {
                width: 10px;
                height: 10px;
                border-radius: 50%;
                background: #dc2626;
            }

            /* Confidence Scores */
            .confidence-list {
                display: flex;
                flex-direction: column;
                gap: 18px;
                margin-top: 12px;
                margin-bottom: 24px;
            }

            .confidence-item-header {
                display: flex;
                justify-content: space-between;
                font-size: 13px;
                font-weight: 700;
                color: #334155;
                margin-bottom: 6px;
            }

            .confidence-track {
                height: 8px;
                background: #f1f5f9;
                border-radius: 4px;
                overflow: hidden;
            }

            .confidence-fill {
                height: 100%;
                background: #0b63e5;
                border-radius: 4px;
            }

            .btn-view-detailed {
                width: 100%;
                padding: 12px;
                background: #f8fafc;
                border: 1px solid #e2e8f0;
                border-radius: 10px;
                color: #0b63e5;
                font-weight: 700;
                font-size: 14px;
                cursor: pointer;
                transition: all 0.2s;
                text-align: center;
                display: block;
                text-decoration: none;
            }

            .btn-view-detailed:hover {
                background: #eff6ff;
                border-color: #bfdbfe;
            }

            /* Logs Table */
            .logs-table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 16px;
                font-size: 13px;
            }

            .logs-table th {
                text-align: left;
                padding: 12px 16px;
                font-size: 11px;
                font-weight: 800;
                color: #64748b;
                letter-spacing: 0.5px;
                text-transform: uppercase;
                border-bottom: 1px solid #f1f5f9;
                background: #ffffff;
            }

            .logs-table td {
                padding: 16px;
                color: #334155;
                border-bottom: 1px solid #f1f5f9;
            }

            .patient-id-cell {
                font-weight: 800;
                color: #0f172a;
            }

            .conf-badge-success {
                background: #eff6ff;
                color: #2563eb;
                font-weight: 700;
                padding: 4px 10px;
                border-radius: 6px;
                display: inline-block;
            }

            .conf-badge-warning {
                background: #fff7ed;
                color: #ea580c;
                font-weight: 700;
                padding: 4px 10px;
                border-radius: 6px;
                display: inline-block;
            }

            .status-pill-matched {
                background: #eff6ff;
                color: #2563eb;
                font-weight: 700;
                padding: 4px 12px;
                border-radius: 12px;
                font-size: 12px;
                display: inline-block;
            }

            .status-pill-review {
                background: #ffedd5;
                color: #c2410c;
                font-weight: 700;
                padding: 4px 12px;
                border-radius: 12px;
                font-size: 12px;
                display: inline-block;
            }

            .logs-footer {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding-top: 16px;
                font-size: 13px;
                color: #64748b;
            }

            .page-arrow-btn {
                border: 1px solid #e2e8f0;
                background: #ffffff;
                width: 36px;
                height: 36px;
                border-radius: 6px;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                color: #64748b;
            }

            .btn-view-detailed {
                min-height: 44px;
                display: inline-flex;
                align-items: center;
                justify-content: center;
            }

            .pill-toggle-btn {
                min-height: 38px;
            }

            @media (max-width: 992px) {
                .clinical-metrics-grid {
                    grid-template-columns: repeat(2, 1fr);
                }

                .clinical-middle-grid {
                    grid-template-columns: 1fr;
                }
            }

            @media (max-width: 576px) {
                .clinical-metrics-grid {
                    grid-template-columns: 1fr;
                }

                .card-panel,
                .metric-card {
                    padding: 18px;
                }

                .panel-header-row {
                    flex-direction: column;
                    gap: 12px;
                }
            }
        </style>
    </asp:Content>

    <asp:Content ID="SidebarContent" ContentPlaceHolderID="SidebarContent" runat="server">
        <li><a href='<%= ResolveUrl("~/Admin/Dashboard.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">dashboard</span>
                <span>Dashboard</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/UserManagement.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">group</span>
                <span>User Management</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/Clinical.aspx") %>' class="sidebar-link active">
                <span class="material-symbols-outlined" style="font-size:20px;">analytics</span>
                <span>Clinical Insights</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/ContactManagement.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">mail</span>
                <span>Contact Manage</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/Profile.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">account_circle</span>
                <span>Profile</span>
            </a></li>
    </asp:Content>

    <asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

        <!-- Optional Alert Message -->
        <asp:Label ID="lblMessage" runat="server" Visible="false"
            Style="display:block;margin-bottom:16px;padding:12px 16px;border-radius:8px;"></asp:Label>

        <!-- Top 3 Metrics Cards -->
        <div class="clinical-metrics-grid">
            <!-- Card 1 -->
            <div class="metric-card">
                <div>
                    <div class="metric-label">AI DIAGNOSTIC PRECISION</div>
                    <div class="metric-value-row">
                        <span class="metric-value-large">98.4%</span>
                        <span class="metric-badge-blue">~0.2%</span>
                    </div>
                </div>
                <div class="metric-progress-track">
                    <div class="metric-progress-fill" style="width: 98.4%;"></div>
                </div>
            </div>

            <!-- Card 2 -->
            <div class="metric-card">
                <div>
                    <div class="metric-label">AVG REPORT PROCESSING TIME</div>
                    <div class="metric-value-row">
                        <span class="metric-value-dark">12s</span>
                        <span class="metric-badge-red">-3s</span>
                    </div>
                    <div class="metric-subtext">Reduced from 15s last cycle</div>
                </div>
            </div>

            <!-- Card 3 -->
            <div class="metric-card">
                <div>
                    <div class="metric-flame-icon">
                        <span class="material-symbols-outlined" style="font-size:20px;">local_fire_department</span>
                    </div>
                    <div class="metric-label">TOP TRENDING DIAGNOSIS</div>
                    <div class="metric-value-row">
                        <span class="metric-value-dark" style="font-size:24px;">Hypertension</span>
                    </div>
                    <div class="metric-subtext">24% increase in identified clusters</div>
                </div>
            </div>
        </div>

        <!-- Middle Row: Patient Health Clusters + AI Confidence Scores -->
        <div class="clinical-middle-grid">
            <!-- Left Column: Patient Health Clusters Map -->
            <div class="card-panel">
                <div class="panel-header-row">
                    <div>
                        <h3 class="panel-title">Patient Health Clusters</h3>
                        <p class="panel-subtitle">Geographic distribution of high-priority clinical alerts</p>
                    </div>
                    <div class="pill-toggle-wrap">
                        <button type="button" class="pill-toggle-btn">Global</button>
                        <button type="button" class="pill-toggle-btn active">Active Regions</button>
                    </div>
                </div>

                <div class="map-container"
                    style="position:relative;width:100%;height:320px;border-radius:12px;overflow:hidden;border:1px solid #cbd5e1;">
                    <iframe
                        src="https://maps.google.com/maps?q=New+York+City+Clinical+Center&t=&z=11&ie=UTF8&iwloc=&output=embed"
                        width="100%" height="100%"
                        style="border:0;width:100%;height:100%;position:absolute;top:0;left:0;" allowfullscreen=""
                        loading="lazy"></iframe>

                    <svg class="map-overlay-svg" viewBox="0 0 800 400" preserveAspectRatio="none"
                        style="position:absolute;top:0;left:0;width:100%;height:100%;pointer-events:none;">
                        <!-- Subtle Heatmaps -->
                        <circle cx="340" cy="180" r="90" fill="rgba(37, 99, 235, 0.25)" filter="blur(20px)" />
                        <circle cx="480" cy="220" r="60" fill="rgba(220, 38, 38, 0.3)" filter="blur(15px)" />
                        <circle cx="280" cy="240" r="50" fill="rgba(180, 83, 9, 0.25)" filter="blur(15px)" />

                        <!-- Cluster Pins -->
                        <g transform="translate(340, 170)">
                            <circle r="8" fill="#2563eb" />
                            <circle r="16" fill="none" stroke="#2563eb" stroke-width="2" opacity="0.6" />
                        </g>
                        <g transform="translate(480, 210)">
                            <circle r="8" fill="#dc2626" />
                            <circle r="18" fill="none" stroke="#dc2626" stroke-width="2" opacity="0.6" />
                        </g>
                        <g transform="translate(280, 235)">
                            <circle r="7" fill="#b45309" />
                        </g>
                    </svg>

                    <div class="map-legend-pill">
                        <div class="legend-item"><span class="dot-blue"></span> Standard Activity</div>
                        <div class="legend-item"><span class="dot-brown"></span> High Frequency</div>
                        <div class="legend-item"><span class="dot-red"></span> Critical Cluster</div>
                    </div>
                </div>
            </div>

            <!-- Right Column: AI Confidence Scores -->
            <div class="card-panel">
                <div class="panel-header-row">
                    <div>
                        <h3 class="panel-title">AI Confidence Scores</h3>
                        <p class="panel-subtitle">Cross-specialty performance benchmarks</p>
                    </div>
                </div>

                <div class="confidence-list">
                    <div>
                        <div class="confidence-item-header">
                            <span>Cardiology</span>
                            <span>99.1%</span>
                        </div>
                        <div class="confidence-track">
                            <div class="confidence-fill" style="width: 99.1%;"></div>
                        </div>
                    </div>

                    <div>
                        <div class="confidence-item-header">
                            <span>Oncology</span>
                            <span>97.8%</span>
                        </div>
                        <div class="confidence-track">
                            <div class="confidence-fill" style="width: 97.8%;"></div>
                        </div>
                    </div>

                    <div>
                        <div class="confidence-item-header">
                            <span>Neurology</span>
                            <span>96.5%</span>
                        </div>
                        <div class="confidence-track">
                            <div class="confidence-fill" style="width: 96.5%;"></div>
                        </div>
                    </div>

                    <div>
                        <div class="confidence-item-header">
                            <span>Radiology</span>
                            <span>98.2%</span>
                        </div>
                        <div class="confidence-track">
                            <div class="confidence-fill" style="width: 98.2%;"></div>
                        </div>
                    </div>

                    <div>
                        <div class="confidence-item-header">
                            <span>Hematology</span>
                            <span>95.9%</span>
                        </div>
                        <div class="confidence-track">
                            <div class="confidence-fill" style="width: 95.9%;"></div>
                        </div>
                    </div>
                </div>

                <asp:LinkButton ID="btnViewReport" runat="server" CssClass="btn-view-detailed"
                    OnClick="btnViewReport_Click"
                    style="display:inline-flex;align-items:center;justify-content:center;gap:6px;text-decoration:none;">
                    <span class="material-symbols-outlined" style="font-size:18px;">description</span>
                    <span>View Detailed Report</span>
                </asp:LinkButton>
            </div>
        </div>

        <!-- Bottom Section: Recent AI Analysis Logs -->
        <div class="card-panel">
            <div class="panel-header-row">
                <div>
                    <h3 class="panel-title">Recent AI Analysis Logs</h3>
                    <p class="panel-subtitle">Real-time comparison of AI suggestions vs Clinical Ground Truth</p>
                </div>
            </div>

            <div class="table-responsive">
                <table class="logs-table">
                    <thead>
                        <tr>
                            <th>TIMESTAMP</th>
                            <th>PATIENT ID</th>
                            <th>SPECIALTY</th>
                            <th>AI SUGGESTION</th>
                            <th>GROUND TRUTH</th>
                            <th>CONFIDENCE</th>
                            <th>STATUS</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptLogs" runat="server">
                            <ItemTemplate>
                                <tr>
                                    <td>
                                        <%# Eval("Timestamp") %>
                                    </td>
                                    <td class="patient-id-cell">
                                        <%# Eval("PatientID") %>
                                    </td>
                                    <td>
                                        <%# Eval("Specialty") %>
                                    </td>
                                    <td>
                                        <%# Eval("AISuggestion") %>
                                    </td>
                                    <td>
                                        <%# Eval("GroundTruth") %>
                                    </td>
                                    <td>
                                        <span class='<%# GetConfidenceBadgeClass(Eval("Confidence").ToString()) %>'>
                                            <%# Eval("Confidence") %>
                                        </span>
                                    </td>
                                    <td>
                                        <span class='<%# GetStatusBadgeClass(Eval("Status").ToString()) %>'>
                                            <%# Eval("Status") %>
                                        </span>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                    </tbody>
                </table>
            </div>

            <div class="logs-footer">
                <div><asp:Label ID="lblLogsCount" runat="server" Text="Showing 0 scan records"></asp:Label></div>
                <div class="pagination-btns">
                    <button type="button" class="page-arrow-btn">&lt;</button>
                    <button type="button" class="page-arrow-btn">&gt;</button>
                </div>
            </div>
        </div>

    </asp:Content>