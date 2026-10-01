<%@ Page Title="How It Works" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HowItWorks.aspx.cs" Inherits="MedicineAssistAI.Guest.HowItWorks" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .page-header { border-bottom: 2px solid #0056b3; padding-bottom: 10px; margin-bottom: 20px; }
        .page-header h1 { color: #0056b3; }
        .step { background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); margin-bottom: 20px; display: flex; align-items: center; }
        .step-number { font-size: 3em; color: #0056b3; font-weight: bold; margin-right: 30px; min-width: 50px; text-align: center; }
        .step-content h3 { margin-top: 0; color: #333; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>How It Works</h1>
    </div>
    
    <div class="step">
        <div class="step-number">1</div>
        <div class="step-content">
            <h3>Create an Account</h3>
            <p>Start by signing up as a Patient. Your data is securely stored and completely private. Once registered, sign in to access your personal dashboard.</p>
        </div>
    </div>

    <div class="step">
        <div class="step-number">2</div>
        <div class="step-content">
            <h3>Upload & Scan</h3>
            <p>Use the Medicine Scan or Report Scan tools to upload images or PDFs of your medical documents. The system processes these instantly.</p>
        </div>
    </div>

    <div class="step">
        <div class="step-number">3</div>
        <div class="step-content">
            <h3>AI Analysis</h3>
            <p>Behind the scenes, our AI engine reads the text, identifies key medical terms, and generates an easy-to-understand summary of your health data.</p>
        </div>
    </div>

    <div class="step">
        <div class="step-number">4</div>
        <div class="step-content">
            <h3>Take Action</h3>
            <p>Save the records to your profile, schedule medicine reminders based on the analysis, or chat with the AI for follow-up questions.</p>
        </div>
    </div>
</asp:Content>
