<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Contact.aspx.cs" Inherits="MedicineAssistAI.Guest.Contact" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .contact-container { max-width: 600px; margin: 0 auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: bold; }
        .form-group input, .form-group textarea { width: 100%; padding: 12px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; font-family: inherit; }
        .error { color: #d9534f; font-size: 0.9em; margin-top: 5px; display: block; }
        .success { color: #5cb85c; font-size: 1.1em; font-weight: bold; margin-bottom: 20px; display: block; text-align: center; }
        .btn { background-color: #0056b3; color: white; padding: 12px 20px; border: none; cursor: pointer; width: 100%; font-size: 16px; border-radius: 4px; font-weight: bold; transition: background 0.3s; }
        .btn:hover { background-color: #004494; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="contact-container">
        <h2 style="text-align: center; margin-bottom: 10px;">Contact Us</h2>
        <p style="text-align: center; color: #666; margin-bottom: 25px;">Have questions or feedback? We'd love to hear from you.</p>

        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-group">
            <label>Full Name:</label>
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label>Email Address:</label>
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Email is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            <asp:RegularExpressionValidator ID="regEmail" runat="server" ControlToValidate="txtEmail" ErrorMessage="Invalid email format." ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*" CssClass="error" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <div class="form-group">
            <label>Message:</label>
            <asp:TextBox ID="txtMessage" runat="server" TextMode="MultiLine" Rows="5"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqMessage" runat="server" ControlToValidate="txtMessage" ErrorMessage="Message is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <asp:Button ID="btnSubmit" runat="server" Text="Send Message" CssClass="btn" OnClick="btnSubmit_Click" />
    </div>
</asp:Content>
