<%@ Page Title="AI ChatBot" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ChatBot.aspx.cs" Inherits="MedicineAssistAI.Patient.ChatBot" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .chat-container { max-width: 600px; margin: 0 auto; background: #fff; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); overflow: hidden; display: flex; flex-direction: column; height: 60vh; min-height: 400px; }
        .chat-header { background: #0056b3; color: white; padding: 15px; text-align: center; font-weight: bold; font-size: 1.2em; }
        .chat-box { flex: 1; padding: 20px; overflow-y: auto; background-color: #f4f7f6; display: flex; flex-direction: column; gap: 15px; }
        
        .msg { max-width: 80%; padding: 12px 16px; border-radius: 8px; font-size: 0.95em; line-height: 1.4; word-wrap: break-word; }
        .msg-bot { background-color: #e9ecef; color: #333; align-self: flex-start; border-bottom-left-radius: 0; }
        .msg-user { background-color: #0056b3; color: white; align-self: flex-end; border-bottom-right-radius: 0; }
        
        .chat-input-area { padding: 15px; background: #fff; border-top: 1px solid #ddd; display: flex; gap: 10px; }
        .chat-input-area input { flex: 1; padding: 10px; border: 1px solid #ccc; border-radius: 20px; outline: none; }
        .btn-send { background-color: #0056b3; color: white; padding: 10px 20px; border: none; cursor: pointer; border-radius: 20px; font-weight: bold; }
        .btn-send:hover { background-color: #004494; }
        .error { color: #d9534f; font-size: 0.85em; padding-left: 15px; margin-top: 5px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="chat-container">
        <div class="chat-header">
            🤖 MedicineAssist AI ChatBot
        </div>
        
        <div class="chat-box" id="divChatBox" runat="server">
            <div class="msg msg-bot">
                Hello! I am your AI Medical Assistant. I can help you understand your reports, scan results, or medicine usage. How can I help you today?
            </div>
            <asp:Literal ID="litChatHistory" runat="server"></asp:Literal>
        </div>
        
        <div style="background:#fff; padding: 0 15px;">
            <asp:RequiredFieldValidator ID="reqMessage" runat="server" ControlToValidate="txtMessage" ErrorMessage="You cannot send an empty message." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="chat-input-area">
            <asp:TextBox ID="txtMessage" runat="server" placeholder="Type your health query here..."></asp:TextBox>
            <asp:Button ID="btnSend" runat="server" Text="Send" CssClass="btn-send" OnClick="btnSend_Click" />
        </div>
    </div>
</asp:Content>
