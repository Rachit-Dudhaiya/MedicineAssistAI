<%@ Page Title="Sign In" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="SignIn.aspx.cs" Inherits="MedicineAssistAI.Guest.SignIn" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .form-container { max-width: 400px; margin: 0 auto; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input { width: 100%; padding: 10px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        .error { color: #d9534f; font-size: 0.9em; margin-top: 5px; display: block; }
        .btn { background-color: #0056b3; color: white; padding: 12px 15px; border: none; cursor: pointer; width: 100%; font-size: 16px; border-radius: 4px; font-weight: bold; transition: background 0.3s; }
        .btn:hover { background-color: #004494; }
        .links { text-align: center; margin-top: 15px; }
        .links a { margin: 0 10px; color: #0056b3; text-decoration: none; }
        .links a:hover { text-decoration: underline; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="form-container">
        <h2 style="text-align: center; margin-bottom: 20px;">Welcome Back</h2>
        
        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
        <asp:Label ID="lblMessage" runat="server" CssClass="error" Font-Bold="true"></asp:Label>
        
        <div class="form-group">
            <label>Email Address:</label>
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>
        
        <div class="form-group">
            <label>Password:</label>
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqPassword" runat="server" ControlToValidate="txtPassword" ErrorMessage="Password is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>
        
        <asp:Button ID="btnSignIn" runat="server" Text="Sign In" CssClass="btn" OnClick="btnSignIn_Click" />
        
        <div class="links">
            <a href="ForgotPassword.aspx">Forgot Password?</a> | 
            <a href="SignUp.aspx">Create an Account</a>
        </div>
    </div>
</asp:Content>
