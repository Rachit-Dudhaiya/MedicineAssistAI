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
            <p class="clinic-page-sub"><asp:Label ID="lblFacilityCount" runat="server" Text="Loading facilities..."></asp:Label></p>
        </div>

        <button type="button" class="btn-use-location" onclick="getLocation();">
            <span class="material-symbols-outlined" style="font-size: 18px;">my_location</span>
            <span>Use Current Location</span>
        </button>
    </div>

    <!-- Filters Bar -->
    <div class="filters-bar" id="clinicFilterBar">
        <a href="javascript:void(0);" class="filter-pill active" data-filter="all" onclick="filterClinics('all', this);">All Facilities</a>
        <a href="javascript:void(0);" class="filter-pill" data-filter="hospital" onclick="filterClinics('hospital', this);">Hospitals</a>
        <a href="javascript:void(0);" class="filter-pill" data-filter="clinic" onclick="filterClinics('clinic', this);">Clinics</a>
        <a href="javascript:void(0);" class="filter-pill" data-filter="pharmacy" onclick="filterClinics('pharmacy', this);">Pharmacies</a>
        <a href="javascript:void(0);" class="filter-pill" data-filter="24/7" onclick="filterClinics('24/7', this);">Open 24/7</a>
    </div>

    <asp:Label ID="lblMessage" runat="server" CssClass="error" Style="color: #dc2626; font-weight: bold; margin-bottom: 16px; display: block;"></asp:Label>

    <!-- Split Layout -->
    <div class="clinic-split-layout">
        <!-- Left: Clinic Cards -->
        <div class="clinic-cards-list">
            <!-- ASP.NET Repeater for Dynamic Database Data -->
            <asp:Repeater ID="rptClinics" runat="server" OnItemCommand="rptClinics_ItemCommand">
                <ItemTemplate>
                    <div class="clinic-card" data-category='<%# Eval("Category").ToString().ToLowerInvariant() %>' data-hours='<%# Eval("OperatingHours").ToString().ToLowerInvariant() %>'>
                        <div class="card-top">
                            <div>
                                <h3 class="clinic-name"><%# Server.HtmlEncode(Eval("ClinicName").ToString()) %></h3>
                                <div style="display:inline-block;margin-top:4px;">
                                    <span class="badge-open" style="background:#eff6ff;color:#0b63e5;padding:2px 8px;border-radius:4px;font-size:11px;font-weight:700;"><%# Server.HtmlEncode(Eval("Category").ToString().ToUpper()) %></span>
                                </div>
                            </div>
                            <div style="text-align: right;">
                                <span class="clinic-dist" style="font-size:14px;font-weight:800;color:#0b63e5;"><%# Eval("DistanceKM") %> km</span>
                                <div style="margin-top: 2px;"><span class="badge-open">OPEN</span></div>
                            </div>
                        </div>
                        <div class="clinic-specs" style="margin-top:8px;"><%# Server.HtmlEncode(Eval("Address").ToString()) %> &bull; <%# Server.HtmlEncode(Eval("OperatingHours").ToString()) %></div>

                        <div class="card-actions" style="margin-top:14px;">
                            <asp:LinkButton ID="btnBookAppt" runat="server" CssClass="btn-book" CommandName="BookAppt" CommandArgument='<%# Eval("ClinicName") + "|" + Eval("Address") %>' CausesValidation="false">Book Appt</asp:LinkButton>
                            <a href='https://www.google.com/maps/search/?api=1&query=<%# Server.UrlEncode(Eval("ClinicName").ToString() + " " + Eval("Address").ToString()) %>' target="_blank" class="btn-dir">
                                <span class="material-symbols-outlined" style="font-size: 16px;">explore</span>
                                <span>Directions</span>
                            </a>
                            <a href='tel:<%# Server.HtmlEncode(Eval("Phone").ToString()) %>' class="btn-phone" title='Call <%# Server.HtmlEncode(Eval("Phone").ToString()) %>'>
                                <span class="material-symbols-outlined" style="font-size: 18px;">call</span>
                            </a>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <div id="divEmpty" runat="server" visible="false" style="padding: 30px; text-align: center; color: #64748b; font-size: 14px; background: #ffffff; border-radius: 12px; border: 1px dashed #cbd5e1;">
                No healthcare facilities located within 50 km.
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
    <asp:Literal ID="litMapMarkersScript" runat="server"></asp:Literal>
    <script>
        var clinicMapInstance = null;
        document.addEventListener('DOMContentLoaded', function () {
            var markers = window.clinicMarkerData || [];
            var centerLat = markers.length > 0 ? markers[0].lat : 22.3039;
            var centerLng = markers.length > 0 ? markers[0].lng : 70.8022;

            clinicMapInstance = L.map('clinicMap').setView([centerLat, centerLng], 12);

            L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
                attribution: '&copy; OpenStreetMap contributors'
            }).addTo(clinicMapInstance);

            markers.forEach(function (c, idx) {
                var m = L.marker([c.lat, c.lng]).addTo(clinicMapInstance)
                    .bindPopup('<b>' + c.name + '</b><br>' + c.dist + ' km &bull; ' + c.hours);
                if (idx === 0) m.openPopup();
            });
        });

        function filterClinics(filterType, btn) {
            document.querySelectorAll('#clinicFilterBar .filter-pill').forEach(function (p) {
                p.classList.remove('active');
            });
            if (btn) btn.classList.add('active');

            var cards = document.querySelectorAll('.clinic-card');
            var visibleCount = 0;
            cards.forEach(function (card) {
                var cat = (card.getAttribute('data-category') || '').toLowerCase();
                var hours = (card.getAttribute('data-hours') || '').toLowerCase();
                var match = false;
                if (filterType === 'all') match = true;
                else if (filterType === '24/7') match = (hours.indexOf('24/7') >= 0 || hours.indexOf('24 hours') >= 0);
                else match = (cat.indexOf(filterType) >= 0);

                card.style.display = match ? '' : 'none';
                if (match) visibleCount++;
            });

            var emptyEl = document.getElementById('<%= divEmpty.ClientID %>');
            if (emptyEl) emptyEl.style.display = (visibleCount === 0) ? 'block' : 'none';
        }

        function getLocation() {
            if (navigator.geolocation) {
                navigator.geolocation.getCurrentPosition(function (position) {
                    var lat = position.coords.latitude;
                    var lng = position.coords.longitude;
                    if (clinicMapInstance) {
                        clinicMapInstance.setView([lat, lng], 13);
                        L.marker([lat, lng]).addTo(clinicMapInstance).bindPopup('<b>Your Current Location</b>').openPopup();
                    }
                    showToast("Map centered on your location (" + lat.toFixed(4) + ", " + lng.toFixed(4) + ")");
                }, function () {
                    showToast("Unable to retrieve your location. Please allow location access.");
                });
            } else {
                showToast("Geolocation is not supported by this browser.");
            }
        }
    </script>
</asp:Content>
