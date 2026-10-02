<%@ Page Title="Patient Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Dashboard.aspx.cs" Inherits="MedicineAssistAI.Patient.Dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .dashboard-header { text-align: left; padding-bottom: 20px; border-bottom: 2px solid #ddd; margin-bottom: 30px; }
        .dashboard-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(250px, 1fr)); gap: 20px; }
        .dash-card { background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); text-align: center; text-decoration: none; color: #333; transition: transform 0.2s; border-top: 4px solid #0056b3; }
        .dash-card:hover { transform: translateY(-5px); box-shadow: 0 6px 15px rgba(0,0,0,0.15); }
        .dash-card h3 { color: #0056b3; margin-bottom: 10px; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="dashboard-header">
        <h2>Welcome, <asp:Label ID="lblUserName" runat="server" Text="Patient"></asp:Label></h2>
        <p>Select an option below to manage your healthcare.</p>
    </div>
    <div class="dashboard-grid">
        <a href="MedicineScan.aspx" class="dash-card"><h3>Medicine Scan</h3><p>Upload medication for analysis.</p></a>
        <a href="ReportScan.aspx" class="dash-card"><h3>Report Scan</h3><p>Upload lab reports.</p></a>
        <a href="HealthRecord.aspx" class="dash-card"><h3>Health Records</h3><p>View medical history.</p></a>
        <a href="MedicineReminder.aspx" class="dash-card"><h3>Reminders</h3><p>Manage prescriptions.</p></a>
        <a href="ChatBot.aspx" class="dash-card"><h3>AI ChatBot</h3><p>Consult with AI assistant.</p></a>
        <a href="HealthAnalytics.aspx" class="dash-card"><h3>Analytics</h3><p>View health trends.</p></a>
        <a href="NearClinic.aspx" class="dash-card"><h3>Near Clinic</h3><p>Locate healthcare facilities.</p></a>
        <a href="Profile.aspx" class="dash-card"><h3>Profile</h3><p>Manage account settings.</p></a>
    </div>
</asp:Content>
