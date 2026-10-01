<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="MedicineAssistAI.Guest.ForgotPassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-container { max-width: 400px; margin: 0 auto; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input { width: 100%; padding: 10px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        .error { color: #d9534f; font-size: 0.9em; margin-top: 5px; display: block; }
        .success { color: #5cb85c; font-weight: bold; margin-bottom: 15px; display: block; }
        .btn { background-color: #0056b3; color: white; padding: 12px 15px; border: none; cursor: pointer; width: 100%; font-size: 16px; border-radius: 4px; font-weight: bold; transition: background 0.3s; }
        .btn:hover { background-color: #004494; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-container">
        <h2 style="text-align: center; margin-bottom: 10px;">Recover Password</h2>
        <p style="text-align: center; color: #666; margin-bottom: 20px;">Enter your email address to reset your password.</p>
        
        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
        <asp:Label ID="lblMessage" runat="server"></asp:Label>
        
        <div class="form-group">
            <label>Email Address:</label>
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email format." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="error" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>
        
        <asp:Button ID="btnCheckEmail" runat="server" Text="Reset Password" CssClass="btn" OnClick="btnCheckEmail_Click" />
        
        <p style="text-align:center; margin-top:20px;">
            <a href="SignIn.aspx" style="color: #0056b3;">Back to Sign In</a>
        </p>
    </div>
</asp:Content>
