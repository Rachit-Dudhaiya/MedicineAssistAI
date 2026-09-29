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
</asp:Content>
