<<<<<<< HEAD
<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Hero Section Preview -->
    <section style="padding: 80px 24px; text-align: center; background: linear-gradient(180deg, #f8fafc 0%, #edf2f7 100%);">
        <div style="max-width: 800px; margin: 0 auto;">
            <h1 style="font-size: 44px; font-weight: 800; color: #0f172a; margin-bottom: 20px;">
                Your Personal <span style="color: #0b63e5;">AI Healthcare</span> Assistant
            </h1>
            <p style="font-size: 18px; color: #64748b; margin-bottom: 32px; line-height: 1.6;">
                Experience seamless management of your medications, clinical health patterns, and overall health journey. Powered by precision AI to keep you and your family safer.
            </p>
            <div style="display: flex; justify-content: center; gap: 16px;">
                <a href="#" class="btn-get-started" style="padding: 12px 32px; font-size: 16px;">Get Started</a>
                <a href="#" style="display: inline-flex; align-items: center; padding: 12px 32px; border-radius: 50px; font-weight: 600; font-size: 16px; color: #0b63e5; border: 1.5px solid #0b63e5; text-decoration: none;">Learn More</a>
            </div>
        </div>
    </section>
=======
<%@ Page Title="Home" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="MedicineAssistAI.Guest.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .hero { text-align: center; padding: 80px 20px; background-color: #fff; border-radius: 10px; box-shadow: 0 4px 10px rgba(0,0,0,0.05); }
        .hero h1 { color: #0056b3; font-size: 3em; margin-bottom: 20px; }
        .hero p { font-size: 1.2em; color: #666; margin-bottom: 30px; }
        .features-grid { display: flex; justify-content: space-around; margin-top: 50px; flex-wrap: wrap; }
        .feature-box { background: #f9f9f9; padding: 20px; border-radius: 8px; width: 30%; margin-bottom: 20px; text-align: center; box-shadow: 0 2px 5px rgba(0,0,0,0.1); }
        .feature-box h3 { color: #333; }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="hero">
        <h1>Welcome to MedicineAssist AI</h1>
        <p>Your intelligent healthcare companion for scanning reports, tracking medicines, and getting AI-driven insights.</p>
        <a href="SignUp.aspx" class="btn" style="text-decoration:none; font-size: 1.1em; padding: 15px 30px;">Get Started</a>
    </div>
    <div class="features-grid">
        <div class="feature-box">
            <h3>Extract Data</h3>
            <p>Scan physical medical reports easily.</p>
        </div>
        <div class="feature-box">
            <h3>AI Chat</h3>
            <p>Interactive medical assistance bot.</p>
        </div>
        <div class="feature-box">
            <h3>Smart Reminders</h3>
            <p>Never miss your medication again.</p>
        </div>
    </div>
>>>>>>> origin/kanhai
</asp:Content>
