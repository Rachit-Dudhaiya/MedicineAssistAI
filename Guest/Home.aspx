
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
</asp:Content>