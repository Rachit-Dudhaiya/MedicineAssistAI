<%@ Page Title="Features" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Features.aspx.cs" Inherits="MedicineAssistAI.Guest.Features" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .page-header { border-bottom: 2px solid #0056b3; padding-bottom: 10px; margin-bottom: 20px; }
        .page-header h1 { color: #0056b3; }
        .feature-list { list-style: none; padding: 0; }
        .feature-list li { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); margin-bottom: 15px; }
        .feature-list h3 { color: #0056b3; margin-top: 0; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>Platform Features</h1>
    </div>
    
    <ul class="feature-list">
        <li>
            <h3>🩺 Intelligent Medicine Scan</h3>
            <p>Simply upload a picture of any medication packaging. Our AI extracts the text, identifies the medicine, and provides critical information like usage, dosage, and side effects.</p>
        </li>
        <li>
            <h3>📄 Medical Report Analysis</h3>
            <p>Upload PDF or image files of your lab reports. The AI will summarize the findings in plain English so you can understand your health metrics better.</p>
        </li>
        <li>
            <h3>🤖 24/7 AI ChatBot</h3>
            <p>Chat with our specialized medical assistant to get quick answers to common health inquiries and medication interactions.</p>
        </li>
        <li>
            <h3>⏰ Smart Medication Reminders</h3>
            <p>Manage your prescriptions easily. Set schedules and let MedicineAssist AI notify you exactly when it's time to take your pills.</p>
        </li>
        <li>
            <h3>🏥 Find Nearby Clinics</h3>
            <p>Using location data, quickly locate the nearest verified hospitals, clinics, and pharmacies during an emergency.</p>
        </li>
    </ul>
</asp:Content>
