<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .hero {
            text-align: center;
            padding: 80px 20px;
            background: linear-gradient(180deg, #f8fafc 0%, #edf2f7 100%);
            border-radius: 12px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            margin-bottom: 40px;
        }
        .hero h1 { color: #0b63e5; font-size: 3em; font-weight: 800; margin-bottom: 20px; }
        .hero p { font-size: 1.25em; color: #4a5568; max-width: 750px; margin: 0 auto 30px; line-height: 1.6; }
        .hero-btns { display: flex; justify-content: center; gap: 16px; flex-wrap: wrap; }
        .btn-primary { background: #0b63e5; color: #ffffff; padding: 12px 32px; border-radius: 50px; font-weight: 600; font-size: 16px; text-decoration: none; display: inline-block; transition: background 0.2s ease; }
        .btn-primary:hover { background: #084bb3; color: #ffffff; }
        .btn-secondary { display: inline-flex; align-items: center; padding: 12px 32px; border-radius: 50px; font-weight: 600; font-size: 16px; color: #0b63e5; border: 1.5px solid #0b63e5; text-decoration: none; }
        .btn-secondary:hover { background: #0b63e5; color: #ffffff; }
        .features-grid { display: flex; justify-content: space-between; gap: 20px; margin-top: 30px; flex-wrap: wrap; }
        .feature-box { background: #ffffff; padding: 30px 20px; border-radius: 12px; flex: 1 1 30%; min-width: 250px; text-align: center; box-shadow: 0 4px 10px rgba(0,0,0,0.05); border: 1px solid #e2e8f0; }
        .feature-box h3 { color: #1a202c; font-size: 1.4em; margin-bottom: 12px; }
        .feature-box p { color: #718096; font-size: 1em; line-height: 1.5; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="hero">
        <h1>Welcome to MedicineAssist AI</h1>
        <p>Your intelligent healthcare companion for scanning reports, tracking medicines, and getting precision AI-driven health insights.</p>
        <div class="hero-btns">
            <a href="SignUp.aspx" class="btn-primary">Get Started</a>
            <a href="HowItWorks.aspx" class="btn-secondary">Learn More</a>
        </div>
    </div>

    <div class="features-grid">
        <div class="feature-box">
            <h3>Extract Data</h3>
            <p>Scan physical medical reports easily and extract key clinical details instantly.</p>
        </div>
        <div class="feature-box">
            <h3>AI Chat</h3>
            <p>Interactive medical assistance bot to answer your healthcare and medication queries.</p>
        </div>
        <div class="feature-box">
            <h3>Smart Reminders</h3>
            <p>Never miss your medication again with automated smart schedules and alerts.</p>
        </div>
    </div>
</asp:Content>
