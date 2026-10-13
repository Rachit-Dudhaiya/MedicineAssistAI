<%@ Page Title="User Management" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true"
    CodeBehind="UserManagement.aspx.cs" Inherits="MedicineAssistAI.Admin.UserManagement" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
        <style>
            .filter-bar {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 16px 24px;
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 16px;
                margin-bottom: 24px;
                flex-wrap: wrap;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            }

            .filter-group-wrap {
                display: flex;
                align-items: center;
                gap: 16px;
                flex-wrap: wrap;
            }

            .filter-group {
                display: flex;
                flex-direction: column;
                gap: 4px;
            }

            .filter-label {
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                color: #64748b;
            }

            .filter-select {
                padding: 8px 12px;
                border: 1px solid #cbd5e1;
                border-radius: 8px;
                font-size: 13px;
                color: #1e293b;
                background-color: #f8fafc;
                outline: none;
                cursor: pointer;
                min-width: 130px;
            }

            .filter-select:focus {
                border-color: #0b63e5;
                background-color: #ffffff;
            }

            .action-btns {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .btn-create-user {
                background: #0b63e5;
                color: #ffffff;
                border: none;
                padding: 10px 20px;
                border-radius: 8px;
                font-weight: 600;
                font-size: 14px;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                transition: background 0.2s;
                text-decoration: none;
            }

            .btn-create-user:hover {
                background: #084bb3;
                color: #ffffff;
            }

            .btn-export {
                background: #ffffff;
                color: #0b63e5;
                border: 1px solid #cbd5e1;
                padding: 10px 18px;
                border-radius: 8px;
                font-weight: 600;
                font-size: 14px;
                cursor: pointer;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                transition: all 0.2s;
            }

            .btn-export:hover {
                border-color: #0b63e5;
                background: #f0f7ff;
            }

            /* Grid Layout */
            .um-layout {
                display: grid;
                grid-template-columns: 1fr 320px;
                gap: 24px;
            }

            @media (max-width: 1024px) {
                .um-layout {
                    grid-template-columns: 1fr;
                }
            }

            /* Table Card */
            .user-table-card {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 20px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            }

            .user-table {
                width: 100%;
                border-collapse: collapse;
                font-size: 14px;
            }

            .user-table th {
                text-align: left;
                padding: 12px 16px;
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                color: #64748b;
                border-bottom: 1px solid #edf2f7;
            }

            .user-table td {
                padding: 16px;
                border-bottom: 1px solid #f1f5f9;
                vertical-align: middle;
            }

            .user-table tr:last-child td {
                border-bottom: none;
            }

            .user-profile-cell {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .user-avatar {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                object-fit: cover;
                background: #e2e8f0;
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: 700;
                color: #475569;
            }

            .user-name {
                font-weight: 700;
                color: #0f172a;
                font-size: 14px;
            }

            .user-email {
                font-size: 12px;
                color: #64748b;
            }

            /* Badges */
            .badge-role {
                padding: 4px 10px;
                border-radius: 6px;
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                display: inline-block;
            }

            .badge-doctor {
                background: #e0edff;
                color: #0b63e5;
            }

            .badge-patient {
                background: #f1f5f9;
                color: #475569;
            }

            .badge-admin {
                background: #f3e8ff;
                color: #7e22ce;
            }

            .status-dot {
                width: 8px;
                height: 8px;
                border-radius: 50%;
                display: inline-block;
                margin-right: 6px;
            }

            .dot-active {
                background: #10b981;
            }

            .dot-pending {
                background: #f59e0b;
            }

            .dot-suspended {
                background: #ef4444;
            }

            .badge-verify {
                padding: 4px 10px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                display: inline-flex;
                align-items: center;
                gap: 4px;
            }

            .verify-verified {
                background: #ecfdf5;
                color: #059669;
                border: 1px solid #a7f3d0;
            }

            .verify-pending {
                background: #fffbeb;
                color: #d97706;
                border: 1px solid #fde68a;
            }

            .verify-revoked {
                background: #f8fafc;
                color: #64748b;
                border: 1px solid #e2e8f0;
            }

            /* Pagination */
            .table-pagination {
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding-top: 20px;
                margin-top: 10px;
                border-top: 1px solid #edf2f7;
                font-size: 13px;
                color: #64748b;
            }

            .page-nums {
                display: flex;
                align-items: center;
                gap: 4px;
            }

            .page-btn {
                width: 32px;
                height: 32px;
                display: flex;
                align-items: center;
                justify-content: center;
                border-radius: 6px;
                border: 1px solid #e2e8f0;
                color: #475569;
                text-decoration: none;
                font-weight: 600;
                font-size: 13px;
            }

            .page-btn.active {
                background: #0b63e5;
                color: #ffffff;
                border-color: #0b63e5;
            }

            /* Right Sidebar Cards */
            .stat-card-box {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 20px;
                margin-bottom: 20px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            }

            .card-header-flex {
                display: flex;
                justify-content: space-between;
                align-items: flex-start;
                margin-bottom: 12px;
            }

            .card-stat-title {
                font-size: 11px;
                font-weight: 700;
                text-transform: uppercase;
                letter-spacing: 0.5px;
                color: #64748b;
            }

            .card-stat-num {
                font-size: 32px;
                font-weight: 800;
                color: #0f172a;
                line-height: 1.1;
            }

            .mini-bars {
                display: flex;
                align-items: flex-end;
                gap: 4px;
                height: 36px;
            }

            .mini-bar {
                width: 8px;
                background: #cbd5e1;
                border-radius: 2px;
            }

            .mini-bar.high {
                background: #0b63e5;
            }

            .growth-pill {
                color: #10b981;
                font-size: 12px;
                font-weight: 700;
                margin-top: 8px;
            }

            /* Progress bars */
            .progress-group {
                margin-top: 14px;
            }

            .progress-label-flex {
                display: flex;
                justify-content: space-between;
                font-size: 11px;
                font-weight: 700;
                color: #475569;
                margin-bottom: 6px;
            }

            .progress-bar-bg {
                height: 6px;
                background: #e2e8f0;
                border-radius: 3px;
                overflow: hidden;
            }

            .progress-bar-fill {
                height: 100%;
                background: #0b63e5;
                border-radius: 3px;
            }

            .btn-view-queue {
                width: 100%;
                margin-top: 16px;
                padding: 9px;
                background: #ffffff;
                border: 1px solid #cbd5e1;
                border-radius: 8px;
                font-weight: 600;
                font-size: 13px;
                color: #0b63e5;
                cursor: pointer;
                text-align: center;
            }

            .btn-view-queue:hover {
                border-color: #0b63e5;
                background: #f0f7ff;
            }

            .double-stats {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 12px;
                margin-bottom: 20px;
            }

            .mini-stat-box {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 16px;
                text-align: center;
            }

            .mini-stat-val {
                font-size: 24px;
                font-weight: 800;
                color: #0f172a;
            }

            .mini-stat-lbl {
                font-size: 11px;
                color: #64748b;
                font-weight: 600;
            }

            /* Dark Banner Card */
            .dark-banner-card {
                background: linear-gradient(135deg, #0b63e5, #002b80);
                border-radius: 12px;
                padding: 20px;
                color: #ffffff;
                position: relative;
                overflow: hidden;
            }

            .dark-banner-title {
                font-size: 15px;
                font-weight: 800;
                margin-bottom: 6px;
            }

            .dark-banner-sub {
                font-size: 12px;
                color: #cbd5e1;
                line-height: 1.4;
            }

            /* Create Modal Panel */
            .modal-overlay {
                position: fixed;
                top: 0;
                left: 0;
                right: 0;
                bottom: 0;
                background: rgba(15, 23, 42, 0.5);
                display: flex;
                align-items: center;
                justify-content: center;
                z-index: 1000;
            }

            .modal-content {
                background: #ffffff;
                border-radius: 12px;
                padding: 24px;
                width: 100%;
                max-width: 480px;
                box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15);
            }

            .modal-header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 20px;
                border-bottom: 1px solid #e2e8f0;
                padding-bottom: 12px;
            }

            .modal-title {
                font-size: 18px;
                font-weight: 800;
                color: #0f172a;
            }

            .form-field {
                margin-bottom: 16px;
            }

            .form-label {
                display: block;
                font-size: 13px;
                font-weight: 700;
                color: #334155;
                margin-bottom: 6px;
            }

            .form-input {
                width: 100%;
                padding: 10px 14px;
                border: 1px solid #cbd5e1;
                border-radius: 8px;
                font-size: 14px;
                outline: none;
                box-sizing: border-box;
            }

            .form-input:focus {
                border-color: #0b63e5;
            }

            .val-error {
                color: #ef4444;
                font-size: 12px;
                margin-top: 4px;
                display: block;
            }

            .btn-create-user,
            .btn-export,
            .btn-view-queue {
                min-height: 44px;
            }

            @media (max-width: 992px) {
                .um-layout {
                    grid-template-columns: 1fr;
                }

                .filter-bar {
                    flex-direction: column;
                    align-items: stretch;
                }

                .filter-group-wrap {
                    flex-direction: column;
                    align-items: stretch;
                }

                .action-btns {
                    width: 100%;
                    flex-direction: column;
                }

                .btn-create-user,
                .btn-export {
                    width: 100%;
                    justify-content: center;
                }
            }

            @media (max-width: 576px) {
                .table-pagination {
                    flex-direction: column;
                    gap: 12px;
                    align-items: flex-start;
                }

                .user-table-card,
                .stat-card-box {
                    padding: 16px;
                }

                .modal-content {
                    width: 95%;
                    padding: 18px;
                    margin: 12px;
                }

                .double-stats {
                    grid-template-columns: 1fr;
                }
            }
        </style>
    </asp:Content>

    <asp:Content ID="SidebarContent" ContentPlaceHolderID="SidebarContent" runat="server">
        <li><a href='<%= ResolveUrl("~/Admin/Dashboard.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">dashboard</span>
                <span>Dashboard</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/UserManagement.aspx") %>' class="sidebar-link active">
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
        <!-- Message Notification -->
        <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert-info"
            style="display:block;margin-bottom:16px;"></asp:Label>

        <!-- Top Filter & Action Bar -->
        <div class="filter-bar">
            <div class="filter-group-wrap">
                <div class="filter-group">
                    <span class="filter-label">Role</span>
                    <asp:DropDownList ID="ddlRoleFilter" runat="server" AutoPostBack="true"
                        OnSelectedIndexChanged="Filter_Changed" CssClass="filter-select">
                        <asp:ListItem Text="All Roles" Value="" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Doctor" Value="DOCTOR"></asp:ListItem>
                        <asp:ListItem Text="Patient" Value="PATIENT"></asp:ListItem>
                        <asp:ListItem Text="Admin" Value="ADMIN"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <span class="filter-label">Status</span>
                    <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="true"
                        OnSelectedIndexChanged="Filter_Changed" CssClass="filter-select">
                        <asp:ListItem Text="All Statuses" Value="" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="Suspended" Value="Suspended"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div class="filter-group">
                    <span class="filter-label">Verification</span>
                    <asp:DropDownList ID="ddlVerificationFilter" runat="server" AutoPostBack="true"
                        OnSelectedIndexChanged="Filter_Changed" CssClass="filter-select">
                        <asp:ListItem Text="Any Level" Value="" Selected="True"></asp:ListItem>
                        <asp:ListItem Text="Verified" Value="Verified"></asp:ListItem>
                        <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        <asp:ListItem Text="Revoked" Value="Revoked"></asp:ListItem>
                    </asp:DropDownList>
                </div>
            </div>

            <div class="action-btns" style="display:flex;gap:10px;">
                <asp:LinkButton ID="btnOpenCreateModal" runat="server" CssClass="btn-create-user"
                    OnClick="btnOpenCreateModal_Click"
                    style="display:inline-flex;align-items:center;gap:6px;text-decoration:none;">
                    <span class="material-symbols-outlined" style="font-size:18px;">person_add</span>
                    <span>Create User</span>
                </asp:LinkButton>
                <asp:LinkButton ID="btnExport" runat="server" CssClass="btn-export" OnClick="btnExport_Click"
                    style="display:inline-flex;align-items:center;gap:6px;text-decoration:none;">
                    <span class="material-symbols-outlined" style="font-size:18px;">download</span>
                    <span>Export</span>
                </asp:LinkButton>
            </div>
        </div>

        <!-- Main Grid Layout -->
        <div class="um-layout">
            <!-- Left: User Table Card -->
            <div class="user-table-card">
                <div class="table-responsive">
                    <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
                        <HeaderTemplate>
                            <table class="user-table">
                                <thead>
                                    <tr>
                                        <th>User Profile</th>
                                        <th>Role</th>
                                        <th>Joined Date</th>
                                        <th>Status</th>
                                        <th>Verification</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                        </HeaderTemplate>
                        <ItemTemplate>
                            <tr>
                                <td>
                                    <div class="user-profile-cell">
                                        <div class="user-avatar">
                                            <%# Eval("Initials") %>
                                        </div>
                                        <div>
                                            <div class="user-name">
                                                <%# Eval("Name") %>
                                            </div>
                                            <div class="user-email">
                                                <%# Eval("Email") %>
                                            </div>
                                        </div>
                                    </div>
                                </td>
                                <td>
                                    <span class='badge-role <%# GetRoleBadgeClass(Eval("Role").ToString()) %>'>
                                        <%# Eval("Role") %>
                                    </span>
                                </td>
                                <td>
                                    <%# Eval("JoinedDate") %>
                                </td>
                                <td>
                                    <span class='status-dot <%# GetStatusDotClass(Eval("Status").ToString()) %>'></span>
                                    <%# Eval("Status") %>
                                </td>
                                <td>
                                    <span
                                        class='badge-verify <%# GetVerifyBadgeClass(Eval("Verification").ToString()) %>'>
                                        <%# Eval("Verification") %>
                                    </span>
                                </td>
                                <td>
                                    <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditUser"
                                        CommandArgument='<%# Eval("UserID") %>' CssClass="btn-export"
                                        style="padding:4px 8px;font-size:12px;color:#0b63e5;border-color:#93c5fd;display:inline-flex;align-items:center;gap:3px;">
                                        <span class="material-symbols-outlined" style="font-size:14px;">edit</span> Edit
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnToggleStatus" runat="server" CommandName="ToggleStatus"
                                        CommandArgument='<%# Eval("UserID") %>' CssClass="btn-export"
                                        style="padding:4px 8px;font-size:12px;display:inline-flex;align-items:center;gap:3px;">
                                        <span class="material-symbols-outlined" style="font-size:14px;">sync_alt</span> Toggle
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteUser"
                                        CommandArgument='<%# Eval("UserID") %>'
                                        OnClientClick="return confirm('Are you sure you want to permanently delete this user from the database?');"
                                        CssClass="btn-export"
                                        style="padding:4px 8px;font-size:12px;color:#ef4444;border-color:#fca5a5;display:inline-flex;align-items:center;gap:3px;">
                                        <span class="material-symbols-outlined" style="font-size:14px;">delete</span> Delete
                                    </asp:LinkButton>
                                </td>
                            </tr>
                        </ItemTemplate>
                        <FooterTemplate>
                            </tbody>
                            </table>
                        </FooterTemplate>
                    </asp:Repeater>
                </div>

                <!-- Table Footer & Pagination -->
                <div class="table-pagination">
                    <div>Showing 1 to <asp:Label ID="lblCurrentCount" runat="server" Text="0"></asp:Label> of <asp:Label
                            ID="lblTotalCount" runat="server" Text="0"></asp:Label> users in database</div>
                    <div class="page-nums">
                        <a href="javascript:void(0);" class="page-btn">&lt;</a>
                        <a href="javascript:void(0);" class="page-btn active">1</a>
                        <a href="javascript:void(0);" class="page-btn">&gt;</a>
                    </div>
                </div>
            </div>

            <!-- Right Sidebar Cards -->
            <div>
                <!-- Total Active Users Widget -->
                <div class="stat-card-box">
                    <div class="card-header-flex">
                        <div>
                            <div class="card-stat-title">Total Active Users</div>
                            <div class="card-stat-num"><asp:Label ID="lblTotalActiveUsers" runat="server" Text="0"></asp:Label></div>
                        </div>
                        <div class="mini-bars">
                            <div class="mini-bar" style="height:12px;"></div>
                            <div class="mini-bar" style="height:20px;"></div>
                            <div class="mini-bar" style="height:16px;"></div>
                            <div class="mini-bar" style="height:28px;"></div>
                            <div class="mini-bar high" style="height:36px;"></div>
                        </div>
                    </div>
                    <div class="growth-pill"><span class="material-symbols-outlined" style="font-size:14px;vertical-align:middle;">verified_user</span> Real-time Database Telemetry</div>
                </div>

                <!-- Verification Backlog Widget -->
                <div class="stat-card-box">
                    <div class="card-header-flex">
                        <div>
                            <div class="card-stat-title">Role Distribution</div>
                            <div style="font-size:20px;font-weight:800;color:#0f172a;margin-top:4px;"><asp:Label ID="lblPendingCount" runat="server" Text="0"></asp:Label> Inactive</div>
                        </div>
                        <span class="material-symbols-outlined" style="font-size:22px;color:#0b63e5;">group</span>
                    </div>

                    <div class="progress-group">
                        <div class="progress-label-flex">
                            <span>Doctors</span>
                            <span style="font-weight:700;"><asp:Label ID="lblDoctorCount" runat="server" Text="0"></asp:Label></span>
                        </div>
                        <div class="progress-bar-bg">
                            <div class="progress-bar-fill" style="width:75%;background:#0b63e5;"></div>
                        </div>
                    </div>

                    <div class="progress-group">
                        <div class="progress-label-flex">
                            <span>Patients</span>
                            <span style="font-weight:700;"><asp:Label ID="lblPatientCount" runat="server" Text="0"></asp:Label></span>
                        </div>
                        <div class="progress-bar-bg">
                            <div class="progress-bar-fill" style="width:85%;background:#10b981;"></div>
                        </div>
                    </div>

                    <asp:LinkButton ID="btnViewQueue" runat="server" CssClass="btn-view-queue"
                        OnClick="btnViewQueue_Click"
                        style="display:inline-flex;align-items:center;justify-content:center;gap:6px;text-decoration:none;">
                        <span>Refresh Telemetry</span>
                        <span class="material-symbols-outlined" style="font-size:16px;">sync</span>
                    </asp:LinkButton>
                </div>

                <!-- Security Alerts & Open Tickets -->
                <div class="double-stats">
                    <div class="mini-stat-box">
                        <div style="margin-bottom:4px;"><span class="material-symbols-outlined"
                                style="font-size:22px;color:#0b63e5;">database</span></div>
                        <div class="mini-stat-val">SQL</div>
                        <div class="mini-stat-lbl">Connected</div>
                    </div>
                    <div class="mini-stat-box">
                        <div style="margin-bottom:4px;"><span class="material-symbols-outlined"
                                style="font-size:22px;color:#10b981;">security</span></div>
                        <div class="mini-stat-val">100%</div>
                        <div class="mini-stat-lbl">Security Enforced</div>
                    </div>
                </div>

                <!-- Identity Auditing Card -->
                <div class="dark-banner-card">
                    <div class="dark-banner-title">Database Audit Sync</div>
                    <div class="dark-banner-sub">All changes made to users are committed immediately to the database.</div>
                </div>
            </div>
        </div>

        <!-- Create User Modal Panel -->
        <asp:Panel ID="pnlCreateUserModal" runat="server" Visible="false" CssClass="modal-overlay">
            <div class="modal-content">
                <div class="modal-header">
                    <h3 class="modal-title">Create New User in Database</h3>
                    <asp:LinkButton ID="btnCloseModal" runat="server" OnClick="btnCloseModal_Click" CausesValidation="false"
                        style="text-decoration:none;font-size:20px;color:#64748b;display:inline-flex;align-items:center;"><span class="material-symbols-outlined">close</span></asp:LinkButton>
                </div>

                <asp:ValidationSummary ID="valSummary" runat="server" ForeColor="#ef4444" CssClass="val-error"
                    ValidationGroup="CreateUserGroup" style="margin-bottom:12px;" />

                <div class="form-field">
                    <label class="form-label">Full Name *</label>
                    <asp:TextBox ID="txtNewName" runat="server" CssClass="form-input" placeholder="e.g. John Doe">
                    </asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvName" runat="server" ControlToValidate="txtNewName"
                        ValidationGroup="CreateUserGroup" ErrorMessage="Full Name is required." Display="Dynamic" CssClass="val-error" />
                </div>

                <div class="form-field">
                    <label class="form-label">Email Address *</label>
                    <asp:TextBox ID="txtNewEmail" runat="server" CssClass="form-input"
                        placeholder="e.g. john@example.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtNewEmail"
                        ValidationGroup="CreateUserGroup" ErrorMessage="Email address is required." Display="Dynamic" CssClass="val-error" />
                    <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtNewEmail"
                        ValidationGroup="CreateUserGroup" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Invalid email format." Display="Dynamic" CssClass="val-error" />
                </div>

                <div class="form-field">
                    <label class="form-label">Phone Number (Optional)</label>
                    <asp:TextBox ID="txtNewPhone" runat="server" CssClass="form-input" placeholder="e.g. +91 9876543210"></asp:TextBox>
                </div>

                <div class="form-field">
                    <label class="form-label">Password (Optional, default: password123)</label>
                    <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-input" TextMode="Password" placeholder="Default password123"></asp:TextBox>
                </div>

                <div class="form-field">
                    <label class="form-label">Role *</label>
                    <asp:DropDownList ID="ddlNewRole" runat="server" CssClass="form-input">
                        <asp:ListItem Text="Select Role" Value=""></asp:ListItem>
                        <asp:ListItem Text="Doctor" Value="DOCTOR"></asp:ListItem>
                        <asp:ListItem Text="Patient" Value="PATIENT"></asp:ListItem>
                        <asp:ListItem Text="Admin" Value="ADMIN"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvRole" runat="server" ControlToValidate="ddlNewRole"
                        ValidationGroup="CreateUserGroup" InitialValue="" ErrorMessage="Role selection is required." Display="Dynamic"
                        CssClass="val-error" />
                </div>

                <div style="display:flex;justify-content:flex-end;gap:12px;margin-top:20px;">
                    <asp:Button ID="btnCancelUser" runat="server" Text="Cancel" CssClass="btn-export"
                        OnClick="btnCloseModal_Click" CausesValidation="false" />
                    <asp:Button ID="btnSaveUser" runat="server" Text="Create User in Database" CssClass="btn-create-user"
                        ValidationGroup="CreateUserGroup" OnClick="btnSaveUser_Click" />
                </div>
            </div>
        </asp:Panel>

        <!-- Edit User Modal Panel -->
        <asp:Panel ID="pnlEditUserModal" runat="server" Visible="false" CssClass="modal-overlay">
            <div class="modal-content">
                <div class="modal-header">
                    <h3 class="modal-title">Edit User Details</h3>
                    <asp:LinkButton ID="btnCloseEditModal" runat="server" OnClick="btnCloseEditModal_Click" CausesValidation="false"
                        style="text-decoration:none;font-size:20px;color:#64748b;display:inline-flex;align-items:center;">
                        <span class="material-symbols-outlined">close</span>
                    </asp:LinkButton>
                </div>

                <asp:ValidationSummary ID="valEditSummary" runat="server" ForeColor="#ef4444" CssClass="val-error"
                    ValidationGroup="EditUserGroup" style="margin-bottom:12px;" />

                <asp:HiddenField ID="hfEditUserId" runat="server" />

                <div class="form-field">
                    <label class="form-label">Full Name *</label>
                    <asp:TextBox ID="txtEditName" runat="server" CssClass="form-input" placeholder="e.g. John Doe"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEditName" runat="server" ControlToValidate="txtEditName"
                        ValidationGroup="EditUserGroup" ErrorMessage="Full Name is required." Display="Dynamic" CssClass="val-error" />
                </div>

                <div class="form-field">
                    <label class="form-label">Email Address *</label>
                    <asp:TextBox ID="txtEditEmail" runat="server" CssClass="form-input" placeholder="e.g. john@example.com"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="rfvEditEmail" runat="server" ControlToValidate="txtEditEmail"
                        ValidationGroup="EditUserGroup" ErrorMessage="Email address is required." Display="Dynamic" CssClass="val-error" />
                    <asp:RegularExpressionValidator ID="revEditEmail" runat="server" ControlToValidate="txtEditEmail"
                        ValidationGroup="EditUserGroup" ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                        ErrorMessage="Invalid email format." Display="Dynamic" CssClass="val-error" />
                </div>

                <div class="form-field">
                    <label class="form-label">Phone Number</label>
                    <asp:TextBox ID="txtEditPhone" runat="server" CssClass="form-input" placeholder="e.g. +91 9876543210"></asp:TextBox>
                </div>

                <div class="form-field">
                    <label class="form-label">Role *</label>
                    <asp:DropDownList ID="ddlEditRole" runat="server" CssClass="form-input">
                        <asp:ListItem Text="Doctor" Value="DOCTOR"></asp:ListItem>
                        <asp:ListItem Text="Patient" Value="PATIENT"></asp:ListItem>
                        <asp:ListItem Text="Admin" Value="ADMIN"></asp:ListItem>
                    </asp:DropDownList>
                    <asp:RequiredFieldValidator ID="rfvEditRole" runat="server" ControlToValidate="ddlEditRole"
                        InitialValue="" ValidationGroup="EditUserGroup" ErrorMessage="Role is required." Display="Dynamic"
                        CssClass="val-error" />
                </div>

                <div class="form-field">
                    <label class="form-label">Account Status</label>
                    <asp:DropDownList ID="ddlEditStatus" runat="server" CssClass="form-input">
                        <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                        <asp:ListItem Text="Suspended" Value="Suspended"></asp:ListItem>
                    </asp:DropDownList>
                </div>

                <div style="display:flex;justify-content:flex-end;gap:12px;margin-top:20px;">
                    <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" CssClass="btn-export"
                        OnClick="btnCloseEditModal_Click" CausesValidation="false" />
                    <asp:Button ID="btnUpdateUser" runat="server" Text="Save Changes in Database" CssClass="btn-create-user"
                        ValidationGroup="EditUserGroup" OnClick="btnUpdateUser_Click" />
                </div>
            </div>
        </asp:Panel>
    </asp:Content>