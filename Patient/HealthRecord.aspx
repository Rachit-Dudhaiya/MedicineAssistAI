<%@ Page Title="Health Records" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="HealthRecord.aspx.cs" Inherits="MedicineAssistAI.Patient.HealthRecord" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .split-container { display: flex; flex-wrap: wrap; gap: 20px; }
        .form-section { flex: 1; min-width: 300px; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); }
        .grid-section { flex: 2; min-width: 400px; background: #fff; padding: 25px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); overflow-x: auto; }
        .form-group { margin-bottom: 15px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: bold; }
        .form-group input, .form-group textarea { width: 100%; padding: 10px; box-sizing: border-box; border: 1px solid #ccc; border-radius: 4px; }
        .error { color: #d9534f; font-size: 0.9em; margin-top: 5px; display: block; }
        .success { color: #5cb85c; font-weight: bold; margin-bottom: 15px; display: block; }
        .btn { background-color: #0056b3; color: white; padding: 12px 15px; border: none; cursor: pointer; width: 100%; font-size: 16px; border-radius: 4px; font-weight: bold; transition: background 0.3s; }
        .btn:hover { background-color: #004494; }
        table { width: 100%; border-collapse: collapse; margin-top: 15px; }
        table, th, td { border: 1px solid #ddd; }
        th { background-color: #0056b3; color: white; padding: 12px; text-align: left; }
        td { padding: 10px; }
        tr:nth-child(even) { background-color: #f9f9f9; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <h2 style="margin-bottom: 25px;">🩺 My Health Records</h2>
    
    <div class="split-container">
        <!-- Add Record Form -->
        <div class="form-section">
            <h3>Add New Record</h3>
            <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the errors below:" />
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
            
            <div class="form-group">
                <label>Condition / Diagnosis:</label>
                <asp:TextBox ID="txtCondition" runat="server" placeholder="e.g. Hypertension"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqCondition" runat="server" ControlToValidate="txtCondition" ErrorMessage="Condition is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label>Date of Diagnosis:</label>
                <asp:TextBox ID="txtDate" runat="server" TextMode="Date"></asp:TextBox>
                <asp:RequiredFieldValidator ID="reqDate" runat="server" ControlToValidate="txtDate" ErrorMessage="Date is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
            </div>
            
            <div class="form-group">
                <label>Doctor's Notes (Optional):</label>
                <asp:TextBox ID="txtNotes" runat="server" TextMode="MultiLine" Rows="4"></asp:TextBox>
            </div>
            
            <asp:Button ID="btnAddRecord" runat="server" Text="Save Record" CssClass="btn" OnClick="btnAddRecord_Click" />
        </div>

        <!-- View Records Grid -->
        <div class="grid-section">
            <h3>Past Records</h3>
            <asp:GridView ID="gvRecords" runat="server" AutoGenerateColumns="False" EmptyDataText="No health records found. Add one to get started!">
                <Columns>
                    <asp:BoundField DataField="ConditionName" HeaderText="Condition" />
                    <asp:BoundField DataField="RecordDate" HeaderText="Date" DataFormatString="{0:MMM dd, yyyy}" />
                    <asp:BoundField DataField="Notes" HeaderText="Notes" />
                </Columns>
            </asp:GridView>
        </div>
    </div>
</asp:Content>
