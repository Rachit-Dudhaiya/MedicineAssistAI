<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="MedicineAssistAI.Patient.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-container { max-width: 500px; margin: 0 auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: bold; color: #333; }
        .form-group input { width: 100%; padding: 12px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; font-size: 1em; }
        .error { color: #d9534f; font-size: 0.9em; margin-top: 5px; display: block; }
        .success { color: #5cb85c; font-size: 1.1em; font-weight: bold; margin-bottom: 20px; display: block; text-align: center; }
        .btn { background-color: #0056b3; color: white; padding: 12px 20px; border: none; cursor: pointer; width: 100%; font-size: 16px; border-radius: 4px; font-weight: bold; transition: background 0.3s; }
        .btn:hover { background-color: #004494; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="profile-container">
        <h2 style="text-align: center; margin-bottom: 20px;">My Profile</h2>
        
        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-group">
            <label>Full Name:</label>
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label>Email Address:</label>
            <asp:TextBox ID="txtEmail" runat="server" ReadOnly="true" BackColor="#e9ecef" ToolTip="Email cannot be changed directly for security reasons."></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Phone Number:</label>
            <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
            <asp:RegularExpressionValidator ID="regPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Invalid phone number format." ValidationExpression="^\d{10,15}$" CssClass="error" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn" OnClick="btnUpdate_Click" />
        
        <div style="text-align: center; margin-top: 25px;">
            <a href="Dashboard.aspx" style="color: #666; text-decoration: none; font-weight: bold;">&larr; Back to Dashboard</a>
        </div>
    </div>
</asp:Content>
