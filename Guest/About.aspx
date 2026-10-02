<%@ Page Title="About Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="About.aspx.cs" Inherits="MedicineAssistAI.Guest.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .page-header { border-bottom: 2px solid #0056b3; padding-bottom: 10px; margin-bottom: 20px; }
        .page-header h1 { color: #0056b3; }
        .content-section { background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.1); line-height: 1.6; font-size: 1.1em; color: #444; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-header">
        <h1>About MedicineAssist AI</h1>
    </div>
    
    <div class="content-section">
        <h2>Our Mission</h2>
        <p>MedicineAssist AI is dedicated to bridging the gap between cutting-edge artificial intelligence and everyday healthcare management. We believe that everyone deserves access to fast, reliable, and intelligent medical assistance right at their fingertips.</p>
        
        <h2 style="margin-top: 30px;">Who We Are</h2>
        <p>We are a team of passionate developers and healthcare enthusiasts committed to creating a seamless ecosystem for patients and clinical administrators. Our platform is built using the latest web technologies to ensure maximum security, speed, and reliability.</p>
        
        <h2 style="margin-top: 30px;">Why Choose Us?</h2>
        <p>Unlike traditional health trackers, MedicineAssist AI actively works with you. From scanning complex medical reports and breaking them down into simple terms, to providing a responsive AI ChatBot that understands your health records, our platform is your 24/7 personal medical assistant.</p>
    </div>
</asp:Content>
