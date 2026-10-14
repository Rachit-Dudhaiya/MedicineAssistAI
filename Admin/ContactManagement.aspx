<%@ Page Title="Contact Management" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true"
    CodeBehind="ContactManagement.aspx.cs" Inherits="MedicineAssistAI.Admin.ContactManagement" %>

    <asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
        <style>
            .cm-header {
                margin-bottom: 24px;
            }

            .cm-title {
                font-size: 26px;
                font-weight: 800;
                color: #0f172a;
                margin: 0 0 6px 0;
            }

            .cm-subtitle {
                font-size: 14px;
                color: #64748b;
                margin: 0;
            }

            .cm-filter-card {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 14px;
                padding: 18px 24px;
                margin-bottom: 24px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 16px;
                flex-wrap: wrap;
            }

            .cm-filter-group {
                display: flex;
                align-items: center;
                gap: 12px;
                flex-wrap: wrap;
            }

            .cm-select {
                padding: 8px 14px;
                border: 1px solid #cbd5e1;
                border-radius: 8px;
                font-size: 13px;
                color: #1e293b;
                background: #f8fafc;
                outline: none;
                cursor: pointer;
                min-width: 140px;
            }

            .cm-select:focus {
                border-color: #0b63e5;
                background: #ffffff;
            }

            .cm-search-wrap {
                position: relative;
                min-width: 240px;
            }

            .cm-search-input {
                width: 100%;
                padding: 8px 12px 8px 36px;
                border: 1px solid #cbd5e1;
                border-radius: 8px;
                font-size: 13px;
                background: #f8fafc;
                outline: none;
                box-sizing: border-box;
            }

            .cm-search-input:focus {
                border-color: #0b63e5;
                background: #ffffff;
            }

            .cm-search-icon {
                position: absolute;
                left: 10px;
                top: 50%;
                transform: translateY(-50%);
                color: #94a3b8;
                font-size: 18px;
            }

            /* Table Card */
            .cm-table-card {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 14px;
                padding: 20px;
                margin-bottom: 24px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            }

            .cm-table {
                width: 100%;
                border-collapse: collapse;
                font-size: 14px;
            }

            .cm-table th {
                text-align: left;
                padding: 12px 16px;
                font-size: 12px;
                font-weight: 700;
                color: #64748b;
                border-bottom: 1px solid #edf2f7;
            }

            .cm-table td {
                padding: 16px;
                border-bottom: 1px solid #f1f5f9;
                vertical-align: middle;
            }

            .cm-table tr:last-child td {
                border-bottom: none;
            }

            .user-cell {
                display: flex;
                align-items: center;
                gap: 12px;
            }

            .user-avatar-box {
                width: 40px;
                height: 40px;
                border-radius: 10px;
                object-fit: cover;
                background: #e2e8f0;
                display: flex;
                align-items: center;
                justify-content: center;
                font-weight: 700;
                color: #475569;
                font-size: 14px;
            }

            .user-name-txt {
                font-weight: 700;
                color: #0f172a;
            }

            .status-pill {
                padding: 4px 12px;
                border-radius: 20px;
                font-size: 12px;
                font-weight: 600;
                display: inline-block;
            }

            .status-active {
                background: #e0edff;
                color: #0b63e5;
            }

            .status-pending {
                background: #f1f5f9;
                color: #64748b;
            }

            .status-resolved {
                background: #dcfce7;
                color: #15803d;
            }

            /* Bottom Grid Layout */
            .cm-bottom-grid {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 24px;
            }

            @media (max-width: 992px) {
                .cm-bottom-grid {
                    grid-template-columns: 1fr;
                }
            }

            .cm-card {
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 16px;
                padding: 24px;
                box-shadow: 0 1px 3px rgba(0, 0, 0, 0.02);
            }

            .cm-card-title {
                font-size: 16px;
                font-weight: 800;
                color: #0f172a;
                margin-bottom: 20px;
            }

            .analytics-num-title {
                font-size: 12px;
                font-weight: 700;
                color: #64748b;
            }

            .analytics-num-big {
                font-size: 32px;
                font-weight: 800;
                color: #0f172a;
                line-height: 1.1;
                margin-bottom: 8px;
            }

            .analytics-bar-bg {
                height: 6px;
                background: #0b63e5;
                border-radius: 3px;
                margin-bottom: 20px;
            }

            .role-dist-row {
                display: flex;
                justify-content: space-between;
                align-items: center;
                font-size: 13px;
                margin-bottom: 8px;
            }

            .role-dist-left {
                display: flex;
                align-items: center;
                gap: 8px;
                color: #334155;
            }

            .role-dot {
                width: 8px;
                height: 8px;
                border-radius: 50%;
            }

            .role-stacked-bar {
                height: 8px;
                background: #e2e8f0;
                border-radius: 4px;
                overflow: hidden;
                display: flex;
                margin-top: 14px;
            }

            .role-segment {
                height: 100%;
            }

            /* Pending Action Cards */
            .action-box-item {
                background: #f8fafc;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 16px;
                display: flex;
                align-items: flex-start;
                gap: 14px;
                margin-bottom: 12px;
            }

            .action-box-icon {
                width: 36px;
                height: 36px;
                background: #ffffff;
                border: 1px solid #e2e8f0;
                border-radius: 10px;
                display: flex;
                align-items: center;
                justify-content: center;
                color: #0b63e5;
                flex-shrink: 0;
            }

            .action-box-title {
                font-size: 14px;
                font-weight: 700;
                color: #0f172a;
            }

            .action-box-sub {
                font-size: 12px;
                color: #64748b;
                margin-top: 2px;
            }

            .btn-view-all {
                width: 100%;
                padding: 10px;
                background: #ffffff;
                border: 1px solid #cbd5e1;
                border-radius: 8px;
                font-weight: 600;
                font-size: 13px;
                color: #0b63e5;
                cursor: pointer;
                text-align: center;
                margin-top: 8px;
                transition: all 0.2s;
            }

            .btn-view-all:hover {
                border-color: #0b63e5;
                background: #f0f7ff;
            }

            .cm-select,
            .cm-search-input {
                min-height: 44px;
            }

            @media (max-width: 768px) {
                .cm-filter-card {
                    flex-direction: column;
                    align-items: stretch;
                }

                .cm-filter-group {
                    flex-direction: column;
                    align-items: stretch;
                    width: 100%;
                }

                .cm-select {
                    width: 100%;
                }

                .cm-search-wrap {
                    width: 100%;
                    min-width: 100%;
                }
            }

            @media (max-width: 576px) {
                .cm-title {
                    font-size: 22px;
                }

                .cm-table-card,
                .cm-card {
                    padding: 16px;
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
        <li><a href='<%= ResolveUrl("~/Admin/Clinical.aspx") %>' class="sidebar-link">
                <span class="material-symbols-outlined" style="font-size:20px;">analytics</span>
                <span>Clinical Insights</span>
            </a></li>
        <li><a href='<%= ResolveUrl("~/Admin/ContactManagement.aspx") %>' class="sidebar-link active">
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
        <div class="cm-header">
            <h1 class="cm-title">Contact Management</h1>
            <p class="cm-subtitle">Review and resolve messages sent from the Contact Us page.</p>
        </div>

        <!-- Notification Message -->
        <asp:Label ID="lblMessage" runat="server" Visible="false" CssClass="alert-info"
            style="display:block;margin-bottom:16px;"></asp:Label>

        <!-- Filter Card Bar -->
        <div class="cm-filter-card">
            <div class="cm-filter-group">
                <asp:DropDownList ID="ddlSubjectFilter" runat="server" AutoPostBack="true"
                    OnSelectedIndexChanged="Filter_Changed" CssClass="cm-select">
                </asp:DropDownList>

                <asp:DropDownList ID="ddlDateFilter" runat="server" AutoPostBack="true"
                    OnSelectedIndexChanged="Filter_Changed" CssClass="cm-select">
                    <asp:ListItem Text="All Time" Value="" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="Today" Value="today"></asp:ListItem>
                    <asp:ListItem Text="Last 7 Days" Value="week"></asp:ListItem>
                </asp:DropDownList>

                <asp:DropDownList ID="ddlStatusFilter" runat="server" AutoPostBack="true"
                    OnSelectedIndexChanged="Filter_Changed" CssClass="cm-select">
                    <asp:ListItem Text="Status: All" Value="" Selected="True"></asp:ListItem>
                    <asp:ListItem Text="Active" Value="Active"></asp:ListItem>
                    <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                    <asp:ListItem Text="Resolved" Value="Resolved"></asp:ListItem>
                </asp:DropDownList>
            </div>

            <div class="cm-search-wrap">
                <span class="material-symbols-outlined cm-search-icon">search</span>
                <asp:TextBox ID="txtSearch" runat="server" CssClass="cm-search-input" placeholder="Search contacts..."
                    AutoPostBack="true" OnTextChanged="Filter_Changed"></asp:TextBox>
            </div>
        </div>

        <!-- Contacts Table Card -->
        <div class="cm-table-card">
            <div class="table-responsive">
                <asp:Repeater ID="rptContacts" runat="server" OnItemCommand="rptContacts_ItemCommand">
                    <HeaderTemplate>
                        <table class="cm-table">
                            <thead>
                                <tr>
                                    <th style="width:30px;"><input type="checkbox" /></th>
                                    <th>Name &amp; Role</th>
                                    <th>Message</th>
                                    <th>Contact &amp; Subject</th>
                                    <th>Status</th>
                                    <th style="text-align:right;">Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                    </HeaderTemplate>
                    <ItemTemplate>
                        <tr>
                            <td><input type="checkbox" /></td>
                            <td>
                                <div class="user-cell">
                                    <div class="user-avatar-box">
                                        <%# Eval("Initials") %>
                                    </div>
                                    <span class="user-name-txt">
                                        <%# Eval("Name") %>
                                    </span>
                                </div>
                            </td>
                            <td>
                                <span title='<%# Server.HtmlEncode(Convert.ToString(Eval("Message"))) %>'>
                                    <%# Eval("MessageShort") %>
                                </span>
                            </td>
                            <td>
                                <div style="font-weight:600;color:#0f172a;">
                                    <%# Eval("Email") %>
                                </div>
                                <div style="font-size:12px;color:#64748b;">
                                    <%# Eval("Subject") %>
                                </div>
                                <div style="font-size:11px;color:#94a3b8;">
                                    <%# Eval("MetaLine") %>
                                </div>
                            </td>
                            <td>
                                <span class='status-pill <%# GetStatusClass(Eval("Status").ToString()) %>'>
                                    <%# Eval("Status") %>
                                </span>
                            </td>
                            <td style="text-align:right;white-space:nowrap;">
                                <asp:LinkButton ID="btnComplete" runat="server" CommandName="CompleteContact"
                                    CommandArgument='<%# Eval("ContactID") %>'
                                    Visible='<%# !IsResolved(Eval("Status")) %>'
                                    style="text-decoration:none;color:#16a34a;margin-right:4px;padding:8px;display:inline-flex;align-items:center;"
                                    title="Mark Complete">
                                    <span class="material-symbols-outlined" style="font-size:18px;">task_alt</span>
                                </asp:LinkButton>
                                <asp:Label ID="lblDone" runat="server" Visible='<%# IsResolved(Eval("Status")) %>'
                                    style="color:#16a34a;margin-right:4px;padding:8px;display:inline-flex;align-items:center;"
                                    title="Completed">
                                    <span class="material-symbols-outlined" style="font-size:18px;">check_circle</span>
                                </asp:Label>
                                <asp:LinkButton ID="btnDelete" runat="server" CommandName="DeleteContact"
                                    CommandArgument='<%# Eval("ContactID") %>'
                                    style="text-decoration:none;color:#ef4444;padding:8px;display:inline-flex;align-items:center;"
                                    title="Delete">
                                    <span class="material-symbols-outlined" style="font-size:18px;">delete</span>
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

            <!-- Pagination Footer -->
            <div
                style="display:flex;justify-content:space-between;align-items:center;padding-top:16px;margin-top:10px;border-top:1px solid #edf2f7;font-size:13px;color:#64748b;flex-wrap:wrap;gap:12px;">
                <div>Showing 1 to <asp:Label ID="lblCurrentCount" runat="server" Text="3"></asp:Label> of <asp:Label
                        ID="lblTotalCount" runat="server" Text="124"></asp:Label> entries</div>
                <div style="display:flex;gap:4px;">
                    <a href="javascript:void(0);"
                        style="width:32px;height:32px;border:1px solid #e2e8f0;border-radius:6px;display:flex;align-items:center;justify-content:center;color:#475569;text-decoration:none;font-weight:600;">&lt;</a>
                    <a href="javascript:void(0);"
                        style="width:32px;height:32px;background:#0b63e5;color:#fff;border-radius:6px;display:flex;align-items:center;justify-content:center;text-decoration:none;font-weight:600;">1</a>
                    <a href="javascript:void(0);"
                        style="width:32px;height:32px;border:1px solid #e2e8f0;border-radius:6px;display:flex;align-items:center;justify-content:center;color:#475569;text-decoration:none;font-weight:600;">2</a>
                    <a href="javascript:void(0);"
                        style="width:32px;height:32px;border:1px solid #e2e8f0;border-radius:6px;display:flex;align-items:center;justify-content:center;color:#475569;text-decoration:none;font-weight:600;">3</a>
                    <a href="javascript:void(0);"
                        style="width:32px;height:32px;border:1px solid #e2e8f0;border-radius:6px;display:flex;align-items:center;justify-content:center;color:#475569;text-decoration:none;font-weight:600;">&gt;</a>
                </div>
            </div>
        </div>

        <!-- Bottom Row 2-Column Grid -->
        <div class="cm-bottom-grid">
            <!-- Card 1: Network Analytics -->
            <div class="cm-card">
                <div class="cm-card-title">Network Analytics</div>

                <div class="analytics-num-title">Total Contacts</div>
                <div class="analytics-num-big">1,248</div>
                <div class="analytics-bar-bg"></div>

                <div class="analytics-num-title" style="margin-top:16px;">Active Institutions</div>
                <div class="analytics-num-big" style="font-size:24px;">86</div>

                <div style="font-size:12px;font-weight:700;color:#64748b;margin:20px 0 10px;">Role Distribution</div>
                <div class="role-dist-row">
                    <div class="role-dist-left">
                        <span class="role-dot" style="background:#0b63e5;"></span>
                        <span>Doctors</span>
                    </div>
                    <div style="font-weight:700;">64%</div>
                </div>
                <div class="role-dist-row">
                    <div class="role-dist-left">
                        <span class="role-dot" style="background:#64748b;"></span>
                        <span>Administrators</span>
                    </div>
                    <div style="font-weight:700;">24%</div>
                </div>
                <div class="role-dist-row">
                    <div class="role-dist-left">
                        <span class="role-dot" style="background:#334155;"></span>
                        <span>Technical</span>
                    </div>
                    <div style="font-weight:700;">12%</div>
                </div>

                <div class="role-stacked-bar">
                    <div class="role-segment" style="width:64%;background:#0b63e5;"></div>
                    <div class="role-segment" style="width:24%;background:#64748b;"></div>
                    <div class="role-segment" style="width:12%;background:#334155;"></div>
                </div>
            </div>

            <!-- Card 2: Pending Actions -->
            <div class="cm-card">
                <div class="cm-card-title" style="display:flex;align-items:center;gap:8px;">
                    <span class="material-symbols-outlined" style="color:#0b63e5;">verified</span>
                    <span>Pending Actions</span>
                </div>

                <div class="action-box-item">
                    <div class="action-box-icon">
                        <span class="material-symbols-outlined" style="font-size:20px;">shield</span>
                    </div>
                    <div>
                        <div class="action-box-title">Verify Dr. E. Carter</div>
                        <div class="action-box-sub">Credentials updated 2 hrs ago</div>
                    </div>
                </div>

                <div class="action-box-item">
                    <div class="action-box-icon">
                        <span class="material-symbols-outlined" style="font-size:20px;">domain</span>
                    </div>
                    <div>
                        <div class="action-box-title">New Institution Approval</div>
                        <div class="action-box-sub">Westside Clinic integration</div>
                    </div>
                </div>

                <asp:LinkButton ID="btnViewAllPending" runat="server" CssClass="btn-view-all"
                    OnClick="btnViewAllPending_Click"
                    style="display:inline-flex;align-items:center;justify-content:center;gap:6px;text-decoration:none;">
                    <span class="material-symbols-outlined" style="font-size:18px;">pending_actions</span>
                    <span>View All Pending</span>
                </asp:LinkButton>
            </div>
        </div>

    </asp:Content>