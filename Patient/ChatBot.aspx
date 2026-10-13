<%@ Page Title="AI Health Assistant" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ChatBot.aspx.cs" Inherits="MedicineAssistAI.Patient.ChatBot" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        /* Chat Layout - Eliminate bottom dead gap while keeping footer */
        .patient-main-content {
            padding: 18px 24px !important;
            box-sizing: border-box !important;
        }

        .chat-page-layout {
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 20px;
            height: calc(100vh - 101px);
            min-height: 580px;
        }

        .chat-main-area {
            display: flex;
            flex-direction: column;
            background: #ffffff;
            border: 1px solid #e2e8f0;
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 4px 14px rgba(0,0,0,0.02);
            height: 100%;
            min-height: 0;
        }
        .chat-history-scroll {
            flex: 1;
            min-height: 0;
            padding: 20px 24px;
            overflow-y: auto;
            display: flex;
            flex-direction: column;
            gap: 18px;
            background: #f8fafc;
        }

        /* Sleek modern scrollbars */
        .chat-history-scroll::-webkit-scrollbar,
        .chat-side-panel::-webkit-scrollbar {
            width: 6px;
        }
        .chat-history-scroll::-webkit-scrollbar-track,
        .chat-side-panel::-webkit-scrollbar-track {
            background: transparent;
        }
        .chat-history-scroll::-webkit-scrollbar-thumb,
        .chat-side-panel::-webkit-scrollbar-thumb {
            background: #cbd5e1;
            border-radius: 4px;
        }
        .chat-history-scroll::-webkit-scrollbar-thumb:hover,
        .chat-side-panel::-webkit-scrollbar-thumb:hover {
            background: #94a3b8;
        }

        .date-divider { text-align: center; margin: 6px 0; }
        .date-pill { background: #e2e8f0; color: #475569; font-size: 11px; font-weight: 700; padding: 4px 14px; border-radius: 20px; }

        .msg-row { display: flex; gap: 12px; max-width: 85%; align-items: flex-start; }
        .msg-row.user { margin-left: auto; flex-direction: row-reverse; }

        .msg-avatar-bot { width: 36px; height: 36px; border-radius: 10px; background: #0b63e5; color: #ffffff; display: flex; align-items: center; justify-content: center; flex-shrink: 0; box-shadow: 0 2px 8px rgba(11,99,229,0.3); }
        .msg-avatar-user { width: 36px; height: 36px; border-radius: 50%; background: #64748b; color: #ffffff; display: flex; align-items: center; justify-content: center; flex-shrink: 0; }

        .msg-bubble { padding: 16px 20px; border-radius: 16px; font-size: 14px; line-height: 1.6; position: relative; }
        .msg-row.bot .msg-bubble { background: #ffffff; color: #1e293b; border: 1px solid #e2e8f0; border-top-left-radius: 4px; box-shadow: 0 2px 6px rgba(0,0,0,0.03); }
        .msg-row.user .msg-bubble { background: #006970; color: #ffffff; border-top-right-radius: 4px; }

        .msg.msg-user {
            align-self: flex-end;
            background: #006970;
            color: #ffffff;
            padding: 14px 18px;
            border-radius: 16px;
            border-top-right-radius: 4px;
            max-width: 80%;
            font-size: 14px;
            line-height: 1.6;
        }
        .msg.msg-bot {
            align-self: flex-start;
            background: #ffffff;
            color: #1e293b;
            border: 1px solid #e2e8f0;
            padding: 14px 18px;
            border-radius: 16px;
            border-top-left-radius: 4px;
            max-width: 85%;
            font-size: 14px;
            line-height: 1.6;
            box-shadow: 0 2px 6px rgba(0,0,0,0.03);
        }

        .msg-time { font-size: 10px; color: #94a3b8; margin-top: 6px; display: block; }
        .msg-row.user .msg-time { color: rgba(255,255,255,0.8); text-align: right; }

        .interaction-card { background: #f0f7ff; border: 1px solid #bfdbfe; border-left: 4px solid #0b63e5; border-radius: 12px; padding: 14px 18px; margin-top: 12px; }
        .interaction-title { font-size: 13px; font-weight: 700; color: #1d4ed8; display: flex; align-items: center; gap: 6px; margin-bottom: 6px; }
        .interaction-text { font-size: 12px; color: #334155; margin: 0 0 12px 0; line-height: 1.5; }
        .interaction-btns { display: flex; gap: 8px; flex-wrap: wrap; }
        .interaction-btn { background: #ffffff; border: 1px solid #cbd5e1; color: #0b63e5; padding: 6px 12px; border-radius: 8px; font-size: 12px; font-weight: 700; cursor: pointer; text-decoration: none; transition: background 0.2s; }
        .interaction-btn:hover { background: #eff6ff; }

        .chat-input-bar { padding: 14px 20px; background: #ffffff; border-top: 1px solid #e2e8f0; flex-shrink: 0; }
        .chat-input-inner { display: flex; align-items: center; gap: 12px; background: #ffffff; border: 1px solid #cbd5e1; border-radius: 30px; padding: 6px 12px 6px 18px; transition: border-color 0.2s; box-shadow: 0 2px 8px rgba(0,0,0,0.03); }
        .chat-input-inner:focus-within { border-color: #0b63e5; }
        .chat-input-field { flex: 1; border: none; outline: none; font-size: 14px; background: transparent; font-family: inherit; }

        .icon-btn { background: none; border: none; color: #64748b; cursor: pointer; padding: 6px; display: flex; align-items: center; justify-content: center; transition: color 0.2s; }
        .icon-btn:hover { color: #0b63e5; }

        .btn-chat-send { width: 44px; height: 44px; border-radius: 50%; background: #006970; color: #ffffff; border: none; display: flex; align-items: center; justify-content: center; cursor: pointer; transition: background 0.2s; text-decoration: none; flex-shrink: 0; }
        .btn-chat-send:hover { background: #005258; color: #ffffff; }

        /* Right Sidebar */
        .chat-side-panel { display: flex; flex-direction: column; gap: 16px; overflow-y: auto; height: 100%; min-height: 0; padding-right: 2px; }
        .side-panel-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 18px; flex-shrink: 0; }
        .side-panel-title { font-size: 11px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.8px; margin: 0 0 12px 0; display: flex; align-items: center; gap: 6px; }

        .prompt-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 10px 12px; margin-bottom: 8px; cursor: pointer; transition: all 0.2s; text-decoration: none; display: block; min-height: 40px; }
        .prompt-card:last-child { margin-bottom: 0; }
        .prompt-card:hover { border-color: #0b63e5; background: #f0f7ff; transform: translateY(-1px); }
        .prompt-q { font-size: 12px; font-weight: 700; color: #0f172a; margin: 0 0 2px 0; }
        .prompt-sub { font-size: 11px; color: #64748b; margin: 0; }

        .context-user-row { display: flex; align-items: center; gap: 12px; margin-bottom: 12px; }
        .context-avatar { width: 38px; height: 38px; border-radius: 50%; background: #0b63e5; color: #ffffff; display: flex; align-items: center; justify-content: center; font-weight: 700; font-size: 15px; }
        .context-name { font-size: 14px; font-weight: 800; color: #0f172a; margin: 0; }
        .context-details { font-size: 11px; color: #64748b; margin: 0; }

        .metric-row { margin-bottom: 8px; }
        .metric-row:last-child { margin-bottom: 0; }
        .metric-header { display: flex; justify-content: space-between; font-size: 11px; font-weight: 700; margin-bottom: 4px; }
        .progress-bar-bg { width: 100%; height: 6px; background: #e2e8f0; border-radius: 10px; overflow: hidden; }
        .progress-bar-fill { height: 100%; border-radius: 10px; }

        .shared-files-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 10px; }
        .file-tile { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 10px; text-align: center; text-decoration: none; color: #1e293b; transition: background 0.2s; min-height: 40px; display: flex; flex-direction: column; align-items: center; justify-content: center; }
        .file-tile:hover { background: #eff6ff; border-color: #bfdbfe; }

        @media (max-width: 992px) {
            .patient-main-content { padding: 16px !important; }
            .chat-page-layout { grid-template-columns: 1fr; height: auto; min-height: auto; gap: 20px; }
            .chat-main-area { height: 520px; }
            .chat-side-panel { height: auto; overflow: visible; }
        }

        @media (max-width: 576px) {
            .chat-main-area { height: calc(100vh - 160px); min-height: 420px; border-radius: 14px; }
            .msg-row { max-width: 95%; }
            .msg-bubble { padding: 12px 14px; font-size: 13px; }
            .chat-input-bar { padding: 10px 14px; }
            .chat-input-inner { padding: 4px 8px 4px 12px; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="chat-page-layout">
        <!-- Main Chat feed -->
        <div class="chat-main-area">
            <div class="chat-history-scroll" id="chatScroll">
                <!-- Date Divider -->
                <div class="date-divider">
                    <span class="date-pill">Today, October 24th</span>
                </div>

                <!-- Bot Message 1 -->
                <div class="msg-row bot">
                    <div class="msg-avatar-bot">
                        <span class="material-symbols-outlined" style="font-size: 20px;">smart_toy</span>
                    </div>
                    <div>
                        <div class="msg-bubble">
                            <div style="font-weight: 700; color: #0b63e5; font-size: 12px; margin-bottom: 4px;">MedAssist AI</div>
                            Hello Dr. Mitchell. I've analyzed the recent lab results for Patient ID #8842. Is there anything specific you'd like to discuss or should we go over the elevated creatinine levels?
                        </div>
                        <span class="msg-time">10:42 AM</span>
                    </div>
                </div>

                <!-- User Message 1 -->
                <div class="msg-row user">
                    <div class="msg-avatar-user">
                        <span class="material-symbols-outlined" style="font-size: 20px;">person</span>
                    </div>
                    <div>
                        <div class="msg-bubble">
                            Summarize the patient's medication history and cross-reference it with the current report. Any potential drug-lab interactions?
                        </div>
                        <span class="msg-time">10:43 AM</span>
                    </div>
                </div>

                <!-- Bot Message 2 -->
                <div class="msg-row bot">
                    <div class="msg-avatar-bot">
                        <span class="material-symbols-outlined" style="font-size: 20px;">smart_toy</span>
                    </div>
                    <div>
                        <div class="msg-bubble">
                            Analysis complete. I've identified one critical interaction and two secondary observations.

                            <div class="interaction-card">
                                <div class="interaction-title">
                                    <span class="material-symbols-outlined" style="font-size: 18px;">bolt</span>
                                    Potential Interaction Detected
                                </div>
                                <p class="interaction-text">
                                    The patient's current dose of <strong>Lisinopril (20mg)</strong> may be contributing to the elevated potassium levels observed in today's report (5.4 mEq/L).
                                </p>
                                <div class="interaction-btns">
                                    <a href="ReportScan.aspx" class="interaction-btn">View Lab History</a>
                                    <a href="MedicineReminder.aspx" class="interaction-btn">Adjust Dosage AI Tool</a>
                                </div>
                            </div>
                        </div>
                        <span class="msg-time">10:45 AM</span>
                    </div>
                </div>

                <!-- Dynamic Code-Behind Chat Output -->
                <asp:Literal ID="litChatHistory" runat="server"></asp:Literal>
            </div>

            <!-- Input Bar -->
            <div class="chat-input-bar">
                <div class="chat-input-inner">
                    <button type="button" class="icon-btn" title="Attach file">
                        <span class="material-symbols-outlined">attach_file</span>
                    </button>
                    <button type="button" class="icon-btn" title="Take photo">
                        <span class="material-symbols-outlined">photo_camera</span>
                    </button>

                    <asp:TextBox ID="txtMessage" runat="server" CssClass="chat-input-field" placeholder="Ask about clinical guidelines, dosage, or report analysis..."></asp:TextBox>

                    <button type="button" class="icon-btn" title="Voice input">
                        <span class="material-symbols-outlined">mic</span>
                    </button>

                    <asp:LinkButton ID="btnSend" runat="server" OnClick="btnSend_Click" CssClass="btn-chat-send" title="Send Message">
                        <span class="material-symbols-outlined" style="font-size: 20px;">send</span>
                    </asp:LinkButton>
                </div>
            </div>
        </div>

        <!-- Right Side Panel: Suggested Questions & Context -->
        <div class="chat-side-panel">
            <!-- Suggested Questions -->
            <div class="side-panel-card">
                <div class="side-panel-title">
                    <span class="material-symbols-outlined" style="font-size: 16px; color: #0b63e5;">push_pin</span>
                    Suggested Questions
                </div>

                <a href="javascript:void(0);" onclick="document.getElementById('<%= txtMessage.ClientID %>').value='What does my report mean?';" class="prompt-card">
                    <div class="prompt-q">"What does my report mean?"</div>
                    <div class="prompt-sub">Get a layperson's or clinical summary</div>
                </a>

                <a href="javascript:void(0);" onclick="document.getElementById('<%= txtMessage.ClientID %>').value='Side effects of Metformin?';" class="prompt-card">
                    <div class="prompt-q">"Side effects of Metformin?"</div>
                    <div class="prompt-sub">Review pharmacology and risks</div>
                </a>

                <a href="javascript:void(0);" onclick="document.getElementById('<%= txtMessage.ClientID %>').value='Compare with last month\'s labs';" class="prompt-card">
                    <div class="prompt-q">"Compare with last month's labs"</div>
                    <div class="prompt-sub">Trend analysis and visual shifts</div>
                </a>

                <a href="javascript:void(0);" onclick="document.getElementById('<%= txtMessage.ClientID %>').value='Clinical guidelines for Stage 2 CKD';" class="prompt-card">
                    <div class="prompt-q">"Clinical guidelines for Stage 2 CKD"</div>
                    <div class="prompt-sub">Referencing latest KDIGO standards</div>
                </a>
            </div>

            <!-- Current Context -->
            <div class="side-panel-card">
                <div class="side-panel-title">
                    <span class="material-symbols-outlined" style="font-size: 16px; color: #0b63e5;">person</span>
                    Current Context
                </div>

                <div class="context-user-row">
                    <div class="context-avatar">J</div>
                    <div>
                        <h4 class="context-name">James T. Wilson</h4>
                        <p class="context-details">64 Y.O. Male &bull; Type 2 Diabetes</p>
                    </div>
                </div>

                <div class="metric-row">
                    <div class="metric-header">
                        <span style="color: #64748b;">A1C</span>
                        <span style="color: #dc2626;">7.8% <span class="material-symbols-outlined" style="font-size:14px;vertical-align:middle;">arrow_upward</span></span>
                    </div>
                    <div class="progress-bar-bg">
                        <div class="progress-bar-fill" style="width: 78%; background: #dc2626;"></div>
                    </div>
                </div>

                <div class="metric-row">
                    <div class="metric-header">
                        <span style="color: #64748b;">BMI</span>
                        <span style="color: #1e293b;">29.2</span>
                    </div>
                    <div class="progress-bar-bg">
                        <div class="progress-bar-fill" style="width: 65%; background: #16a34a;"></div>
                    </div>
                </div>
            </div>

            <!-- Shared Files -->
            <div class="side-panel-card">
                <div class="side-panel-title">
                    <span class="material-symbols-outlined" style="font-size: 16px; color: #0b63e5;">folder_open</span>
                    Shared Files
                </div>

                <div class="shared-files-grid">
                    <a href="ReportScan.aspx" class="file-tile">
                        <span class="material-symbols-outlined" style="color: #0b63e5; font-size: 24px; display: block; margin-bottom: 4px;">picture_as_pdf</span>
                        <span style="font-size: 10px; font-weight: 700;">LAB_OCT24</span>
                    </a>
                    <a href="ReportScan.aspx" class="file-tile">
                        <span class="material-symbols-outlined" style="color: #16a34a; font-size: 24px; display: block; margin-bottom: 4px;">image</span>
                        <span style="font-size: 10px; font-weight: 700;">XRAY_CHEST</span>
                    </a>
                </div>
            </div>
        </div>
    </div>

    <script>
        document.addEventListener("DOMContentLoaded", function () {
            var chatBox = document.getElementById("chatScroll");
            if (chatBox) {
                chatBox.scrollTop = chatBox.scrollHeight;
            }
        });
    </script>
</asp:Content>
