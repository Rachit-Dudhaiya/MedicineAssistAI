<%@ Page Title="Admin Profile" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="MedicineAssistAI.Admin.Profile" %>

<asp:Content ID="HeadContent" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="SidebarContent" ContentPlaceHolderID="SidebarContent" runat="server">
    <li><a href='<%= ResolveUrl("~/Admin/Dashboard.aspx") %>' class="sidebar-link">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><rect x="3" y="3" width="7" height="7"></rect><rect x="14" y="3" width="7" height="7"></rect><rect x="14" y="14" width="7" height="7"></rect><rect x="3" y="14" width="7" height="7"></rect></svg>
        <span>Dashboard</span>
    </a></li>
    <li><a href='<%= ResolveUrl("~/Admin/UserManagement.aspx") %>' class="sidebar-link">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path><circle cx="9" cy="7" r="4"></circle><path d="M23 21v-2a4 4 0 0 0-3-3.87"></path><path d="M16 3.13a4 4 0 0 1 0 7.75"></path></svg>
        <span>User Management</span>
    </a></li>
    <li><a href='<%= ResolveUrl("~/Admin/Clinical.aspx") %>' class="sidebar-link">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline></svg>
        <span>Clinical Insights</span>
    </a></li>
    <li><a href='<%= ResolveUrl("~/Admin/ContactManagement.aspx") %>' class="sidebar-link">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M21 15a2 2 0 0 1-2 2H7l-4 4V5a2 2 0 0 1 2-2h14a2 2 0 0 1 2 2z"></path></svg>
        <span>Contact Manage</span>
    </a></li>
    <li><a href='<%= ResolveUrl("~/Admin/Profile.aspx") %>' class="sidebar-link active">
        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2"><path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path><circle cx="12" cy="7" r="4"></circle></svg>
        <span>Profile</span>
    </a></li>
</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="server">

    <!-- Profile Header Card -->
    <div class="card" style="margin-bottom:20px;">
        <div style="display:flex;gap:24px;align-items:flex-start;flex-wrap:wrap;">
            <div style="display:flex;gap:20px;align-items:center;flex:1;">
                <div style="width:80px;height:80px;border-radius:50%;background:linear-gradient(135deg,#0b63e5,#0047ab);display:flex;align-items:center;justify-content:center;color:#fff;font-size:30px;font-weight:800;flex-shrink:0;">
                    <asp:Label ID="lblAvatarInitial" runat="server" Text="A"></asp:Label>
                </div>
                <div>
                    <div style="font-size:22px;font-weight:800;color:#0f172a;"><asp:Label ID="lblAdminName" runat="server" Text="Admin User"></asp:Label></div>
                    <div style="font-size:13px;color:#64748b;margin-top:2px;">
                        <asp:Label ID="lblAdminMeta" runat="server" Text="Age: — • Member since Jan 2022"></asp:Label>
                    </div>
                    <div style="font-size:12px;color:#94a3b8;margin-top:4px;display:flex;gap:14px;">
                        <span>📍 <asp:Label ID="lblLocation" runat="server" Text="—"></asp:Label></span>
                        <span>🆔 ID: <asp:Label ID="lblAdminID" runat="server" Text="ADM-001"></asp:Label></span>
                    </div>
                </div>
            </div>
            <div style="display:flex;flex-direction:column;gap:4px;align-items:flex-end;">
                <a href="#" class="btn-secondary btn-sm">⬆ Export PDF</a>
                <div style="font-size:12px;color:#94a3b8;margin-top:8px;">Health Passport</div>
                <div style="font-size:14px;font-weight:700;color:#0b63e5;">85% Complete</div>
                <div style="width:120px;height:6px;background:#e2e8f0;border-radius:3px;"><div style="width:85%;height:100%;background:#0b63e5;border-radius:3px;"></div></div>
            </div>
        </div>
    </div>

    <!-- Quick Stats -->
    <div class="profile-stat-row" style="margin-bottom:20px;">
        <div class="profile-stat-mini">
            <div style="color:#ef4444;font-size:18px;">🩸</div>
            <div class="profile-stat-mini-label">Blood Group</div>
            <div class="profile-stat-mini-value"><asp:Label ID="lblBloodGroup" runat="server" Text="A+"></asp:Label></div>
        </div>
        <div class="profile-stat-mini">
            <div style="color:#0b63e5;font-size:18px;">↕</div>
            <div class="profile-stat-mini-label">Height</div>
            <div class="profile-stat-mini-value"><asp:Label ID="lblHeight" runat="server" Text="—"></asp:Label> <span style="font-size:12px;font-weight:400;">cm</span></div>
        </div>
        <div class="profile-stat-mini">
            <div style="color:#10b981;font-size:18px;">⚖</div>
            <div class="profile-stat-mini-label">Weight</div>
            <div class="profile-stat-mini-value"><asp:Label ID="lblWeight" runat="server" Text="—"></asp:Label> <span style="font-size:12px;font-weight:400;">kg</span></div>
        </div>
        <div class="profile-stat-mini">
            <div style="color:#f59e0b;font-size:18px;">📊</div>
            <div class="profile-stat-mini-label">BMI</div>
            <div class="profile-stat-mini-value"><asp:Label ID="lblBMI" runat="server" Text="—"></asp:Label></div>
        </div>
    </div>

    <!-- Profile Edit Form -->
    <div class="card">
        <div style="display:flex;align-items:center;justify-content:space-between;margin-bottom:20px;">
            <div class="card-title">
                👤 Profile &amp; Personal Information
            </div>
            <asp:Button ID="btnSaveDetails" runat="server" Text="Save Details"
                CssClass="btn-secondary btn-sm" OnClick="btnSaveDetails_Click" />
        </div>

        <asp:ValidationSummary ID="vsSummary" runat="server" CssClass="alert-warning" DisplayMode="BulletList"
            HeaderText="Please fix the following errors:" style="margin-bottom:16px;" />
        <asp:Label ID="lblSaveMessage" runat="server" Visible="false" CssClass="alert-success" style="display:block;margin-bottom:16px;"></asp:Label>

        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Full Name</label>
                <asp:TextBox ID="txtFullName" runat="server" CssClass="form-control" placeholder="Your full name"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvFullName" runat="server" ControlToValidate="txtFullName"
                    ErrorMessage="Full Name is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Date of Birth</label>
                <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Email Address</label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="your@example.com" TextMode="Email"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" ControlToValidate="txtEmail"
                    ErrorMessage="Email is required." CssClass="validation-error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revEmail" runat="server" ControlToValidate="txtEmail"
                    ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                    ErrorMessage="Enter a valid email address." CssClass="validation-error" Display="Dynamic"></asp:RegularExpressionValidator>
            </div>
            <div class="form-group">
                <label class="form-label">Phone Number</label>
                <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" placeholder="+91 your number"></asp:TextBox>
            </div>
        </div>

        <div class="form-row">
            <div class="form-group">
                <label class="form-label">Blood Group</label>
                <asp:DropDownList ID="ddlBloodGroup" runat="server" CssClass="form-control">
                    <asp:ListItem Text="Select" Value=""></asp:ListItem>
                    <asp:ListItem Text="A+" Value="A+"></asp:ListItem>
                    <asp:ListItem Text="A-" Value="A-"></asp:ListItem>
                    <asp:ListItem Text="B+" Value="B+"></asp:ListItem>
                    <asp:ListItem Text="B-" Value="B-"></asp:ListItem>
                    <asp:ListItem Text="O+" Value="O+"></asp:ListItem>
                    <asp:ListItem Text="O-" Value="O-"></asp:ListItem>
                    <asp:ListItem Text="AB+" Value="AB+"></asp:ListItem>
                    <asp:ListItem Text="AB-" Value="AB-"></asp:ListItem>
                </asp:DropDownList>
            </div>
            <div class="form-group">
                <label class="form-label">Height (cm)</label>
                <asp:TextBox ID="txtHeightInput" runat="server" CssClass="form-control" placeholder="e.g. 182"></asp:TextBox>
            </div>
        </div>

        <div class="form-group">
            <label class="form-label">Home Address</label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" placeholder="Your home address"></asp:TextBox>
        </div>
    </div>

</asp:Content>
