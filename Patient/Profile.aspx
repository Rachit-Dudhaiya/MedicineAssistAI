<%@ Page Title="My Profile" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="Profile.aspx.cs" Inherits="MedicineAssistAI.Patient.Profile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .profile-container { max-width: 540px; margin: 20px auto; background: #fff; padding: 32px; border-radius: 16px; box-shadow: 0 4px 20px rgba(0,0,0,0.06); border: 1px solid #e2e8f0; }
        .profile-header-flex { display: flex; align-items: center; justify-content: space-between; margin-bottom: 24px; padding-bottom: 16px; border-bottom: 1px solid #e2e8f0; }
        .form-group { margin-bottom: 18px; }
        .form-group label { display: block; margin-bottom: 6px; font-weight: 700; color: #1e293b; font-size: 14px; }
        .form-group input { width: 100%; padding: 12px; box-sizing: border-box; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 14px; font-family: inherit; }
        .form-group input:focus { border-color: #0b63e5; outline: none; box-shadow: 0 0 0 3px rgba(11,99,229,0.15); }
        .error { color: #ef4444; font-size: 0.85em; margin-top: 4px; display: block; }
        .btn-update { background-color: #0b63e5; color: white; padding: 12px 20px; border: none; cursor: pointer; width: 100%; font-size: 15px; border-radius: 8px; font-weight: 700; transition: background 0.2s; }
        .btn-update:hover { background-color: #084db8; }
        .btn-pdf-download { background: #f0f7ff; color: #0b63e5; border: 1px solid #bfdbfe; padding: 10px 16px; border-radius: 8px; font-weight: 700; font-size: 13px; text-decoration: none; display: inline-flex; align-items: center; justify-content: center; gap: 8px; width: 100%; margin-top: 12px; cursor: pointer; }
        .btn-pdf-download:hover { background: #0b63e5; color: #ffffff; border-color: #0b63e5; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <div class="profile-container">
        <div class="profile-header-flex">
            <div>
                <h2 style="margin:0;font-size:22px;font-weight:800;color:#0f172a;">My Digital Health Profile</h2>
                <span style="font-size:12px;color:#64748b;">Manage personal information &amp; health pass</span>
            </div>
            <span class="material-symbols-outlined" style="font-size:36px;color:#0b63e5;">account_circle</span>
        </div>
        
        <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please fix the following errors:" />
        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-group">
            <label>Full Name:</label>
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator ID="reqName" runat="server" ControlToValidate="txtName" ErrorMessage="Name is required." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
        </div>

        <div class="form-group">
            <label>Email Address:</label>
            <asp:TextBox ID="txtEmail" runat="server" ReadOnly="true" BackColor="#f1f5f9" ToolTip="Email cannot be changed directly for security reasons."></asp:TextBox>
        </div>

        <div class="form-group">
            <label>Phone Number:</label>
            <asp:TextBox ID="txtPhone" runat="server"></asp:TextBox>
            <asp:RegularExpressionValidator ID="regPhone" runat="server" ControlToValidate="txtPhone" ErrorMessage="Invalid phone number format." ValidationExpression="^\d{10,15}$" CssClass="error" Display="Dynamic"></asp:RegularExpressionValidator>
        </div>

        <asp:Button ID="btnUpdate" runat="server" Text="Update Profile" CssClass="btn-update" OnClick="btnUpdate_Click" />
        
        <button type="button" class="btn-pdf-download" onclick="downloadPatientProfilePDF(); return false;">
            <span class="material-symbols-outlined" style="font-size:18px;">download</span>
            <span>Download My Details (PDF)</span>
        </button>

        <div style="text-align: center; margin-top: 20px;">
            <a href="Dashboard.aspx" style="color: #64748b; text-decoration: none; font-size: 13px; font-weight: 600;">&larr; Back to Dashboard</a>
        </div>
    </div>

    <script>
        // Helper to safely resolve or dynamically load jsPDF engine
        function getJsPdfEngine(callback) {
            function findEngine() {
                if (window.jspdf && window.jspdf.jsPDF) return window.jspdf.jsPDF;
                if (typeof window.jsPDF === 'function') return window.jsPDF;
                if (window.jsPDF && window.jsPDF.jsPDF) return window.jsPDF.jsPDF;
                return null;
            }

            var engine = findEngine();
            if (engine) {
                callback(engine);
                return;
            }

            var script = document.createElement('script');
            script.src = 'https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js';
            script.onload = function () {
                var loadedEngine = findEngine();
                if (loadedEngine) {
                    callback(loadedEngine);
                } else {
                    var backupScript = document.createElement('script');
                    backupScript.src = 'https://cdn.jsdelivr.net/npm/jspdf@2.5.1/dist/jspdf.umd.min.js';
                    backupScript.onload = function () {
                        callback(findEngine());
                    };
                    document.head.appendChild(backupScript);
                }
            };
            script.onerror = function () {
                callback(null);
            };
            document.head.appendChild(script);
        }

        // Helper to safely generate QR code image off-screen
        function generateQrImageData(text, callback) {
            function doGen() {
                try {
                    var tempDiv = document.createElement('div');
                    tempDiv.style.position = 'absolute';
                    tempDiv.style.left = '-9999px';
                    tempDiv.style.top = '-9999px';
                    document.body.appendChild(tempDiv);

                    new QRCode(tempDiv, {
                        text: text,
                        width: 160,
                        height: 160,
                        colorDark: "#0b63e5",
                        colorLight: "#ffffff",
                        correctLevel: QRCode.CorrectLevel.H
                    });

                    setTimeout(function () {
                        var imgData = null;
                        var canvas = tempDiv.querySelector('canvas');
                        var img = tempDiv.querySelector('img');

                        if (canvas && canvas.toDataURL) {
                            try { imgData = canvas.toDataURL('image/png'); } catch (e) { }
                        }
                        if (!imgData && img && img.src && img.src.indexOf('data:image') === 0) {
                            imgData = img.src;
                        }

                        if (tempDiv.parentNode) {
                            document.body.removeChild(tempDiv);
                        }
                        callback(imgData);
                    }, 100);
                } catch (err) {
                    console.error('QR Code generation error:', err);
                    callback(null);
                }
            }

            if (typeof QRCode === 'undefined') {
                var script = document.createElement('script');
                script.src = 'https://cdnjs.cloudflare.com/ajax/libs/qrcodejs/1.0.0/qrcode.min.js';
                script.onload = doGen;
                script.onerror = function () { callback(null); };
                document.head.appendChild(script);
            } else {
                doGen();
            }
        }

        // Download Patient Profile Details + QR Code natively as PDF using jsPDF
        function downloadPatientProfilePDF() {
            var nameVal = document.getElementById('<%= txtName.ClientID %>') ? document.getElementById('<%= txtName.ClientID %>').value : 'Patient';
            var emailVal = document.getElementById('<%= txtEmail.ClientID %>') ? document.getElementById('<%= txtEmail.ClientID %>').value : 'patient@medicineassist.ai';
            var phoneVal = document.getElementById('<%= txtPhone.ClientID %>') ? document.getElementById('<%= txtPhone.ClientID %>').value : 'N/A';

            var qrData = "MedicineAssist AI Verified Patient Health Pass\n" +
                         "Name: " + (nameVal || 'Patient') + "\n" +
                         "Email: " + (emailVal || 'patient@medicineassist.ai') + "\n" +
                         "Role: Patient\n" +
                         "Status: Active Member";

            generateQrImageData(qrData, function (qrImgData) {
                getJsPdfEngine(function (JsPdfClass) {
                    if (!JsPdfClass) {
                        alert('Unable to initialize PDF engine. Please check your internet connection.');
                        return;
                    }

                    var doc = new JsPdfClass({ orientation: 'portrait', unit: 'mm', format: 'a4' });

                    // Blue Top Header Box
                    doc.setFillColor(11, 99, 229); // #0b63e5
                    doc.rect(0, 0, 210, 36, 'F');

                    doc.setTextColor(255, 255, 255);
                    doc.setFontSize(22);
                    doc.setFont('helvetica', 'bold');
                    doc.text('MedicineAssist AI', 15, 18);

                    doc.setFontSize(10);
                    doc.setFont('helvetica', 'normal');
                    doc.text('PATIENT DIGITAL HEALTH PASS', 15, 26);

                    // Draw QR Code image in PDF
                    if (qrImgData) {
                        doc.setFillColor(255, 255, 255);
                        doc.roundedRect(150, 42, 45, 45, 3, 3, 'FD');
                        doc.addImage(qrImgData, 'PNG', 152.5, 44.5, 40, 40);
                    }

                    // Section Title
                    doc.setTextColor(15, 23, 42);
                    doc.setFontSize(13);
                    doc.setFont('helvetica', 'bold');
                    doc.text('PATIENT PERSONAL & MEDICAL DETAILS', 15, 48);

                    doc.setLineWidth(0.5);
                    doc.setDrawColor(226, 232, 240);
                    doc.line(15, 52, 140, 52);

                    // Helper to draw field boxes
                    function drawFieldBox(x, y, w, h, label, value) {
                        doc.setFillColor(248, 250, 252);
                        doc.setDrawColor(226, 232, 240);
                        doc.roundedRect(x, y, w, h, 2, 2, 'FD');

                        doc.setFontSize(8);
                        doc.setFont('helvetica', 'bold');
                        doc.setTextColor(100, 116, 139);
                        doc.text(label.toUpperCase(), x + 4, y + 6);

                        doc.setFontSize(11);
                        doc.setFont('helvetica', 'bold');
                        doc.setTextColor(15, 23, 42);
                        doc.text(String(value || 'N/A'), x + 4, y + 14);
                    }

                    // Grid Fields
                    drawFieldBox(15, 58, 62, 18, 'Full Name', nameVal);
                    drawFieldBox(81, 58, 62, 18, 'Email Address', emailVal);

                    drawFieldBox(15, 80, 62, 18, 'Phone Number', phoneVal);
                    drawFieldBox(81, 80, 62, 18, 'Account Status', 'Active Patient Account');

                    // Account Meta Box
                    doc.setFillColor(248, 250, 252);
                    doc.setDrawColor(226, 232, 240);
                    doc.roundedRect(150, 92, 45, 30, 2, 2, 'FD');

                    doc.setFontSize(8);
                    doc.setFont('helvetica', 'bold');
                    doc.setTextColor(100, 116, 139);
                    doc.text('ACCOUNT META', 154, 98);

                    doc.setFontSize(9);
                    doc.setFont('helvetica', 'normal');
                    doc.setTextColor(15, 23, 42);
                    doc.text('Role: Patient', 154, 106);

                    doc.setTextColor(16, 185, 129);
                    doc.setFont('helvetica', 'bold');
                    doc.text('● Active', 154, 114);

                    // Footer Line & Text
                    doc.setDrawColor(226, 232, 240);
                    doc.line(15, 140, 195, 140);

                    doc.setFontSize(9);
                    doc.setFont('helvetica', 'normal');
                    doc.setTextColor(148, 163, 184);
                    doc.text('MedicineAssist AI Healthcare Portal • Official Health Pass', 15, 147);
                    doc.text('Generated: ' + new Date().toLocaleDateString(), 150, 147);

                    // Save PDF File
                    doc.save('My_MedicineAssist_Health_Pass.pdf');
                });
            });
        }
    </script>
</asp:Content>
