<%@ Page Title="Medicine Reminders" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="MedicineReminder.aspx.cs" Inherits="MedicineAssistAI.Patient.MedicineReminder" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .split-container { display: flex; flex-wrap: wrap; gap: 20px; }
        .form-section { flex: 1; min-width: 300px; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .grid-section { flex: 2; min-width: 400px; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); overflow-x: auto; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input { width: 100%; padding: 10px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        .error { color: #d9534f; font-size: 0.9em; margin-top: 5px; display: block; }
        .success { color: #5cb85c; font-weight: bold; margin-bottom: 15px; display: block; }
        .btn { background-color: #0056b3; color: white; padding: 12px 15px; border: none; cursor: pointer; width: 100%; font-size: 16px; border-radius: 4px; font-weight: bold; }
        .btn:hover { background-color: #004494; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        table, th, td { border: 1px solid #ddd; }
        th { background-color: #28a745; color: white; padding: 12px; text-align: left; }
        td { padding: 10px; }
        tr:nth-child(even) { background-color: #f9f9f9; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2 style="margin-bottom: 25px;">⏰ Medicine Reminders</h2>
    
    <div class="split-container">
        <!-- Add Reminder Form -->
        <div class="form-section">
            <h3>Set New Reminder</h3>
            <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the errors below:" />
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
            
            <div class="form-group">
                <label>Medicine Name:</label>
                <asp:TextBox ID="txtMedicine" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqMedicine" runat="server" ControlToValidate="txtMedicine" ErrorMessage="Medicine Name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label>Time (HH:MM):</label>
                <!-- TextMode="Time" provides a nice HTML5 time picker UI -->
                <asp:TextBox ID="txtTime" runat="server" TextMode="Time"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqTime" runat="server" ControlToValidate="txtTime" ErrorMessage="Time is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                
                <!-- RangeValidator to ensure valid 24hr time structure lexically (00:00 to 23:59) -->
                <asp:RangeValidator ID="rngTime" runat="server" ControlToValidate="txtTime" Type="String" 
                    MinimumValue="00:00" MaximumValue="23:59" ErrorMessage="Time must be between 00:00 and 23:59." 
                    CssClass="error" Display="Dynamic"></asp:RangeValidator>
            </div>
            
            <div class="form-group">
                <label>Dosage (e.g. 1 Tablet):</label>
                <asp:TextBox ID="txtDosage" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqDosage" runat="server" ControlToValidate="txtDosage" ErrorMessage="Dosage is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <asp:Button ID="btnAddReminder" runat="server" Text="Save Reminder" CssClass="btn" OnClick="btnAddReminder_Click" />
        </div>

        <!-- View Reminders Grid -->
        <div class="grid-section">
            <h3>Your Schedule</h3>
            <asp:GridView ID="gvReminders" runat="server" AutoGenerateColumns="False" EmptyDataText="No reminders set. Add one now!">
                <Columns>
                    <asp:BoundField DataField="MedicineName" HeaderText="Medicine" />
                    <asp:BoundField DataField="ReminderTime" HeaderText="Time" />
                    <asp:BoundField DataField="Dosage" HeaderText="Dosage" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
