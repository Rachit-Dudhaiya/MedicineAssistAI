<%@ Page Title="Report Scanner & Clinical Intelligence" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeFile="ReportScan.aspx.cs" Inherits="MedicineAssistAI.Patient.ReportScan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="HeadContent" runat="server">
    <style>
        .scanner-header { margin-bottom: 24px; }
        .scanner-title { font-size: 32px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0; letter-spacing: -0.5px; }
        .scanner-subtitle { font-size: 15px; color: #64748b; margin: 0; }

        .scanner-tabs { display: flex; gap: 32px; border-bottom: 1px solid #e2e8f0; margin-bottom: 28px; overflow-x: auto; overflow-y: hidden; -webkit-overflow-scrolling: touch; }
        .scanner-tab { padding: 12px 4px; font-size: 14px; font-weight: 600; color: #64748b; text-decoration: none; position: relative; white-space: nowrap; }
        .scanner-tab.active { color: #0b63e5; font-weight: 700; }
        .scanner-tab.active::after { content: ''; position: absolute; bottom: 0; left: 0; right: 0; height: 3px; background: #0b63e5; border-radius: 2px; }

        .report-grid { display: grid; grid-template-columns: 380px 1fr; gap: 28px; align-items: start; }

        /* Left Column Cards */
        .upload-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 26px 20px; text-align: center; box-shadow: 0 2px 12px rgba(15,23,42,0.03); margin-bottom: 24px; }
        .upload-icon-circle { width: 56px; height: 56px; background: #eff6ff; border-radius: 50%; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin: 0 auto 16px; box-shadow: 0 4px 12px rgba(11,99,229,0.15); }

        .dropzone-box { border: 2px dashed #b9cdf3; background: #f8fbff; border-radius: 16px; padding: 24px 16px; text-align: center; transition: all 0.2s; cursor: pointer; margin-bottom: 16px; position: relative; }
        .dropzone-box:hover { border-color: #0b63e5; background: #eff6ff; }
        .dropzone-dragover { border-color: #0b63e5 !important; background: #e0f2fe !important; }

        /* Instant File Preview Card */
        .file-preview-card { background: #ffffff; border: 1.5px solid #bfdbfe; border-radius: 14px; padding: 12px; margin-bottom: 16px; display: flex; align-items: center; gap: 12px; text-align: left; box-shadow: 0 2px 8px rgba(11,99,229,0.08); }
        .file-preview-thumb { width: 48px; height: 48px; border-radius: 8px; object-fit: cover; border: 1px solid #e2e8f0; background: #f8fafc; }
        .file-preview-icon { width: 48px; height: 48px; border-radius: 8px; background: #eff6ff; color: #0b63e5; display: flex; align-items: center; justify-content: center; flex-shrink: 0; }
        .file-preview-info { flex: 1; min-width: 0; }
        .file-preview-name { font-size: 13px; font-weight: 700; color: #0f172a; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .file-preview-meta { font-size: 11px; color: #16a34a; font-weight: 600; margin-top: 2px; }
        .btn-clear-preview { background: none; border: none; color: #94a3b8; font-size: 20px; cursor: pointer; padding: 4px; border-radius: 50%; line-height: 1; display: flex; align-items: center; justify-content: center; }
        .btn-clear-preview:hover { color: #dc2626; background: #fee2e2; }

        .btn-select-files { background: linear-gradient(135deg, #006970 0%, #004d52 100%); color: #ffffff; border: none; padding: 14px 24px; border-radius: 12px; font-size: 14px; font-weight: 700; cursor: pointer; transition: all 0.2s; display: inline-flex; align-items: center; justify-content: center; gap: 8px; box-shadow: 0 4px 14px rgba(0,105,112,0.25); min-height: 48px; width: 100%; text-decoration: none; box-sizing: border-box; }
        .btn-select-files:hover { filter: brightness(1.08); transform: translateY(-1px); }

        .samples-section-title { font-size: 11px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; margin: 18px 0 10px 0; text-align: left; display: flex; align-items: center; gap: 6px; }
        .samples-grid { display: grid; grid-template-columns: 1fr 1fr; gap: 8px; }
        .btn-sample-tile { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 10px; padding: 9px 8px; font-size: 11px; font-weight: 700; color: #1e293b; text-decoration: none; display: flex; align-items: center; gap: 6px; text-align: left; transition: all 0.2s; box-sizing: border-box; }
        .btn-sample-tile:hover { background: #eff6ff; border-color: #93c5fd; color: #0b63e5; transform: translateY(-1px); }

        .form-control-custom { width: 100%; min-height: 40px; padding: 9px 12px; border: 1px solid #cbd5e1; border-radius: 8px; font-size: 13px; margin-top: 6px; box-sizing: border-box; transition: border-color 0.2s; }
        .form-control-custom:focus { outline: none; border-color: #0b63e5; }

        .recent-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 22px; box-shadow: 0 2px 10px rgba(15,23,42,0.02); }
        .recent-title { font-size: 11px; font-weight: 800; color: #0b63e5; text-transform: uppercase; letter-spacing: 0.8px; margin: 0 0 14px 0; display: flex; align-items: center; gap: 6px; }
        .recent-item { display: flex; align-items: center; justify-content: space-between; padding: 10px 12px; background: #f8fafc; border: 1px solid #f1f5f9; border-radius: 10px; margin-bottom: 8px; text-decoration: none; color: #1e293b; transition: all 0.2s; min-height: 42px; }
        .recent-item:hover { background: #eff6ff; border-color: #bfdbfe; transform: translateX(2px); }
        .recent-item-name { font-size: 13px; font-weight: 700; color: #0f172a; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; max-width: 220px; }
        .recent-item-date { font-size: 11px; color: #64748b; margin-top: 2px; }
        .recent-empty { text-align: center; padding: 20px 10px; color: #94a3b8; font-size: 12px; line-height: 1.5; }

        /* Notification & Alert Banners */
        .scan-alert-error { background: #fef2f2; border: 1px solid #fecaca; border-left: 5px solid #dc2626; border-radius: 12px; padding: 16px 20px; margin-bottom: 24px; box-shadow: 0 4px 12px rgba(220, 38, 38, 0.06); }
        .scan-alert-success { background: #f0fdf4; border: 1px solid #bbf7d0; border-left: 5px solid #16a34a; border-radius: 12px; padding: 16px 20px; margin-bottom: 24px; box-shadow: 0 4px 12px rgba(22, 163, 74, 0.06); }
        .scan-alert-info { background: #eff6ff; border: 1px solid #bfdbfe; border-left: 5px solid #0b63e5; border-radius: 12px; padding: 16px 20px; margin-bottom: 24px; }
        .alert-title-text { font-size: 15px; font-weight: 800; margin: 0 0 4px 0; display: flex; align-items: center; gap: 8px; }
        .alert-body-text { font-size: 13px; color: #334155; margin: 0; line-height: 1.5; }

        /* Hospital & Patient Metadata Strip */
        .patient-meta-banner { 
            background: #ffffff; 
            border: 1px solid #e2e8f0; 
            border-radius: 16px; 
            padding: 16px 20px; 
            margin-bottom: 20px; 
            display: flex; 
            flex-wrap: wrap; 
            gap: 12px 16px; 
            align-items: stretch; 
            box-shadow: 0 2px 8px rgba(15,23,42,0.03); 
        }
        .meta-col { 
            display: flex; 
            align-items: center; 
            gap: 12px; 
            flex: 1 1 170px; 
            min-width: 150px; 
            background: #f8fafc; 
            border: 1px solid #f1f5f9; 
            border-radius: 12px; 
            padding: 10px 14px; 
            box-sizing: border-box; 
            overflow: hidden; 
        }
        .meta-col-icon { 
            width: 38px; 
            height: 38px; 
            border-radius: 10px; 
            background: #eff6ff; 
            color: #0b63e5; 
            display: flex; 
            align-items: center; 
            justify-content: center; 
            flex-shrink: 0; 
            overflow: hidden; 
            font-size: 20px; 
        }
        .meta-col-content { 
            min-width: 0; 
            flex: 1; 
            overflow: hidden; 
        }
        .meta-label { 
            font-size: 10px; 
            font-weight: 800; 
            color: #64748b; 
            text-transform: uppercase; 
            letter-spacing: 0.6px; 
            display: block; 
            margin-bottom: 2px; 
        }
        .meta-val { 
            font-size: 13px; 
            font-weight: 800; 
            color: #0f172a; 
            white-space: nowrap; 
            overflow: hidden; 
            text-overflow: ellipsis; 
            display: block; 
        }

        /* Executive Summary Top Banner */
        .exec-summary-card { background: linear-gradient(180deg, #ffffff 0%, #f8fafc 100%); border: 1px solid #e2e8f0; border-radius: 20px; padding: 26px; box-shadow: 0 4px 16px rgba(15,23,42,0.03); margin-bottom: 24px; }
        .exec-summary-top { display: flex; align-items: flex-start; justify-content: space-between; flex-wrap: wrap; gap: 14px; margin-bottom: 20px; border-bottom: 1px solid #e2e8f0; padding-bottom: 18px; }
        .exec-report-name { font-size: 22px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; letter-spacing: -0.4px; }
        .exec-report-date { font-size: 12px; color: #64748b; margin: 0; display: flex; align-items: center; gap: 4px; }

        .exec-status-pill { padding: 6px 14px; border-radius: 30px; font-size: 12px; font-weight: 800; display: inline-flex; align-items: center; gap: 6px; }
        .badge-status-normal { background: #ecfdf5; color: #059669; border: 1px solid #a7f3d0; }
        .badge-status-alert { background: #fffbeb; color: #b45309; border: 1px solid #fde68a; }

        .exec-stats-grid { display: grid; grid-template-columns: repeat(4, 1fr); gap: 12px; margin-bottom: 18px; }
        .exec-stat-box { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 12px; padding: 14px; text-align: center; }
        .exec-stat-label { font-size: 11px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.5px; display: block; margin-bottom: 4px; }
        .exec-stat-val { font-size: 22px; font-weight: 800; color: #0f172a; display: block; line-height: 1.1; margin-bottom: 2px; }
        .exec-stat-sub { font-size: 11px; color: #94a3b8; display: block; }

        .text-green { color: #16a34a !important; }
        .text-red { color: #dc2626 !important; }
        .text-blue { color: #0b63e5 !important; }
        .text-slate { color: #64748b !important; }

        .exec-statement { background: #f0f7ff; border: 1px solid #dbeafe; border-radius: 12px; padding: 14px 16px; display: flex; align-items: flex-start; gap: 10px; }
        .exec-statement p { font-size: 13px; color: #1e3a8a; line-height: 1.5; margin: 0; }

        /* Extracted Lab Parameters Card & Toolbar */
        .extracted-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px; margin-bottom: 24px; box-shadow: 0 4px 16px rgba(15,23,42,0.03); }
        .extracted-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 16px; flex-wrap: wrap; gap: 12px; }
        .extracted-title { font-size: 18px; font-weight: 800; color: #0f172a; margin: 0; display: flex; align-items: center; gap: 8px; }

        /* Interactive Table Search & Filter Toolbar */
        .param-toolbar { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 12px; background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 12px; padding: 8px 12px; margin-bottom: 16px; }
        .param-filter-pills { display: flex; gap: 6px; flex-wrap: wrap; }
        .param-filter-btn { background: #ffffff; border: 1px solid #cbd5e1; border-radius: 20px; padding: 4px 12px; font-size: 12px; font-weight: 700; color: #475569; cursor: pointer; transition: all 0.2s; }
        .param-filter-btn:hover { background: #eff6ff; border-color: #93c5fd; color: #0b63e5; }
        .param-filter-btn.active { background: #0b63e5; border-color: #0b63e5; color: #ffffff; }

        .param-search-box { display: flex; align-items: center; gap: 6px; background: #ffffff; border: 1px solid #cbd5e1; border-radius: 8px; padding: 6px 10px; min-width: 220px; }
        .param-search-input { border: none; outline: none; font-size: 12px; width: 100%; color: #1e293b; background: transparent; }

        .table-responsive { width: 100%; overflow-x: auto; -webkit-overflow-scrolling: touch; }
        .lab-table { width: 100%; border-collapse: separate; border-spacing: 0; font-size: 13px; min-width: 680px; }
        .lab-table th { font-size: 10px; font-weight: 800; color: #64748b; text-transform: uppercase; letter-spacing: 0.6px; padding: 12px 14px; text-align: left; background: #f8fafc; border-bottom: 2px solid #e2e8f0; }
        .lab-table th:first-child { border-top-left-radius: 8px; }
        .lab-table th:last-child { border-top-right-radius: 8px; }

        .lab-row td { padding: 14px; border-bottom: 1px solid #f1f5f9; vertical-align: middle; }
        .lab-row:hover { background: #fafcff; }

        .test-name-cell { display: flex; align-items: center; gap: 8px; flex-wrap: wrap; margin-bottom: 4px; }
        .test-title { font-size: 14px; font-weight: 800; color: #0f172a; }
        .test-category-tag { font-size: 10px; font-weight: 700; color: #0369a1; background: #e0f2fe; padding: 2px 8px; border-radius: 6px; }
        .test-meaning-sub { font-size: 11px; color: #64748b; line-height: 1.4; max-width: 280px; }

        .test-val-wrap { display: flex; align-items: baseline; gap: 4px; }
        .test-val-num { font-size: 16px; font-weight: 800; }
        .test-val-unit { font-size: 11px; font-weight: 600; color: #64748b; }

        .val-normal .test-val-num { color: #16a34a; }
        .val-alert .test-val-num { color: #dc2626; }
        .val-warning .test-val-num { color: #d97706; }

        /* Range Gauge Visual Bar */
        .range-gauge-container { min-width: 140px; max-width: 170px; }
        .range-gauge-track { height: 8px; border-radius: 10px; background: #e2e8f0; display: flex; position: relative; overflow: visible; margin-bottom: 4px; }
        .range-zone-low { width: 32%; background: #fef3c7; border-top-left-radius: 10px; border-bottom-left-radius: 10px; }
        .range-zone-normal { width: 36%; background: #86efac; }
        .range-zone-high { width: 32%; background: #fca5a5; border-top-right-radius: 10px; border-bottom-right-radius: 10px; }

        .range-pin { position: absolute; top: -3px; width: 14px; height: 14px; border-radius: 50%; border: 2px solid #ffffff; box-shadow: 0 2px 5px rgba(0,0,0,0.3); transform: translateX(-50%); transition: left 0.3s; }
        .pin-normal { background: #16a34a; }
        .pin-high { background: #dc2626; }
        .pin-low { background: #d97706; }

        .range-gauge-labels { display: flex; justify-content: space-between; font-size: 9px; font-weight: 700; color: #94a3b8; }
        .label-normal { color: #15803d; }

        .ref-range-text { font-size: 12px; font-weight: 700; color: #475569; }

        /* Status Badge */
        .lab-status-badge { display: inline-flex; align-items: center; gap: 4px; padding: 4px 10px; border-radius: 20px; font-size: 11px; font-weight: 800; white-space: nowrap; }
        .badge-normal { background: #ecfdf5; color: #059669; border: 1px solid #a7f3d0; }
        .badge-high { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; }
        .badge-low { background: #fffbeb; color: #b45309; border: 1px solid #fde68a; }

        .lab-tip-row td { padding: 4px 14px 14px; border-bottom: 1px solid #eef2f6; }
        .lab-tip-box { display: flex; align-items: flex-start; gap: 8px; font-size: 11px; padding: 6px 12px; border-radius: 8px; line-height: 1.45; }
        .tip-normal { background: #f8fafc; color: #475569; }
        .tip-high { background: #fff1f2; color: #9f1239; border-left: 3px solid #e11d48; }
        .tip-low { background: #fffbeb; color: #92400e; border-left: 3px solid #f59e0b; }

        /* AI Analysis Card */
        .ai-analysis-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 24px; box-shadow: 0 4px 16px rgba(15,23,42,0.03); margin-bottom: 24px; }
        .ai-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin: 18px 0; }
        .ai-box { border-radius: 14px; padding: 18px; display: flex; flex-direction: column; }
        .ai-box-normal { background: #f0fdf4; border: 1px solid #bbf7d0; }
        .ai-box-concerns { background: #fef2f2; border: 1px solid #fecaca; }
        .ai-box-action { background: #eff6ff; border: 1px solid #bfdbfe; }

        .ai-box-title { font-size: 13px; font-weight: 800; margin: 0 0 10px 0; display: flex; align-items: center; gap: 6px; }
        .ai-box-text { font-size: 12px; color: #334155; line-height: 1.6; margin: 0; }

        /* Doctor Questions Card */
        .doctor-questions-card { background: #faf5ff; border: 1px solid #e9d5ff; border-radius: 14px; padding: 18px; margin-bottom: 20px; }
        .doctor-q-header { display: flex; align-items: center; justify-content: space-between; margin-bottom: 10px; }
        .doctor-q-title { font-size: 13px; font-weight: 800; color: #6b21a8; margin: 0; display: flex; align-items: center; gap: 6px; text-transform: uppercase; letter-spacing: 0.5px; }
        .btn-copy-q { background: #ffffff; border: 1px solid #d8b4fe; border-radius: 6px; padding: 3px 8px; font-size: 11px; font-weight: 700; color: #6b21a8; cursor: pointer; display: inline-flex; align-items: center; gap: 4px; }
        .btn-copy-q:hover { background: #f3e8ff; }
        .doctor-q-list { list-style: none; padding: 0; margin: 0; display: flex; flex-direction: column; gap: 8px; }
        .doctor-q-list li { display: flex; align-items: flex-start; gap: 8px; font-size: 13px; color: #3b0764; line-height: 1.45; }

        /* Action Toolbar */
        .report-actions-row { display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 12px; padding-top: 14px; border-top: 1px solid #f1f5f9; }
        .btn-action-primary { background: #0b63e5; color: #ffffff; border: none; padding: 10px 20px; border-radius: 10px; font-size: 13px; font-weight: 700; cursor: pointer; text-decoration: none; display: inline-flex; align-items: center; gap: 6px; transition: background 0.2s; }
        .btn-action-primary:hover { background: #084db8; color: #ffffff; }
        .btn-action-secondary { background: #ffffff; color: #475569; border: 1px solid #cbd5e1; padding: 10px 18px; border-radius: 10px; font-size: 13px; font-weight: 700; cursor: pointer; text-decoration: none; display: inline-flex; align-items: center; gap: 6px; transition: all 0.2s; }
        .btn-action-secondary:hover { background: #f8fafc; border-color: #94a3b8; }

        /* Collapsible OCR Accordion */
        .ocr-accordion { border: 1px solid #e2e8f0; border-radius: 12px; margin-top: 20px; background: #ffffff; }
        .ocr-accordion summary { padding: 12px 16px; font-size: 12px; font-weight: 700; color: #64748b; cursor: pointer; background: #f8fafc; user-select: none; display: flex; align-items: center; justify-content: space-between; border-radius: 11px; }
        .ocr-accordion summary:hover { background: #f1f5f9; color: #0b63e5; }
        .ocr-accordion-body { padding: 16px; border-top: 1px solid #e2e8f0; }
        .ocr-text-box { background: #f8fafc; border: 1px solid #e2e8f0; border-radius: 8px; padding: 12px; font-size: 12px; color: #334155; line-height: 1.6; max-height: 200px; overflow-y: auto; word-wrap: break-word; font-family: monospace; }
        .file-preview-frame { width: 100%; height: 520px; border: 1px solid #e2e8f0; border-radius: 12px; background: #f8fafc; }
        .file-preview-img { max-width: 100%; max-height: 520px; border: 1px solid #e2e8f0; border-radius: 12px; display: block; margin: 0 auto; }
        .link-action-btn { background: #eff6ff; color: #0b63e5; border: 1px solid #bfdbfe; padding: 6px 14px; border-radius: 8px; font-size: 12.5px; font-weight: 700; text-decoration: none; display: inline-flex; align-items: center; gap: 4px; }
        .link-action-btn:hover { background: #0b63e5; color: #ffffff; border-color: #0b63e5; }

        /* Onboarding Empty Guide */
        .onboarding-guide-card { background: #ffffff; border: 1px solid #e2e8f0; border-radius: 20px; padding: 36px 28px; text-align: center; box-shadow: 0 4px 16px rgba(15,23,42,0.03); }
        .guide-icon-wrap { width: 64px; height: 64px; background: #eff6ff; border-radius: 50%; color: #0b63e5; display: flex; align-items: center; justify-content: center; margin: 0 auto 18px; }
        .guide-title { font-size: 20px; font-weight: 800; color: #0f172a; margin: 0 0 8px 0; }
        .guide-sub { font-size: 14px; color: #64748b; margin: 0 0 28px 0; max-width: 520px; margin-left: auto; margin-right: auto; line-height: 1.5; }
        .guide-steps-grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 16px; margin-bottom: 28px; text-align: left; }
        .guide-step-box { background: #f8fafc; border: 1px solid #f1f5f9; border-radius: 12px; padding: 16px; }
        .guide-step-num { font-size: 11px; font-weight: 800; color: #0b63e5; margin-bottom: 4px; }
        .guide-step-title { font-size: 14px; font-weight: 700; color: #0f172a; margin-bottom: 4px; }
        .guide-step-desc { font-size: 12px; color: #64748b; margin: 0; line-height: 1.45; }

        /* Medical Disclaimer */
        .disclaimer-card { background: #fef2f2; border: 1px solid #fee2e2; border-radius: 16px; padding: 20px; text-align: center; margin-top: 28px; }
        .disclaimer-title { font-size: 11px; font-weight: 800; color: #dc2626; text-transform: uppercase; letter-spacing: 0.6px; margin: 0 0 6px 0; display: flex; align-items: center; justify-content: center; gap: 6px; }
        .disclaimer-text { font-size: 12px; color: #64748b; line-height: 1.6; margin: 0 auto; max-width: 900px; }

        .floating-chat-fab { position: fixed; bottom: 28px; right: 28px; width: 52px; height: 52px; border-radius: 50%; background: #006970; color: #ffffff; display: flex; align-items: center; justify-content: center; box-shadow: 0 6px 18px rgba(0, 105, 112, 0.4); text-decoration: none; z-index: 900; transition: transform 0.2s; }
        .floating-chat-fab:hover { transform: scale(1.08); }

        .error { color: #dc2626; font-size: 12px; font-weight: 600; margin-top: 4px; display: block; }


        /* Responsive Media Queries */
        @media (max-width: 992px) {
            .report-grid { grid-template-columns: 1fr; }
            .ai-grid { grid-template-columns: 1fr; }
            .exec-stats-grid { grid-template-columns: repeat(2, 1fr); }
            .guide-steps-grid { grid-template-columns: 1fr; }
        }

        @media (max-width: 576px) {
            .scanner-title { font-size: 24px; }
            .upload-card, .recent-card, .extracted-card, .ai-analysis-card, .exec-summary-card, .onboarding-guide-card { padding: 18px; }
            .exec-stats-grid { grid-template-columns: 1fr; }
            .samples-grid { grid-template-columns: 1fr; }
        }

        /* Clean Print Styles for Patient Reports */
        @media print {
            body { background: #ffffff !important; font-size: 11pt; }
            .auth-topbar, .patient-sidebar, .scanner-tabs, .upload-card, .recent-card, .floating-chat-fab, .report-actions-row, .ocr-accordion, .disclaimer-card, .param-toolbar { display: none !important; }
            .report-grid { display: block !important; }
            .patient-main-content { padding: 0 !important; width: 100% !important; }
            .exec-summary-card, .extracted-card, .ai-analysis-card, .patient-meta-banner { box-shadow: none !important; border: 1px solid #cbd5e1 !important; page-break-inside: avoid; }
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
    <!-- Header Title -->
    <div class="scanner-header">
        <h1 class="scanner-title">Scanner Hub</h1>
        <p class="scanner-subtitle">Instant medicine identification and prescription digitization powered by AI.</p>
    </div>

    <!-- Navigation Tabs -->
    <div class="scanner-tabs">
        <a href="MedicineScan.aspx" class="scanner-tab">Medicine Scanner</a>
        <a href="MedicineScan.aspx" class="scanner-tab">Prescription Digitization</a>
        <a href="ReportScan.aspx" class="scanner-tab active">Report Scanner</a>
    </div>

    <!-- Section Heading -->
    <div style="margin-bottom: 24px;">
        <h2 style="font-size: 24px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">Medical Report Scanner &amp; Clinical Intelligence</h2>
        <p style="font-size: 14px; color: #64748b; margin: 0; line-height: 1.5;">Upload your diagnostic lab reports (CBC, C-Reactive Protein, Liver, Kidney, Blood Sugar, Thyroid, or Lipid Profile) for instant biomarker extraction, visual range indicators, and plain-English medical insights.</p>
    </div>

    <asp:ValidationSummary ID="valSummary" runat="server" CssClass="error" HeaderText="Please check the following:" />
    <asp:Label ID="lblMessage" runat="server"></asp:Label>

    <!-- Scan Alert Message Banner -->
    <asp:Panel ID="pnlScanAlert" runat="server" Visible="false">
        <div class="alert-title-text">
            <span class="material-symbols-outlined" style="font-size: 20px;">info</span>
            <asp:Label ID="lblAlertTitle" runat="server"></asp:Label>
        </div>
        <p class="alert-body-text">
            <asp:Label ID="lblAlertMessage" runat="server"></asp:Label>
        </p>
    </asp:Panel>

    <!-- Main Report Grid -->
    <div class="report-grid">
        <!-- Left Column: Upload & Recent History -->
        <div>
            <!-- Upload Card -->
            <div class="upload-card">
                <div class="upload-icon-circle">
                    <span class="material-symbols-outlined" style="font-size: 28px;">upload_file</span>
                </div>
                <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0 0 6px 0;">Upload Medical Report</h3>
                <p style="font-size: 13px; color: #64748b; margin: 0 0 16px 0; line-height: 1.5;">Drag &amp; drop your clinical report (PDF, JPG, PNG)</p>

                <!-- Drag & Drop Zone -->
                <div class="dropzone-box" id="dropZone" onclick="document.getElementById('<%= fileUploadReport.ClientID %>').click();">
                    <span class="material-symbols-outlined" style="font-size: 32px; color: #0b63e5; display: block; margin-bottom: 6px;">cloud_upload</span>
                    <div style="font-size: 13px; font-weight: 700; color: #1e293b; margin-bottom: 2px;">Click to Browse or Drag File Here</div>
                    <div style="font-size: 11px; color: #64748b;">Supports PDF, JPG, PNG (Max 15MB)</div>
                </div>

                <!-- Instant File Selection Preview Box -->
                <div id="filePreviewWrap" class="file-preview-card" style="display: none;">
                    <img id="imgPreviewThumb" class="file-preview-thumb" src="" alt="Report Thumbnail" style="display:none;" />
                    <div id="iconPreviewDoc" class="file-preview-icon" style="display:none;">
                        <span class="material-symbols-outlined" style="font-size: 24px;">description</span>
                    </div>
                    <div class="file-preview-info">
                        <div id="prevFileName" class="file-preview-name">Report File Selected</div>
                        <div id="prevFileSize" class="file-preview-meta">Ready to analyze with OCR</div>
                    </div>
                    <button type="button" class="btn-clear-preview" onclick="clearSelectedFile();" title="Remove file">×</button>
                </div>

                <div style="display: none;">
                    <asp:FileUpload ID="fileUploadReport" runat="server" onchange="handleFileSelect(this);" />
                </div>
                <asp:RequiredFieldValidator ID="reqFile" runat="server" ControlToValidate="fileUploadReport" ErrorMessage="Please select a report file." CssClass="error" Display="Dynamic"></asp:RequiredFieldValidator>
                <asp:CustomValidator ID="cvFile" runat="server" ControlToValidate="fileUploadReport" ErrorMessage="Invalid file type. Only PDF, JPG, and PNG are allowed." CssClass="error" Display="Dynamic" OnServerValidate="cvFile_ServerValidate"></asp:CustomValidator>

                <div style="text-align: left; margin-bottom: 16px;">
                    <label style="font-size: 12px; font-weight: 700; color: #475569;">Report Label / Notes (Optional):</label>
                    <asp:TextBox ID="txtReportName" runat="server" CssClass="form-control-custom" placeholder="Leave empty for auto-detection"></asp:TextBox>
                </div>

                <!-- Primary Scan & Analyze Button -->
                <asp:Button ID="btnScan" runat="server" Text="Scan &amp; Analyze Report" CssClass="btn-select-files" OnClick="btnScan_Click" />

                <!-- Demonstration Clinical Samples -->
                <div class="samples-section-title">
                    <span class="material-symbols-outlined" style="font-size: 16px; color: #0b63e5;">science</span>
                    <span>TRY DEMONSTRATION LAB SAMPLES</span>
                </div>

                <div class="samples-grid">
                    <asp:LinkButton ID="btnSampleCbc" runat="server" OnClick="btnSampleCbc_Click" CssClass="btn-sample-tile" CausesValidation="false" title="Complete Blood Count">
                        <span class="material-symbols-outlined" style="font-size: 18px; color: #dc2626;">bloodtype</span>
                        <span>CBC Panel</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnSampleCrp" runat="server" OnClick="btnSampleCrp_Click" CssClass="btn-sample-tile" CausesValidation="false" title="C-Reactive Protein Serology">
                        <span class="material-symbols-outlined" style="font-size: 18px; color: #0b63e5;">biotech</span>
                        <span>CRP Serology</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnSampleDiabetes" runat="server" OnClick="btnSampleDiabetes_Click" CssClass="btn-sample-tile" CausesValidation="false" title="Diabetes & Lipids">
                        <span class="material-symbols-outlined" style="font-size: 18px; color: #d97706;">vital_signs</span>
                        <span>Sugar &amp; Lipids</span>
                    </asp:LinkButton>

                    <asp:LinkButton ID="btnSampleLiverKidney" runat="server" OnClick="btnSampleLiverKidney_Click" CssClass="btn-sample-tile" CausesValidation="false" title="Liver & Kidney Profile">
                        <span class="material-symbols-outlined" style="font-size: 18px; color: #16a34a;">science</span>
                        <span>Liver &amp; Kidney</span>
                    </asp:LinkButton>
                </div>
            </div>

            <!-- Recent Analyses Card (Live Database Integration) -->
            <div class="recent-card">
                <div class="recent-title">
                    <span class="material-symbols-outlined" style="font-size: 16px;">history</span>
                    <span>RECENT REPORT ANALYSES</span>
                </div>
                
                <asp:Literal ID="litRecentReports" runat="server"></asp:Literal>
            </div>
        </div>

        <!-- Right Column: Results & AI Clinical Insights -->
        <div>
            <!-- Active Analysis Result Panel -->
            <asp:Panel ID="pnlAnalysisResult" runat="server" Visible="false">
                
                <!-- Hospital & Patient Details Metadata Strip -->
                <asp:Literal ID="litPatientMetaBanner" runat="server"></asp:Literal>

                <!-- Executive Summary Top Banner -->
                <asp:Literal ID="litReportSummaryHeader" runat="server"></asp:Literal>

                <!-- Extracted Lab Parameters Table Card -->
                <div class="extracted-card">
                    <div class="extracted-header">
                        <h3 class="extracted-title">
                            <span class="material-symbols-outlined" style="color: #0b63e5;">analytics</span>
                            <span>Extracted Clinical Parameters</span>
                        </h3>
                        <span style="background: #2563eb; color: #ffffff; padding: 4px 14px; border-radius: 20px; font-size: 11px; font-weight: 700;">
                            <asp:Label ID="lblReportBadge" runat="server" Text="Lab Analysis"></asp:Label>
                        </span>
                    </div>

                    <!-- Instant Search & Quick Filter Toolbar -->
                    <div class="param-toolbar">
                        <div class="param-filter-pills">
                            <button type="button" class="param-filter-btn active" onclick="filterTable('all', this);">All Tests</button>
                            <button type="button" class="param-filter-btn" onclick="filterTable('flagged', this);">Attention Needed</button>
                            <button type="button" class="param-filter-btn" onclick="filterTable('normal', this);">Normal</button>
                        </div>
                        <div class="param-search-box">
                            <span class="material-symbols-outlined" style="font-size: 16px; color: #94a3b8;">search</span>
                            <input type="text" id="paramSearchInput" onkeyup="searchParamTable();" placeholder="Filter by test name (e.g. CRP, Hb)..." class="param-search-input" />
                        </div>
                    </div>

                    <div class="table-responsive">
                        <table class="lab-table" id="tblLabResults">
                            <thead>
                                <tr>
                                    <th style="width: 32%;">TEST / PARAMETER</th>
                                    <th style="width: 18%;">YOUR RESULT</th>
                                    <th style="width: 25%;">VISUAL RANGE GAUGE</th>
                                    <th style="width: 15%;">NORMAL RANGE</th>
                                    <th style="width: 10%;">STATUS</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Literal ID="litLabRows" runat="server"></asp:Literal>
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Uploaded File Preview (browser-native viewer: iframe for PDF, img for photos — no library needed) -->
                <asp:Panel ID="pnlFilePreview" runat="server" Visible="false" CssClass="extracted-card">
                    <div class="extracted-header">
                        <h3 class="extracted-title">
                            <span class="material-symbols-outlined" style="color: #0b63e5;">visibility</span>
                            <span>Uploaded File Preview</span>
                        </h3>
                        <asp:HyperLink ID="lnkDownloadFile" runat="server" Text="Download" CssClass="link-action-btn" Target="_blank"></asp:HyperLink>
                    </div>
                    <asp:Literal ID="litFilePreview" runat="server"></asp:Literal>
                </asp:Panel>

                <!-- AI Health Analysis Card -->
                <div class="ai-analysis-card">
                    <div style="display: flex; align-items: center; justify-content: space-between; flex-wrap: wrap; gap: 8px;">
                        <div>
                            <h3 style="font-size: 18px; font-weight: 800; color: #0f172a; margin: 0 0 4px 0; display: flex; align-items: center; gap: 8px;">
                                <span class="material-symbols-outlined" style="color: #0b63e5;">auto_awesome</span>
                                <span>AI Clinical Insights &amp; Breakdown</span>
                            </h3>
                            <p style="font-size: 12px; color: #64748b; margin: 0;">Plain-English interpretation powered by MedAssist AI Engine</p>
                        </div>
                    </div>

                    <!-- 3 Grid AI Insight Cards -->
                    <div class="ai-grid">
                        <div class="ai-box ai-box-normal">
                            <div class="ai-box-title" style="color: #16a34a;">
                                <span class="material-symbols-outlined" style="font-size: 18px;">check_circle</span>
                                <span>Normal Findings</span>
                            </div>
                            <asp:Literal ID="litAiNormal" runat="server"></asp:Literal>
                        </div>

                        <div class="ai-box ai-box-concerns">
                            <div class="ai-box-title" style="color: #dc2626;">
                                <span class="material-symbols-outlined" style="font-size: 18px;">warning</span>
                                <span>Observed Flags &amp; Review</span>
                            </div>
                            <asp:Literal ID="litAiConcerns" runat="server"></asp:Literal>
                        </div>

                        <div class="ai-box ai-box-action">
                            <div class="ai-box-title" style="color: #0b63e5;">
                                <span class="material-symbols-outlined" style="font-size: 18px;">lightbulb</span>
                                <span>Recommended Action Plan</span>
                            </div>
                            <asp:Literal ID="litAiAction" runat="server"></asp:Literal>
                        </div>
                    </div>

                    <!-- Smart Questions for Doctor -->
                    <div class="doctor-questions-card">
                        <div class="doctor-q-header">
                            <div class="doctor-q-title">
                                <span class="material-symbols-outlined" style="font-size: 16px;">psychology_alt</span>
                                <span>Smart Questions to Ask Your Doctor</span>
                            </div>
                            <button type="button" class="btn-copy-q" onclick="copyDoctorQuestions();" title="Copy questions to clipboard">
                                <span class="material-symbols-outlined" style="font-size: 14px;">content_copy</span>
                                <span>Copy Questions</span>
                            </button>
                        </div>
                        <asp:Literal ID="litDoctorQuestions" runat="server"></asp:Literal>
                    </div>

                    <!-- Action Toolbar -->
                    <div class="report-actions-row">
                        <div style="display: flex; gap: 10px; flex-wrap: wrap;">
                            <button type="button" onclick="window.print();" class="btn-action-primary">
                                <span class="material-symbols-outlined" style="font-size: 18px;">print</span>
                                <span>Print / Save PDF Report</span>
                            </button>
                            <a href="ChatBot.aspx" class="btn-action-secondary">
                                <span class="material-symbols-outlined" style="font-size: 18px; color: #006970;">smart_toy</span>
                                <span>Discuss with MedAssist AI</span>
                            </a>
                        </div>
                        <a href="ReportScan.aspx" style="font-size: 13px; font-weight: 700; color: #64748b; text-decoration: none; display: inline-flex; align-items: center; gap: 4px;">
                            <span class="material-symbols-outlined" style="font-size: 16px;">refresh</span>
                            <span>Scan Another Report</span>
                        </a>
                    </div>

                    <!-- Collapsible Raw OCR Accordion -->
                    <details class="ocr-accordion">
                        <summary>
                            <span style="display: flex; align-items: center; gap: 6px;">
                                <span class="material-symbols-outlined" style="font-size: 18px; color: #0b63e5;">text_snippet</span>
                                <span>View Raw Extracted Text (Tesseract OCR Engine)</span>
                            </span>
                            <span class="material-symbols-outlined" style="font-size: 18px;">expand_more</span>
                        </summary>
                        <div class="ocr-accordion-body">
                            <div style="text-align: right; margin-bottom: 6px;">
                                <button type="button" class="btn-copy-q" onclick="copyOcrText();">
                                    <span class="material-symbols-outlined" style="font-size: 14px;">content_copy</span>
                                    <span>Copy Text</span>
                                </button>
                            </div>
                            <div class="ocr-text-box" id="rawOcrContainer">
                                <asp:Literal ID="litReportOcrText" runat="server"></asp:Literal>
                            </div>
                        </div>
                    </details>
                </div>
            </asp:Panel>

            <!-- Onboarding Empty State (Visible by default until a report is scanned) -->
            <asp:Panel ID="pnlEmptyGuide" runat="server">
                <div class="onboarding-guide-card">
                    <div class="guide-icon-wrap">
                        <span class="material-symbols-outlined" style="font-size: 32px;">document_scanner</span>
                    </div>
                    <h3 class="guide-title">AI Clinical Lab Report Analyzer</h3>
                    <p class="guide-sub">Easily translate complex laboratory diagnostics into actionable, plain-English health summaries with visual normal range gauges and doctor consultation questions.</p>

                    <div class="guide-steps-grid">
                        <div class="guide-step-box">
                            <div class="guide-step-num">STEP 1</div>
                            <div class="guide-step-title">Upload Diagnostic File</div>
                            <p class="guide-step-desc">Upload any clear photo or PDF of your CBC, Serology (CRP), metabolic, liver, thyroid, or lipid report.</p>
                        </div>

                        <div class="guide-step-box">
                            <div class="guide-step-num">STEP 2</div>
                            <div class="guide-step-title">Automated OCR Extraction</div>
                            <p class="guide-step-desc">Multi-pass Tesseract OCR detects clinical biomarkers, units, patient metadata, and reference boundaries.</p>
                        </div>

                        <div class="guide-step-box">
                            <div class="guide-step-num">STEP 3</div>
                            <div class="guide-step-title">Visual Range &amp; AI Advice</div>
                            <p class="guide-step-desc">Instantly see if your values fall in the normal zone, with tailored questions for your doctor.</p>
                        </div>
                    </div>

                    <div style="display: flex; justify-content: center; gap: 12px; flex-wrap: wrap;">
                        <button type="button" onclick="document.getElementById('<%= fileUploadReport.ClientID %>').click();" class="btn-action-primary" style="padding: 12px 24px;">
                            <span class="material-symbols-outlined" style="font-size: 18px;">upload_file</span>
                            <span>Choose Report File</span>
                        </button>
                    </div>
                </div>
            </asp:Panel>
        </div>
    </div>

    <!-- Medical Disclaimer -->
    <div class="disclaimer-card">
        <div class="disclaimer-title">
            <span class="material-symbols-outlined" style="font-size: 16px;">medical_services</span>
            <span>CLINICAL DISCLAIMER</span>
        </div>
        <p class="disclaimer-text">
            This AI-assisted laboratory analysis is provided for educational and informational purposes only and does not constitute professional medical diagnosis or clinical treatment. Always review your laboratory findings with a licensed healthcare provider before making any medical, dietary, or medication changes.
        </p>
    </div>

    <!-- Floating Chat FAB -->
    <a href="ChatBot.aspx" class="floating-chat-fab" title="AI Health Assistant">
        <span class="material-symbols-outlined" style="font-size: 26px;">smart_toy</span>
    </a>

    <script>
        function handleFileSelect(input) {
            if (input.files && input.files[0]) {
                var file = input.files[0];
                var previewWrap = document.getElementById("filePreviewWrap");
                var nameText = document.getElementById("prevFileName");
                var sizeText = document.getElementById("prevFileSize");
                var thumb = document.getElementById("imgPreviewThumb");
                var docIcon = document.getElementById("iconPreviewDoc");

                if (previewWrap && nameText && sizeText) {
                    nameText.innerText = file.name;
                    var sz = (file.size / 1024).toFixed(1);
                    if (sz > 1024) {
                        sizeText.innerText = (sz / 1024).toFixed(2) + " MB • Ready to analyze";
                    } else {
                        sizeText.innerText = sz + " KB • Ready to analyze";
                    }

                    if (file.type.startsWith("image/")) {
                        var reader = new FileReader();
                        reader.onload = function (e) {
                            thumb.src = e.target.result;
                            thumb.style.display = "block";
                            docIcon.style.display = "none";
                        };
                        reader.readAsDataURL(file);
                    } else {
                        thumb.style.display = "none";
                        docIcon.style.display = "flex";
                    }

                    previewWrap.style.display = "flex";
                }
            }
        }

        function clearSelectedFile() {
            var fileInput = document.getElementById("<%= fileUploadReport.ClientID %>");
            var previewWrap = document.getElementById("filePreviewWrap");
            if (fileInput) fileInput.value = "";
            if (previewWrap) previewWrap.style.display = "none";
        }

        // Live Table Filtering by status
        var currentFilter = 'all';
        function filterTable(status, btn) {
            currentFilter = status;
            var buttons = document.querySelectorAll(".param-filter-btn");
            buttons.forEach(function (b) { b.classList.remove("active"); });
            if (btn) btn.classList.add("active");

            applyTableFilters();
        }

        function searchParamTable() {
            applyTableFilters();
        }

        function applyTableFilters() {
            var input = document.getElementById("paramSearchInput");
            var term = input ? input.value.trim().toLowerCase() : "";

            var rows = document.querySelectorAll("#tblLabResults tbody tr.lab-row");
            var tipRows = document.querySelectorAll("#tblLabResults tbody tr.lab-tip-row");

            rows.forEach(function (row, idx) {
                var rowStatus = row.getAttribute("data-status") || "";
                var rowName = row.getAttribute("data-name") || "";
                var tipRow = tipRows[idx];

                var matchStatus = (currentFilter === 'all') 
                    || (currentFilter === 'flagged' && (rowStatus === 'high' || rowStatus === 'low'))
                    || (currentFilter === 'normal' && rowStatus === 'normal');

                var matchSearch = (term === "") || (rowName.indexOf(term) > -1);

                if (matchStatus && matchSearch) {
                    row.style.display = "";
                    if (tipRow) tipRow.style.display = "";
                } else {
                    row.style.display = "none";
                    if (tipRow) tipRow.style.display = "none";
                }
            });
        }

        function copyDoctorQuestions() {
            var list = document.getElementById("doctorQList");
            if (list) {
                var text = list.innerText;
                navigator.clipboard.writeText(text).then(function () {
                    showToast("Doctor questions copied to clipboard!");
                });
            }
        }

        function copyOcrText() {
            var container = document.getElementById("rawOcrContainer");
            if (container) {
                var text = container.innerText;
                navigator.clipboard.writeText(text).then(function () {
                    showToast("Extracted OCR text copied to clipboard!");
                });
            }
        }

        // Drag & Drop support
        document.addEventListener("DOMContentLoaded", function () {
            var dropZone = document.getElementById("dropZone");
            var fileInput = document.getElementById("<%= fileUploadReport.ClientID %>");

            if (dropZone && fileInput) {
                ['dragenter', 'dragover'].forEach(eventName => {
                    dropZone.addEventListener(eventName, function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        dropZone.classList.add('dropzone-dragover');
                    }, false);
                });

                ['dragleave', 'drop'].forEach(eventName => {
                    dropZone.addEventListener(eventName, function (e) {
                        e.preventDefault();
                        e.stopPropagation();
                        dropZone.classList.remove('dropzone-dragover');
                    }, false);
                });

                dropZone.addEventListener('drop', function (e) {
                    var dt = e.dataTransfer;
                    var files = dt.files;
                    if (files.length > 0) {
                        fileInput.files = files;
                        handleFileSelect(fileInput);
                    }
                }, false);
            }
        });
    </script>
</asp:Content>
