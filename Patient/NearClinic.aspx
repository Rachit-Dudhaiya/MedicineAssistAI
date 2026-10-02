<%@ Page Title="Near Clinic" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="NearClinic.aspx.cs" Inherits="MedicineAssistAI.Patient.NearClinic" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .clinic-header { text-align: center; margin-bottom: 30px; }
        .clinic-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 20px; }
        .clinic-card { background: #fff; padding: 20px; border-radius: 8px; box-shadow: 0 4px 10px rgba(0,0,0,0.1); border-left: 5px solid #17a2b8; }
        .clinic-card h3 { color: #17a2b8; margin-top: 0; margin-bottom: 10px; font-size: 1.3em; }
        .clinic-info { color: #555; line-height: 1.5; font-size: 0.95em; }
        .clinic-distance { font-weight: bold; color: #d9534f; margin-top: 15px; display: inline-block; background: #ffebeb; padding: 5px 10px; border-radius: 4px; }
        .error { color: #d9534f; text-align: center; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="clinic-header">
        <h2>🏥 Clinics Near You</h2>
        <p style="color: #666;">Find nearby hospitals and pharmacies based on your location.</p>
        <asp:Label ID="lblMessage" runat="server" CssClass="error"></asp:Label>
    </div>

    <div class="clinic-grid">
        <asp:Repeater ID="rptClinics" runat="server">
            <ItemTemplate>
                <div class="clinic-card">
                    <h3><%# Eval("ClinicName") %></h3>
                    <div class="clinic-info">
                        <strong>📍 Address:</strong> <%# Eval("Address") %><br />
                        <strong>📞 Phone:</strong> <%# Eval("Phone") %>
                    </div>
                    <div class="clinic-distance">
                        <%# Eval("DistanceKM") %> KM Away
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>
    
    <div style="text-align: center; margin-top: 30px;" runat="server" id="divEmpty" visible="false">
        <p style="color: #666; font-style: italic;">No clinics found in the database.</p>
    </div>
</asp:Content>
