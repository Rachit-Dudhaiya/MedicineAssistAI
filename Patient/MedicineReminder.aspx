<%@ Page Title="Medicine Reminders" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MedicineReminder.aspx.cs" Inherits="MedicineAssistAI.Patient.MedicineReminder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .reminder-header-row { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; }
        .reminder-title { font-size: 28px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; letter-spacing: -0.5px; }
        .reminder-subtitle { font-size: 15px; color: #64748b; margin: 0; }

        .btn-add-reminder { background: #0b63e5; color: #ffffff; border: none; padding: 12px 24px; border-radius: 10px; font-size: 14px; font-weight: 700; display: inline-flex; align-items: center; gap: 8px; cursor: pointer; text-decoration: none; transition: background 0.2s; box-shadow: 0 4px 12px rgba(11,99,229,0.25); }
        .btn-add-reminder:hover { background: #084db8; }

        .reminder-grid { display: grid; grid-template-columns: 1fr 340px; gap: 28px; align-items: start; }

        /* Left Column: Schedule Cards */
        .schedule-section-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 24px; margin-bottom: 24px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); }
        .section-time-title { font-size: 16px; font-weight: 800; color: #0f172a; margin: 0 0 16px 0; display: flex; align-items: center; gap: 8px; }

        .med-schedule-item { display: flex; align-items: center; justify-content: space-between; padding: 16px; background: #f8fafc; border: 1px solid #f1f5f9; border-radius: 12px; margin-bottom: 12px; transition: border-color 0.2s; }
        .med-schedule-item:hover { border-color: #bfdbfe; background: #f0f7ff; }

        .med-info-left { display: flex; align-items: center; gap: 14px; }
        .med-icon-box { width: 42px; height: 42px; border-radius: 10px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; font-weight: 700; flex-shrink: 0; }

        .med-name-text { font-size: 15px; font-weight: 800; color: #0f172a; margin: 0 0 2px 0; }
        .med-meta-text { font-size: 12px; color: #64748b; margin: 0; }

        .badge-taken { background: #f1f5f9; color: #64748b; padding: 6px 14px; border-radius: 20px; font-size: 12px; font-weight: 700; display: inline-flex; align-items: center; gap: 4px; }
        .badge-upcoming { background: #f1f5f9; color: #64748b; padding: 6px 14px; border-radius: 20px; font-size: 12px; font-weight: 700; display: inline-flex; align-items: center; gap: 4px; }
        
        .btn-mark-taken { background: #ffffff; border: 1px solid #cbd5e1; color: #0f172a; padding: 8px 16px; border-radius: 8px; font-size: 13px; font-weight: 700; cursor: pointer; transition: all 0.2s; }
        .btn-mark-taken:hover { background: #0b63e5; color: #ffffff; border-color: #0b63e5; }

        /* Right Column: Cards */
        .adherence-card { background: linear-gradient(135deg, #0b63e5 0%, #0047ab 100%); border-radius: 16px; padding: 24px; color: #ffffff; margin-bottom: 24px; box-shadow: 0 4px 14px rgba(11,99,229,0.3); }
        .adherence-title { font-size: 14px; font-weight: 700; opacity: 0.9; margin: 0 0 12px 0; }
        .adherence-num { font-size: 36px; font-weight: 800; margin: 0 0 16px 0; display: flex; align-items: baseline; gap: 8px; }
        .adherence-sub { font-size: 12px; font-weight: 600; opacity: 0.85; }

        .progress-bar-wrap { width: 100%; height: 8px; background: rgba(255,255,255,0.25); border-radius: 10px; overflow: hidden; margin-bottom: 16px; }
        .progress-bar-fill { height: 100%; background: #ffffff; border-radius: 10px; }

        .streak-info { font-size: 12px; font-weight: 700; display: flex; align-items: center; gap: 6px; }

        .refill-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 24px; }
        .refill-header { font-size: 16px; font-weight: 800; color: #dc2626; margin: 0 0 16px 0; display: flex; align-items: center; gap: 8px; }

        .refill-item { display: flex; align-items: center; justify-content: space-between; padding: 12px 0; border-bottom: 1px solid #f1f5f9; }
        .refill-item:last-child { border-bottom: none; }
        .refill-med { font-size: 14px; font-weight: 700; color: #0f172a; margin: 0 0 2px 0; }
        .refill-days { font-size: 11px; color: #dc2626; font-weight: 600; margin: 0; }
        .refill-link { font-size: 12px; font-weight: 700; color: #0b63e5; text-decoration: none; }
        .refill-link:hover { text-decoration: underline; }

        /* Modal Popup Styling */
        .modal-overlay { display: none; position: fixed; top: 0; left: 0; right: 0; bottom: 0; background: rgba(15, 23, 42, 0.5); backdrop-filter: blur(4px); z-index: 1000; align-items: center; justify-content: center; }
        .modal-overlay.active { display: flex; }

        .modal-box { background: #ffffff; border-radius: 20px; width: 100%; max-width: 560px; box-shadow: 0 20px 40px rgba(0,0,0,0.15); overflow: hidden; animation: modalFade 0.2s ease-out; }
        @keyframes modalFade { from { opacity: 0; transform: translateY(10px); } to { opacity: 1; transform: translateY(0); } }

        .modal-header { padding: 24px 28px; border-bottom: 1px solid #e2e8f0; display: flex; align-items: flex-start; justify-content: space-between; }
        .modal-title { font-size: 20px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; }
        .modal-sub { font-size: 13px; color: #64748b; margin: 0; }
        .modal-close-btn { background: none; border: none; font-size: 20px; color: #64748b; cursor: pointer; padding: 4px; border-radius: 50%; display: flex; align-items: center; justify-content: center; }
        .modal-close-btn:hover { background: #f1f5f9; color: #0f172a; }

        .modal-body { padding: 24px 28px; max-height: 70vh; overflow-y: auto; display: flex; flex-direction: column; gap: 18px; }

        .field-group { display: flex; flex-direction: column; gap: 6px; }
        .field-label { font-size: 11px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; }
        .form-input-custom { width: 100%; padding: 11px 14px; border: 1px solid #cbd5e1; border-radius: 10px; font-size: 14px; outline: none; transition: border-color 0.2s; box-sizing: border-box; font-family: inherit; }
        .form-input-custom:focus { border-color: #0b63e5; box-shadow: 0 0 0 3px rgba(11,99,229,0.1); }

        .time-pill-btns { display: flex; gap: 10px; flex-wrap: wrap; }
        .time-pill-btn { border: 1px solid #cbd5e1; background: #ffffff; padding: 10px 16px; border-radius: 10px; font-size: 13px; font-weight: 600; color: #334155; cursor: pointer; display: inline-flex; align-items: center; gap: 6px; }
        .time-pill-btn.selected { background: #eff6ff; border-color: #0b63e5; color: #0b63e5; font-weight: 700; }

        .refill-alert-box { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px; padding: 16px; display: flex; align-items: center; justify-content: space-between; }

        .modal-footer { padding: 20px 28px; background: #f8fafc; border-top: 1px solid #e2e8f0; display: flex; justify-content: flex-end; gap: 12px; }
        .btn-cancel-modal { background: #ffffff; border: 1px solid #cbd5e1; color: #334155; padding: 10px 20px; border-radius: 10px; font-size: 14px; font-weight: 700; cursor: pointer; }
        .btn-cancel-modal:hover { background: #f1f5f9; }
        
        .btn-save-modal { background: #0b63e5; color: #ffffff; border: none; padding: 10px 24px; border-radius: 10px; font-size: 14px; font-weight: 700; cursor: pointer; transition: background 0.2s; }
        .btn-save-modal:hover { background: #084db8; }

        .error { color: #dc2626; font-size: 12px; font-weight: 600; margin-top: 4px; display: block; }
        .success { color: #16a34a; font-size: 14px; font-weight: 700; margin-bottom: 16px; display: block; text-align: center; }

        .btn-add-reminder, .btn-mark-taken, .btn-cancel-modal, .btn-save-modal { min-height: 44px; display: inline-flex; align-items: center; justify-content: center; }

        @media (max-width: 992px) {
            .reminder-grid { grid-template-columns: 1fr; }
            .reminder-header-row { flex-direction: column; align-items: stretch; gap: 16px; }
            .btn-add-reminder { width: 100%; justify-content: center; }
        }

        @media (max-width: 576px) {
            .reminder-title { font-size: 24px; }
            .med-schedule-item { flex-direction: column; align-items: flex-start; gap: 12px; }
            .med-schedule-item button, .med-schedule-item span { width: 100%; justify-content: center; text-align: center; }
            .modal-box { width: 95%; margin: 10px; }
            .modal-header, .modal-body, .modal-footer { padding: 18px; }
            .modal-form-row { grid-template-columns: 1fr !important; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="reminder-header-row">
        <div>
            <h1 class="reminder-title">Medicine Reminders</h1>
            <p class="reminder-subtitle">Manage your daily medication schedule and adherence.</p>
        </div>

        <button type="button" class="btn-add-reminder" onclick="openModal();">
            <span class="material-symbols-outlined" style="font-size: 20px;">add</span>
            <span>Add Reminder</span>
        </button>
    </div>

    <asp:ValidationSummary ID="valSummary" runat="server" ValidationGroup="AddReminderGroup" CssClass="error" HeaderText="Please fix the following errors:" />
    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <!-- Main Content Grid -->
    <div class="reminder-grid">
        <!-- Left Column: Daily Medication Schedule -->
        <div>
            <!-- Morning Section -->
            <div class="schedule-section-card">
                <h3 class="section-time-title">
                    <span class="material-symbols-outlined" style="color: #f59e0b;">wb_sunny</span>
                    Morning
                </h3>

                <!-- Med Item 1 -->
                <div class="med-schedule-item">
                    <div class="med-info-left">
                        <div class="med-icon-box">
                            <span class="material-symbols-outlined">medical_services</span>
                        </div>
                        <div>
                            <h4 class="med-name-text">Amoxicillin</h4>
                            <p class="med-meta-text">500mg &bull; With food</p>
                        </div>
                    </div>
                    <span class="badge-taken">
                        <span class="material-symbols-outlined" style="font-size: 16px;">check_circle</span>
                        Taken
                    </span>
                </div>

                <!-- Med Item 2 -->
                <div class="med-schedule-item">
                    <div class="med-info-left">
                        <div class="med-icon-box" style="background: #f0f7ff; color: #0b63e5;">
                            <span class="material-symbols-outlined">water_drop</span>
                        </div>
                        <div>
                            <h4 class="med-name-text">Lisinopril</h4>
                            <p class="med-meta-text">10mg &bull; After breakfast</p>
                        </div>
                    </div>
                    <button type="button" class="btn-mark-taken" onclick="this.innerHTML='<span class=\'material-symbols-outlined\' style=\'font-size:16px;vertical-align:middle;\'>check_circle</span> Taken'; this.className='badge-taken';">Mark as Taken</button>
                </div>
            </div>

            <!-- Afternoon Section -->
            <div class="schedule-section-card">
                <h3 class="section-time-title">
                    <span class="material-symbols-outlined" style="color: #d97706;">light_mode</span>
                    Afternoon
                </h3>

                <!-- Med Item 3 -->
                <div class="med-schedule-item">
                    <div class="med-info-left">
                        <div class="med-icon-box">
                            <span class="material-symbols-outlined">medical_services</span>
                        </div>
                        <div>
                            <h4 class="med-name-text">Metformin</h4>
                            <p class="med-meta-text">500mg &bull; With lunch</p>
                        </div>
                    </div>
                    <span class="badge-upcoming">
                        <span class="material-symbols-outlined" style="font-size: 16px;">schedule</span>
                        Upcoming
                    </span>
                </div>
            </div>

            <!-- ASP.NET GridView for Dynamic Database Records -->
            <div class="table-responsive">
                <asp:GridView ID="gvReminders" runat="server" AutoGenerateColumns="False" DataKeyNames="ReminderID" CssClass="data-table" GridLines="None" OnRowDeleting="gvReminders_RowDeleting">
                    <Columns>
                        <asp:BoundField DataField="MedicineName" HeaderText="Medicine Name" />
                        <asp:BoundField DataField="Dosage" HeaderText="Dosage" />
                        <asp:BoundField DataField="ReminderTime" HeaderText="Time" />
                        <asp:TemplateField HeaderText="Action">
                            <ItemTemplate>
                                <asp:LinkButton ID="btnDeleteReminder" runat="server" CommandName="Delete" CausesValidation="false"
                                    style="color:#ef4444;font-size:12px;text-decoration:none;font-weight:600;display:inline-flex;align-items:center;gap:4px;">
                                    <span class="material-symbols-outlined" style="font-size:14px;">delete</span> Delete
                                </asp:LinkButton>
                            </ItemTemplate>
                        </asp:TemplateField>
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- Right Column: Adherence & Refill Alerts -->
        <div>
            <!-- Weekly Adherence Blue Card -->
            <div class="adherence-card">
                <div class="adherence-title">Weekly Adherence</div>
                <div class="adherence-num">
                    <asp:Label ID="lblAdherencePct" runat="server" Text="0%"></asp:Label>
                    <span class="adherence-sub"><asp:Label ID="lblAdherenceState" runat="server" Text="this week"></asp:Label></span>
                </div>
                <div class="progress-bar-wrap">
                    <div id="adherenceBar" runat="server" class="progress-bar-fill" style="width: 0%;"></div>
                </div>
                <div class="streak-info">
                    <span class="material-symbols-outlined" style="font-size: 18px;">local_fire_department</span>
                    <asp:Label ID="lblStreakInfo" runat="server" Text="Log doses to build a streak"></asp:Label>
                </div>
            </div>

            <!-- Refill Alerts Card -->
            <div class="refill-card">
                <div class="refill-header">
                    <span class="material-symbols-outlined" style="font-size: 20px;">warning</span>
                    Active Schedule Alerts
                </div>

                <asp:Repeater ID="rptRefillAlerts" runat="server">
                    <ItemTemplate>
                        <div class="refill-item">
                            <div>
                                <h4 class="refill-med"><%# Server.HtmlEncode(Eval("MedicineName").ToString()) %></h4>
                                <p class="refill-days"><%# Server.HtmlEncode(Eval("AlertSubtext").ToString()) %></p>
                            </div>
                            <a href="#" class="refill-link" onclick="showToast('Refill reminder noted for <%# Server.HtmlEncode(Eval("MedicineName").ToString()).Replace("'", "\\'") %>'); return false;">Request Refill</a>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
                <asp:Label ID="lblNoAlerts" runat="server" Visible="false" Text="No active medication alerts." style="font-size:12px;color:#64748b;display:block;"></asp:Label>
            </div>
        </div>
    </div>

    <!-- Create Medicine Reminder Modal -->
    <div class="modal-overlay" id="reminderModal">
        <div class="modal-box">
            <div class="modal-header">
                <div>
                    <h3 class="modal-title">Create Medicine Reminder</h3>
                    <p class="modal-sub">Set up a new medication schedule and alerts.</p>
                </div>
                <button type="button" class="modal-close-btn" onclick="closeModal();"><span class="material-symbols-outlined" style="font-size:18px;">close</span></button>
            </div>

            <div class="modal-body">
                <!-- Medicine Name -->
                <div class="field-group">
                    <label class="field-label">Medicine Name</label>
                    <asp:TextBox ID="txtMedicine" runat="server" CssClass="form-input-custom" placeholder="Start typing medication name..."></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqMedicine" runat="server" ControlToValidate="txtMedicine" ValidationGroup="AddReminderGroup" ErrorMessage="Medicine name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- Dosage & Frequency -->
                <div class="modal-form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="field-group">
                        <label class="field-label">Dosage</label>
                        <asp:TextBox ID="txtDosage" runat="server" CssClass="form-input-custom" placeholder="e.g., 500mg, 1 tablet"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="reqDosage" runat="server" ControlToValidate="txtDosage" ValidationGroup="AddReminderGroup" ErrorMessage="Dosage is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                    </div>

                    <div class="field-group">
                        <label class="field-label">Frequency</label>
                        <asp:DropDownList ID="ddlFrequency" runat="server" CssClass="form-input-custom">
                            <asp:ListItem Text="Daily" Value="Daily"></asp:ListItem>
                            <asp:ListItem Text="Twice a day" Value="Twice a day"></asp:ListItem>
                            <asp:ListItem Text="Weekly" Value="Weekly"></asp:ListItem>
                            <asp:ListItem Text="As Needed" Value="As Needed"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <!-- Time of Day -->
                <div class="field-group">
                    <label class="field-label">Time of Day</label>
                    <div class="time-pill-btns">
                        <div class="time-pill-btn selected"><span class="material-symbols-outlined" style="font-size:15px;vertical-align:middle;margin-right:4px;">light_mode</span> Morning</div>
                        <div class="time-pill-btn"><span class="material-symbols-outlined" style="font-size:15px;vertical-align:middle;margin-right:4px;">wb_sunny</span> Afternoon</div>
                        <div class="time-pill-btn selected"><span class="material-symbols-outlined" style="font-size:15px;vertical-align:middle;margin-right:4px;">wb_twilight</span> Evening</div>
                        <div class="time-pill-btn"><span class="material-symbols-outlined" style="font-size:15px;vertical-align:middle;margin-right:4px;">bedtime</span> Night</div>
                    </div>
                </div>

                <!-- Time Input -->
                <div class="field-group">
                    <label class="field-label">Reminder Time</label>
                    <asp:TextBox ID="txtTime" runat="server" TextMode="Time" CssClass="form-input-custom"></asp:TextBox>
                    <asp:RequiredFieldValidator ID="reqTime" runat="server" ControlToValidate="txtTime" ValidationGroup="AddReminderGroup" ErrorMessage="Reminder time is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                </div>

                <!-- Instructions & Duration with Calendar Date Pickers -->
                <div class="modal-form-row" style="display: grid; grid-template-columns: 1fr 1fr; gap: 16px;">
                    <div class="field-group">
                        <label class="field-label">Instructions</label>
                        <asp:DropDownList ID="ddlInstructions" runat="server" CssClass="form-input-custom">
                            <asp:ListItem Text="With food" Value="With food"></asp:ListItem>
                            <asp:ListItem Text="Before food" Value="Before food"></asp:ListItem>
                            <asp:ListItem Text="After food" Value="After food"></asp:ListItem>
                            <asp:ListItem Text="Empty stomach" Value="Empty stomach"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="field-group">
                        <label class="field-label">Schedule Start Date</label>
                        <asp:TextBox ID="txtStartDate" runat="server" TextMode="Date" CssClass="form-input-custom"></asp:TextBox>
                    </div>
                </div>

                <div class="field-group">
                    <label class="field-label">Schedule End Date</label>
                    <asp:TextBox ID="txtEndDate" runat="server" TextMode="Date" CssClass="form-input-custom"></asp:TextBox>
                </div>

                <!-- Refill Alert Box -->
                <div class="refill-alert-box">
                    <div>
                        <div style="font-size: 14px; font-weight: 700; color: #0f172a;">Refill Alert</div>
                        <div style="font-size: 12px; color: #64748b;">Remind me when I have few doses left</div>
                    </div>
                    <div style="display: flex; align-items: center; gap: 8px;">
                        <span style="font-size: 12px; font-weight: 600;">At</span>
                        <input type="number" value="10" class="form-input-custom" style="width: 60px; text-align: center; padding: 6px;" />
                        <span style="font-size: 12px; font-weight: 600;">doses</span>
                    </div>
                </div>
            </div>

            <div class="modal-footer">
                <button type="button" class="btn-cancel-modal" onclick="closeModal();">Cancel</button>
                <asp:Button ID="btnAddReminder" runat="server" Text="Save Reminder" CssClass="btn-save-modal" ValidationGroup="AddReminderGroup" OnClick="btnAddReminder_Click" />
            </div>
        </div>
    </div>

    <script>
        function openModal() {
            document.getElementById('reminderModal').classList.add('active');
        }
        function closeModal() {
            document.getElementById('reminderModal').classList.remove('active');
        }
    </script>
</asp:Content>
