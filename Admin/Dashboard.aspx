<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true"
    CodeBehind="Dashboard.aspx.cs" Inherits="MedicineAssistAI.Admin.Dashboard" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
        <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
        <style>
            .page-header-actions a,
            .page-header-actions button {
                min-height: 44px;
            }

            /* Two-column card rows (e.g. Distribution + Module Health) */
            .content-grid-2 {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 24px;
            }

            /* Module Health status dots */
            .status-dot {
                width: 10px;
                height: 10px;
                border-radius: 50%;
                display: inline-block;
                flex-shrink: 0;
            }
            .dot-green { background: #22c55e; }
            .dot-yellow { background: #f59e0b; }
            .dot-red { background: #ef4444; }

            @media (max-width: 992px) {
                .content-grid-2 {
                    grid-template-columns: 1fr !important;
                }
            }

            @media (max-width: 768px) {
                .page-header {
                    flex-direction: column;
                    align-items: flex-start;
                    gap: 14px;
                }

                .page-header-actions {
                    flex-direction: column;
                    width: 100%;
                }

                .page-header-actions a {
                    width: 100%;
                    justify-content: center;
                }
            }
        </style>
    </asp:Content>

    <asp:Content ID="SidebarContent" ContentPlaceHolderID="SidebarContent" runat="server">
        <li><a href='<%= ResolveUrl("~/Admin/Dashboard.aspx") %>' class="sidebar-link active">
                <span class="material-symbols-outlined" style="font-size:20px;">dashboard</span>
                <span>Dashboard</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/UserManagement.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">group</span>
                <span>User Management</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/Clinical.aspx") %>' class="sidebar-link">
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

        <!-- Page Header -->
        <div class="page-header">
            <div>
                <h1 class="page-title">Executive Overview</h1>
                <p class="page-subtitle">Live operational telemetry across active clusters</p>
            </div>
            <div class="page-header-actions" style="display:flex;gap:10px;">
                <asp:LinkButton ID="btnDownloadReport" runat="server" CssClass="btn-primary"
                    OnClick="btnDownloadReport_Click" OnClientClick="downloadDashboardPDF(); return false;"
                    style="display:inline-flex;align-items:center;gap:6px;text-decoration:none;">
                    <span class="material-symbols-outlined" style="font-size:18px;">download</span>
                    <span>Download System Report</span>
                </asp:LinkButton>
                <asp:LinkButton ID="btnEmergencyLockdown" runat="server" CssClass="btn-secondary"
                    OnClick="btnEmergencyLockdown_Click"
                    style="display:inline-flex;align-items:center;gap:6px;text-decoration:none;">
                    <span class="material-symbols-outlined" style="font-size:18px;">lock</span>
                    <span>Emergency Lockdown</span>
                </asp:LinkButton>
            </div>
        </div>

        <!-- System Alert Message -->
        <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert-info"
            style="display:block;margin-bottom:16px;"></asp:Label>

        <!-- Stats Row -->
        <div class="stats-grid" style="margin-bottom:24px;">
            <div class="stat-card">
                <div class="stat-label">System Health</div>
                <div class="stat-value" style="font-size:28px;">
                    <asp:Label ID="lblSystemHealth" runat="server" Text="100%"></asp:Label>
                </div>
                <div class="stat-change" style="display:inline-flex;align-items:center;gap:2px;"><span class="material-symbols-outlined" style="font-size:14px;">trending_up</span> +0.02%</div>
                <div class="stat-sub">Real-time Uptime</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Active Sessions</div>
                <div class="stat-value" style="font-size:28px;">
                    <asp:Label ID="lblActiveSessions" runat="server" Text="3"></asp:Label>
                </div>
                <div class="stat-change">+180</div>
                <div class="stat-sub">Concurrent Users</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">AI Inference Speed</div>
                <div class="stat-value" style="font-size:28px;color:#10b981;">
                    <asp:Label ID="lblInferenceSpeed" runat="server" Text="32ms"></asp:Label>
                </div>
                <div class="stat-change" style="color:#10b981;">Optimal</div>
                <div class="stat-sub">Average Latency</div>
            </div>
            <div class="stat-card">
                <div class="stat-label">Storage Capacity</div>
                <div class="stat-value dark" style="font-size:28px;">
                    <asp:Label ID="lblStorage" runat="server" Text="Optimal"></asp:Label>
                </div>
                <div style="height:6px;background:#e2e8f0;border-radius:3px;margin-top:4px;">
                    <div id="storageBar" runat="server" style="width:85%;height:100%;background:#0b63e5;border-radius:3px;"></div>
                </div>
                <div class="stat-sub">Total Node Utilization</div>
            </div>
        </div>

        <!-- Chart + Alerts -->
        <div class="content-grid-2" style="margin-bottom:24px;">
            <!-- Chart Card -->
            <div class="card">
                <div style="display:flex;justify-content:space-between;align-items:center;margin-bottom:16px;">
                    <div>
                        <div class="card-title">Diagnosis Volume vs Time</div>
                        <div style="font-size:12px;color:#94a3b8;">Global aggregate for all clinical modules</div>
                    </div>
                    <select class="filter-select">
                        <option>Last 30 Days</option>
                        <option>Last 7 Days</option>
                        <option>Last 90 Days</option>
                    </select>
                </div>
                <!-- Chart.js Dynamic Diagnosis Volume Chart -->
                <div style="height:210px;position:relative;">
                    <canvas id="diagnosisChart"></canvas>
                </div>
            </div>

            <!-- System Alerts -->
            <div class="card">
                <div class="card-title" style="justify-content:space-between;">
                    System Alerts
                    <span class="badge badge-red">3 NEW</span>
                </div>
                <div style="display:flex;flex-direction:column;gap:12px;">
                    <div style="background:#fef2f2;border:1px solid #fecaca;border-radius:8px;padding:12px;">
                        <div style="font-size:13px;font-weight:600;color:#991b1b;margin-bottom:2px;">Server Node 4 under
                            heavy load</div>
                        <div style="font-size:12px;color:#b91c1c;line-height:1.5;">Resource utilization at 94% on CPU
                            0-3. Re-balancing initiated.</div>
                        <div style="font-size:11px;color:#94a3b8;margin-top:6px;">2 mins ago</div>
                    </div>
                    <div style="background:#fffbeb;border:1px solid #fde68a;border-radius:8px;padding:12px;">
                        <div style="font-size:13px;font-weight:600;color:#92400e;margin-bottom:2px;">New Clinical
                            Dataset ready</div>
                        <div style="font-size:12px;color:#78350f;line-height:1.5;">Batch #4492 finalized for AI
                            training. Waiting for approval.</div>
                        <div style="font-size:11px;color:#94a3b8;margin-top:6px;">45 mins ago</div>
                    </div>
                    <div style="background:#f0fdf4;border:1px solid #bbf7d0;border-radius:8px;padding:12px;">
                        <div style="font-size:13px;font-weight:600;color:#166534;margin-bottom:2px;">Scheduled
                            Maintenance</div>
                        <div style="font-size:12px;color:#15803d;line-height:1.5;">DB backup scheduled for 02:00 AM UTC.
                            Estimated duration: 15min.</div>
                        <div style="font-size:11px;color:#94a3b8;margin-top:6px;">3 hours ago</div>
                    </div>
                    <a href='<%= ResolveUrl("~/Admin/UserManagement.aspx") %>' class="btn-secondary btn-sm"
                        style="text-align:center;justify-content:center;text-decoration:none;min-height:38px;display:inline-flex;align-items:center;">View
                        All Activity</a>
                </div>
            </div>
        </div>

        <!-- Distribution + Module Health -->
        <div class="content-grid-2" style="margin-bottom:24px;">
            <div class="card">
                <div style="display:flex;gap:24px;align-items:center;">
                    <!-- Chart.js Donut Chart -->
                    <div style="position:relative;width:105px;height:105px;flex-shrink:0;">
                        <canvas id="roleDonutChart"></canvas>
                        <div
                            style="position:absolute;inset:0;display:flex;flex-direction:column;align-items:center;justify-content:center;font-size:13px;font-weight:800;color:#0f172a;line-height:1.2;pointer-events:none;">
                            <span>12k</span><span style="font-size:8px;font-weight:600;color:#94a3b8;">TOTAL</span>
                        </div>
                    </div>
                    <div>
                        <div class="card-title">User Role Distribution</div>
                        <div style="display:flex;flex-direction:column;gap:6px;margin-top:8px;">
                            <div style="display:flex;align-items:center;gap:8px;font-size:13px;">
                                <span
                                    style="width:10px;height:10px;background:#0b63e5;border-radius:2px;display:inline-block;"></span>
                                <span>Patient (65%)</span>
                            </div>
                            <div style="display:flex;align-items:center;gap:8px;font-size:13px;">
                                <span
                                    style="width:10px;height:10px;background:#93c5fd;border-radius:2px;display:inline-block;"></span>
                                <span>Doctor (35%)</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="card">
                <div class="card-title">Module Health</div>
                <div style="display:flex;flex-direction:column;gap:10px;">
                    <div style="display:flex;justify-content:space-between;align-items:center;font-size:13px;">
                        <div style="display:flex;align-items:center;gap:8px;"><span
                                class="status-dot dot-green"></span>Inference Engine v2.4</div>
                        <span style="color:#64748b;font-weight:600;">Stable</span>
                    </div>
                    <div style="display:flex;justify-content:space-between;align-items:center;font-size:13px;">
                        <div style="display:flex;align-items:center;gap:8px;"><span
                                class="status-dot dot-green"></span>HL7 Data Pipeline</div>
                        <span style="color:#64748b;font-weight:600;">Running</span>
                    </div>
                    <div style="display:flex;justify-content:space-between;align-items:center;font-size:13px;">
                        <div style="display:flex;align-items:center;gap:8px;"><span
                                class="status-dot dot-yellow"></span>Training Cluster 4</div>
                        <span style="color:#64748b;font-weight:600;">Processing</span>
                    </div>
                    <div style="display:flex;justify-content:space-between;align-items:center;font-size:13px;">
                        <div style="display:flex;align-items:center;gap:8px;"><span
                                class="status-dot dot-green"></span>Audit Log Scribe</div>
                        <span style="color:#64748b;font-weight:600;">Safe</span>
                    </div>
                </div>
            </div>
        </div>

        <!-- Broadcast + Node Cluster -->
        <div class="content-grid-2">
            <div class="card" style="display:flex;align-items:center;gap:18px;">
                <div
                    style="width:44px;height:44px;background:#eff6ff;border-radius:10px;display:flex;align-items:center;justify-content:center;flex-shrink:0;color:#0b63e5;">
                    <span class="material-symbols-outlined" style="font-size:24px;color:#0b63e5;">campaign</span>
                </div>
                <div style="flex:1;">
                    <div style="font-size:15px;font-weight:700;color:#0f172a;">Broadcast System Message</div>
                    <div style="font-size:12px;color:#94a3b8;">Notify all active users about maintenance or outages
                    </div>
                </div>
                <asp:LinkButton ID="btnBroadcast" runat="server" CssClass="btn-dark" OnClick="btnBroadcast_Click"
                    style="display:inline-flex;align-items:center;gap:6px;text-decoration:none;">
                    <span class="material-symbols-outlined" style="font-size:18px;">campaign</span>
                    <span>Broadcast Message</span>
                </asp:LinkButton>
            </div>
            <div class="card" style="background:#f8fafc;">
                <div style="display:flex;align-items:center;gap:6px;font-size:11px;font-weight:700;letter-spacing:0.8px;color:#10b981;margin-bottom:8px;">
                    <span class="status-dot dot-green"></span>
                    <span>NODE CLUSTER STATUS</span>
                </div>
                <p style="font-size:13px;color:#64748b;font-style:italic;line-height:1.6;">
                    All nodes in EU-West-1 and US-East-2 are currently operating within nominal parameters.
                </p>
            </div>
        </div>

        <!-- Chart.js Initialization Script -->
        <script>
            document.addEventListener("DOMContentLoaded", function () {
                // 1. Diagnosis Volume Line Chart
                var diagElem = document.getElementById('diagnosisChart');
                if (diagElem) {
                    var ctxDiagnosis = diagElem.getContext('2d');
                    var diagnosisGradient = ctxDiagnosis.createLinearGradient(0, 0, 0, 200);
                    diagnosisGradient.addColorStop(0, 'rgba(11, 99, 229, 0.25)');
                    diagnosisGradient.addColorStop(1, 'rgba(11, 99, 229, 0.0)');

                    new Chart(ctxDiagnosis, {
                        type: 'line',
                        data: {
                            labels: ['01 OCT', '05 OCT', '10 OCT', '15 OCT', '20 OCT', '25 OCT', '30 OCT'],
                            datasets: [{
                                label: 'Diagnosis Volume',
                                data: [420, 580, 750, 610, 890, 820, 960],
                                borderColor: '#0b63e5',
                                borderWidth: 2.5,
                                backgroundColor: diagnosisGradient,
                                fill: true,
                                tension: 0.4,
                                pointBackgroundColor: '#0b63e5',
                                pointRadius: 4,
                                pointHoverRadius: 6
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: {
                                legend: { display: false },
                                tooltip: {
                                    backgroundColor: '#0f172a',
                                    titleFont: { size: 12, weight: 'bold' },
                                    bodyFont: { size: 12 },
                                    padding: 10,
                                    displayColors: false
                                }
                            },
                            scales: {
                                x: { grid: { display: false }, ticks: { color: '#94a3b8', font: { size: 11 } } },
                                y: { grid: { color: '#f1f5f9' }, ticks: { color: '#94a3b8', font: { size: 11 } } }
                            }
                        }
                    });
                }

                // 2. User Role Distribution Donut Chart
                var roleElem = document.getElementById('roleDonutChart');
                if (roleElem) {
                    var ctxRole = roleElem.getContext('2d');
                    new Chart(ctxRole, {
                        type: 'doughnut',
                        data: {
                            labels: ['Patient', 'Doctor'],
                            datasets: [{
                                data: [65, 35],
                                backgroundColor: ['#0b63e5', '#93c5fd'],
                                borderWidth: 0,
                                hoverOffset: 4
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            cutout: '72%',
                            plugins: {
                                legend: { display: false },
                                tooltip: {
                                    backgroundColor: '#0f172a',
                                    padding: 8
                                }
                            }
                        }
                    });
                }
            });

            // Dynamic Client-Side PDF Generator using html2pdf & jsPDF
            function downloadDashboardPDF() {
                var element = document.querySelector('.main-content-area') || document.querySelector('form') || document.body;

                // Show temporary loading indicator
                var btn = document.getElementById('<%= btnDownloadReport.ClientID %>');
                var originalText = btn ? btn.innerHTML : '';
                if (btn) {
                    btn.innerHTML = '<span class="material-symbols-outlined" style="font-size:18px;">sync</span> Generating PDF...';
                }

                var opt = {
                    margin: [0.4, 0.4, 0.4, 0.4],
                    filename: 'MedicineAssist_Executive_System_Report.pdf',
                    image: { type: 'jpeg', quality: 0.98 },
                    html2canvas: { scale: 2, useCORS: true, logging: false },
                    jsPDF: { unit: 'in', format: 'letter', orientation: 'landscape' }
                };

                html2pdf().set(opt).from(element).save().then(function () {
                    if (btn) {
                        btn.innerHTML = originalText;
                    }
                }).catch(function () {
                    if (btn) {
                        btn.innerHTML = originalText;
                    }
                });
            }
        </script>

    </asp:Content>