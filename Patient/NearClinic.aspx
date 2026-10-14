<%@ Page Title="Nearby Clinics" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="NearClinic.aspx.cs" Inherits="MedicineAssistAI.Patient.NearClinic" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <!-- Leaflet CSS for Map -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet@1.9.4/dist/leaflet.css" />
    <style>
        .clinic-header-row { display: flex; align-items: center; justify-content: space-between; margin-bottom: 20px; }
        .clinic-page-title { font-size: 28px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; letter-spacing: -0.5px; }
        .clinic-page-sub { font-size: 14px; color: #64748b; margin: 0; }

        .btn-use-location { background: #ffffff; border: 1px solid #cbd5e1; color: #0b63e5; padding: 8px 16px; border-radius: 20px; font-size: 13px; font-weight: 700; display: inline-flex; align-items: center; gap: 6px; cursor: pointer; text-decoration: none; transition: background 0.2s; }
        .btn-use-location:hover { background: #f0f7ff; border-color: #0b63e5; }

        .filters-bar { display: flex; align-items: center; gap: 12px; margin-bottom: 24px; flex-wrap: wrap; }
        .filter-pill { background: #ffffff; border: 1px solid #cbd5e1; color: #475569; padding: 6px 14px; border-radius: 20px; font-size: 13px; font-weight: 600; text-decoration: none; display: inline-flex; align-items: center; gap: 6px; cursor: pointer; transition: all 0.2s; }
        .filter-pill:hover { border-color: #0b63e5; color: #0b63e5; }
        .filter-pill.active { background: #eff6ff; border-color: #0b63e5; color: #0b63e5; font-weight: 700; }

        .clinic-split-layout { display: grid; grid-template-columns: 460px 1fr; gap: 24px; height: calc(100vh - 240px); min-height: 550px; }

        .clinic-cards-list { overflow-y: auto; padding-right: 8px; display: flex; flex-direction: column; gap: 16px; }

        .clinic-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 16px; padding: 20px; box-shadow: 0 2px 8px rgba(0,0,0,0.02); transition: transform 0.2s, border-color 0.2s; }
        .clinic-card:hover { border-color: #0b63e5; transform: translateY(-2px); box-shadow: 0 4px 14px rgba(11,99,229,0.08); }

        .card-top { display: flex; align-items: flex-start; justify-content: space-between; margin-bottom: 4px; }
        .clinic-name { font-size: 18px; font-weight: 800; color: #0f172a; margin: 0; }
        .clinic-dist { font-size: 13px; font-weight: 700; color: #64748b; }
        .badge-open { background: #dbeafe; color: #1d4ed8; padding: 2px 8px; border-radius: 4px; font-size: 10px; font-weight: 800; letter-spacing: 0.5px; }
        .badge-closed { background: #f1f5f9; color: #94a3b8; padding: 2px 8px; border-radius: 4px; font-size: 10px; font-weight: 800; letter-spacing: 0.5px; }

        .clinic-specs { font-size: 12px; color: #64748b; margin-bottom: 16px; }

        .card-metrics { display: grid; grid-template-columns: 1fr 1fr; gap: 12px; background: #f8fafc; padding: 12px; border-radius: 10px; margin-bottom: 16px; }
        .metric-label { font-size: 10px; font-weight: 700; color: #94a3b8; text-transform: uppercase; letter-spacing: 0.5px; margin-bottom: 2px; }
        .metric-val { font-size: 13px; font-weight: 700; color: #1e293b; display: flex; align-items: center; gap: 4px; }

        .card-actions { display: flex; gap: 8px; }
        .btn-book { flex: 1; background: #0b63e5; color: #ffffff; border: none; padding: 10px; border-radius: 8px; font-size: 13px; font-weight: 700; cursor: pointer; text-decoration: none; text-align: center; transition: background 0.2s; min-height: 44px; display: inline-flex; align-items: center; justify-content: center; }
        .btn-book:hover { background: #084db8; }
        .btn-dir { background: #ffffff; border: 1px solid #cbd5e1; color: #334155; padding: 10px 14px; border-radius: 8px; font-size: 13px; font-weight: 700; cursor: pointer; text-decoration: none; display: flex; align-items: center; gap: 4px; transition: background 0.2s; min-height: 44px; }
        .btn-dir:hover { background: #f1f5f9; }
        .btn-phone { background: #ffffff; border: 1px solid #cbd5e1; color: #334155; width: 44px; height: 44px; border-radius: 8px; display: flex; align-items: center; justify-content: center; cursor: pointer; text-decoration: none; transition: background 0.2s; flex-shrink: 0; }
        .btn-phone:hover { background: #f1f5f9; color: #0b63e5; }

        .btn-use-location, .filter-pill { min-height: 44px; display: inline-flex; align-items: center; }

        /* Map styling */
        .map-container-wrap { position: relative; border-radius: 16px; overflow: hidden; border: 1px solid #e2e8f0; height: 100%; box-shadow: 0 4px 14px rgba(0,0,0,0.03); }
        #clinicMap { width: 100%; height: 100%; min-height: 450px; background: #e5e7eb; }

        .map-legend { position: absolute; bottom: 20px; left: 20px; z-index: 400; background: rgba(255, 255, 255, 0.95); backdrop-filter: blur(4px); padding: 14px 18px; border-radius: 12px; border: 1px solid #e2e8f0; box-shadow: 0 4px 14px rgba(0,0,0,0.1); }
        .legend-title { font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; margin-bottom: 8px; }
        .legend-item { display: flex; align-items: center; gap: 8px; font-size: 11px; font-weight: 700; color: #334155; margin-bottom: 4px; }
        .legend-item:last-child { margin-bottom: 0; }
        .dot { width: 8px; height: 8px; border-radius: 50%; display: inline-block; }
        .dot-green { background: #16a34a; }
        .dot-yellow { background: #d97706; }
        .dot-red { background: #dc2626; }

        @media (max-width: 992px) {
            .clinic-split-layout { grid-template-columns: 1fr; height: auto; min-height: auto; }
            .clinic-cards-list { max-height: 500px; padding-right: 0; }
            .map-container-wrap { height: 380px; }
            #clinicMap { min-height: 380px; }
        }

        @media (max-width: 576px) {
            .clinic-page-title { font-size: 24px; }
            .clinic-header-row { flex-direction: column; align-items: stretch; gap: 12px; }
            .btn-use-location { width: 100%; justify-content: center; }
            .card-actions { flex-wrap: wrap; }
            .btn-book { width: 100%; flex: auto; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header -->
    <div class="clinic-header-row">
        <div>
            <h1 class="clinic-page-title">Nearby Clinics</h1>
            <p class="clinic-page-sub">Found 12 facilities in your area</p>
        </div>

        <button type="button" class="btn-use-location" onclick="getLocation();">
            <span class="material-symbols-outlined" style="font-size: 18px;">my_location</span>
            <span>Use Current Location</span>
        </button>
    </div>

    <!-- Filters Bar -->
    <div class="filters-bar">
        <a href="javascript:void(0);" class="filter-pill active">
            <span>Open Now</span>
            <span class="material-symbols-outlined" style="font-size: 14px; font-weight: 700; vertical-align: middle;">close</span>
        </a>
        <a href="javascript:void(0);" class="filter-pill">Accepting New</a>
        <a href="javascript:void(0);" class="filter-pill">Specialty <span class="material-symbols-outlined" style="font-size: 14px; vertical-align: middle;">expand_more</span></a>
        <a href="javascript:void(0);" class="filter-pill">Wait Time <span class="material-symbols-outlined" style="font-size: 14px; vertical-align: middle;">expand_more</span></a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="error" Style="color: #dc2626; font-weight: bold; margin-bottom: 16px; display: block;"></asp:Label>

    <!-- Split Layout -->
    <div class="clinic-split-layout">
        <!-- Left: Clinic Cards -->
        <div class="clinic-cards-list">
            <!-- Card 1 -->
            <div class="clinic-card">
                <div class="card-top">
                    <h3 class="clinic-name">City Health Urgent Care</h3>
                    <div style="text-align: right;">
                        <span class="clinic-dist">1.2 mi</span>
                        <div style="margin-top: 2px;"><span class="badge-open">OPEN NOW</span></div>
                    </div>
                </div>
                <div class="clinic-specs">Urgent Care &bull; General Medicine</div>

                <div class="card-metrics">
                    <div>
                        <div class="metric-label">Wait Time</div>
                        <div class="metric-val">~15 mins</div>
                    </div>
                    <div>
                        <div class="metric-label">Emergency Capacity</div>
                        <div class="metric-val" style="color: #16a34a;">
                            <span class="dot dot-green"></span>
                            High Availability
                        </div>
                    </div>
                </div>

                <div class="card-actions">
                    <button type="button" class="btn-book" onclick="showToast('Booking appointment at City Health Urgent Care');">Book Appt</button>
                    <a href="https://maps.google.com" target="_blank" class="btn-dir">
                        <span class="material-symbols-outlined" style="font-size: 16px;">explore</span>
                        <span>Dir</span>
                    </a>
                    <a href="tel:5551234567" class="btn-phone" title="Call Clinic">
                        <span class="material-symbols-outlined" style="font-size: 18px;">call</span>
                    </a>
                </div>
            </div>

            <!-- Card 2 -->
            <div class="clinic-card">
                <div class="card-top">
                    <h3 class="clinic-name">Metro Pediatrics Clinic</h3>
                    <div style="text-align: right;">
                        <span class="clinic-dist">2.4 mi</span>
                        <div style="margin-top: 2px;"><span class="badge-open">OPEN NOW</span></div>
                    </div>
                </div>
                <div class="clinic-specs">Pediatrics &bull; Immunizations</div>

                <div class="card-metrics">
                    <div>
                        <div class="metric-label">Wait Time</div>
                        <div class="metric-val">~45 mins</div>
                    </div>
                    <div>
                        <div class="metric-label">Emergency Capacity</div>
                        <div class="metric-val" style="color: #d97706;">
                            <span class="dot dot-yellow"></span>
                            Moderate
                        </div>
                    </div>
                </div>

                <div class="card-actions">
                    <button type="button" class="btn-book" onclick="showToast('Booking appointment at Metro Pediatrics Clinic');">Book Appt</button>
                    <a href="https://maps.google.com" target="_blank" class="btn-dir">
                        <span class="material-symbols-outlined" style="font-size: 16px;">explore</span>
                        <span>Dir</span>
                    </a>
                    <a href="tel:5559876543" class="btn-phone" title="Call Clinic">
                        <span class="material-symbols-outlined" style="font-size: 18px;">call</span>
                    </a>
                </div>
            </div>

            <!-- Card 3 -->
            <div class="clinic-card">
                <div class="card-top">
                    <h3 class="clinic-name">Westside General Hospital</h3>
                    <div style="text-align: right;">
                        <span class="clinic-dist">5.1 mi</span>
                        <div style="margin-top: 2px;"><span class="badge-closed">CLOSED</span></div>
                    </div>
                </div>
                <div class="clinic-specs">General Hospital &bull; Surgery</div>

                <div style="font-size: 12px; color: #64748b; margin-top: 10px;">
                    Opens tomorrow at 8:00 AM
                </div>
            </div>

            <!-- ASP.NET Repeater for Dynamic MySQL Data -->
            <asp:Repeater ID="rptClinics" runat="server">
                <ItemTemplate>
                    <div class="clinic-card">
                        <div class="card-top">
                            <h3 class="clinic-name"><%# Eval("ClinicName") %></h3>
                            <span class="clinic-dist"><%# Eval("DistanceKM") %> km</span>
                        </div>
                        <div class="clinic-specs"><%# Eval("Address") %></div>
                        <div class="card-actions">
                            <a href='tel:<%# Eval("Phone") %>' class="btn-book" style="text-decoration:none;">Call <%# Eval("Phone") %></a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <div id="divEmpty" runat="server" visible="false" style="padding: 20px; text-align: center; color: #64748b; font-size: 14px;">
                No additional clinics stored in database.
            </div>
        </div>

        <!-- Right: Map Container -->
        <div class="map-container-wrap">
            <div id="clinicMap"></div>

            <!-- Map Capacity Legend -->
            <div class="map-legend">
                <div class="legend-title">Capacity Legend</div>
                <div class="legend-item"><span class="dot dot-green"></span> High Availability</div>
                <div class="legend-item"><span class="dot dot-yellow"></span> Moderate</div>
                <div class="legend-item"><span class="dot dot-red"></span> At Capacity</div>
            </div>
        </div>
    </div>

    <!-- Leaflet Map JS Script -->
    <script src="https://unpkg.com/leaflet@1.9.4/dist/leaflet.js"></script>
    <script>
        document.addEventListener('DOMContentLoaded', function () {
            // Initialize map centered at Rajkot/City center coordinates
            var map = L.map('clinicMap').setView([22.3039, 70.8022], 13);

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                attribution: '&copy; OpenStreetMap contributors'
            }).addTo(map);

            // Add pins for clinics
            var marker1 = L.marker([22.3080, 70.8000]).addTo(map)
                .bindPopup('<b>City Health Urgent Care</b><br>1.2 mi &bull; High Availability')
                .openPopup();

            var marker2 = L.marker([22.2950, 70.8150]).addTo(map)
                .bindPopup('<b>Metro Pediatrics Clinic</b><br>2.4 mi &bull; Moderate');

            var marker3 = L.marker([22.2850, 70.7900]).addTo(map)
                .bindPopup('<b>Westside General Hospital</b><br>5.1 mi &bull; Closed');
        });

        function getLocation() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function (position) {
                    showToast("Location updated: Lat " + position.coords.latitude.toFixed(4) + ", Lon " + position.coords.longitude.toFixed(4));
                });
            } else {
                showToast("Geolocation is not supported by this browser.");
            }
        }
    </script>
</asp:Content>
