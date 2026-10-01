<%@ Page Title="Medicine Scan" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MedicineScan.aspx.cs" Inherits="MedicineAssistAI.Patient.MedicineScan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .scan-container { max-width: 500px; margin: 0 auto; background: #fff; padding: 30px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 8px; font-weight: bold; color: #333; }
        .form-group input[type="text"], .form-group input[type="file"] { width: 100%; padding: 10px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        .error { color: #d9534f; font-size: 0.9em; margin-top: 5px; display: block; }
        .success { color: #5cb85c; font-size: 1.1em; font-weight: bold; margin-bottom: 20px; display: block; text-align: center; }
        .btn { background-color: #0056b3; color: white; padding: 12px 20px; border: none; cursor: pointer; width: 100%; font-size: 16px; border-radius: 4px; font-weight: bold; transition: background 0.3s; }
        .btn:hover { background-color: #004494; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="scan-container">
        <h2 style="text-align: center; margin-bottom: 10px;">💊 Medicine Scan</h2>
        <p style="text-align: center; color: #666; margin-bottom: 25px;">Upload a picture of your medicine packaging to log it into your AI analysis queue.</p>
        
        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-group">
            <label>Medicine Name or Brief Description:</label>
            <asp:TextBox ID="txtMedicineName" runat="server" placeholder="e.g. Paracetamol 500mg"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtMedicineName" ErrorMessage="Medicine name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label>Upload Image (.jpg, .jpeg, .png only):</label>
            <asp:FileUpload ID="fileUploadMedicine" runat="server" />
            <asp:RequiredFieldValidator ID="reqFile" runat="server" ControlToValidate="fileUploadMedicine" ErrorMessage="Please select a file to upload." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            
            <!-- Custom validator checking the file extension securely on the server -->
            <asp:CustomValidator ID="cvFile" runat="server" ControlToValidate="fileUploadMedicine" 
                ErrorMessage="Invalid file type. Only .jpg and .png are allowed." 
                CssClass="error" Display="Dynamic" OnServerValidate="cvFile_ServerValidate"></asp:CustomValidator>
        </div>

        <asp:Button ID="btnScan" runat="server" Text="Upload & Scan" CssClass="btn" OnClick="btnScan_Click" />
        
        <div style="text-align: center; margin-top: 25px;">
            <a href="Dashboard.aspx" style="color: #666; text-decoration: none; font-weight: bold;">&larr; Back to Dashboard</a>
        </div>
    </div>
</asp:Content>
