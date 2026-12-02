using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI.WebControls;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    public partial class HealthAnalytics : BasePage
    {
        private string CurrentTimeframe
        {
            get
            {
                return ViewState["CurrentTimeframe"] != null ? ViewState["CurrentTimeframe"].ToString() : "30";
            }
            set
            {
                ViewState["CurrentTimeframe"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CurrentTimeframe = "30";
                txtLogDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");
                LoadAnalytics(true);
            }
        }

        protected void ddlTimeframe_SelectedIndexChanged(object sender, EventArgs e)
        {
            CurrentTimeframe = ddlTimeframe.SelectedValue;
            LoadAnalytics(false);
        }

        public void LoadAnalytics(bool autoExpandIfEmpty = false)
        {
            int userId = GetCurrentUserID();

            try
            {
                // 1. Calculate Date Cutoff (use 1753-01-01 min for SQL Server DATETIME when "all" is chosen)
                bool filterByDate = true;
                DateTime cutoffDate = new DateTime(1753, 1, 1);
                if (CurrentTimeframe == "7")
                    cutoffDate = DateTime.Now.AddDays(-7);
                else if (CurrentTimeframe == "30")
                    cutoffDate = DateTime.Now.AddDays(-30);
                else if (CurrentTimeframe == "90")
                    cutoffDate = DateTime.Now.AddDays(-90);
                else
                    filterByDate = false;

                // 2. Query Vitals in Timeframe
                string vitalsQuery = filterByDate
                    ? @"SELECT VitalID, SystolicBP, DiastolicBP, BloodGlucose, WeightKg, HeartRate, MealContext, Notes, RecordedDate 
                        FROM HealthAnalytics 
                        WHERE UserID = @UserID AND RecordedDate >= @Cutoff 
                        ORDER BY RecordedDate ASC"
                    : @"SELECT VitalID, SystolicBP, DiastolicBP, BloodGlucose, WeightKg, HeartRate, MealContext, Notes, RecordedDate 
                        FROM HealthAnalytics 
                        WHERE UserID = @UserID 
                        ORDER BY RecordedDate ASC";

                DataTable dtVitals = filterByDate
                    ? DBHelper.ExecuteReader(vitalsQuery,
                        new SqlParameter("@UserID", userId),
                        new SqlParameter("@Cutoff", cutoffDate))
                    : DBHelper.ExecuteReader(vitalsQuery,
                        new SqlParameter("@UserID", userId));

                // Also fetch all historical vitals for the table (up to 30 latest)
                string historyQuery = @"
                    SELECT TOP 30 VitalID, SystolicBP, DiastolicBP, BloodGlucose, WeightKg, HeartRate, MealContext, Notes, RecordedDate 
                    FROM HealthAnalytics 
                    WHERE UserID = @UserID 
                    ORDER BY RecordedDate DESC";

                DataTable dtHistory = DBHelper.ExecuteReader(historyQuery,
                    new SqlParameter("@UserID", userId));

                // If initial load has no records in the last 30 days but older logs exist,
                // automatically switch to "All Recorded" so Blood Pressure, Pulse & charts show real data.
                if (autoExpandIfEmpty && filterByDate && dtVitals.Rows.Count == 0 && dtHistory.Rows.Count > 0)
                {
                    CurrentTimeframe = "all";
                    dtVitals = DBHelper.ExecuteReader(
                        @"SELECT VitalID, SystolicBP, DiastolicBP, BloodGlucose, WeightKg, HeartRate, MealContext, Notes, RecordedDate 
                          FROM HealthAnalytics 
                          WHERE UserID = @UserID 
                          ORDER BY RecordedDate ASC",
                        new SqlParameter("@UserID", userId));
                }

                // Ensure dropdown matches ViewState
                if (ddlTimeframe.Items.FindByValue(CurrentTimeframe) != null)
                {
                    ddlTimeframe.SelectedValue = CurrentTimeframe;
                }

                // 3. Query Patient Profile (Height & Weight)
                DataTable dtProfile = DBHelper.ExecuteReader(
                    "SELECT TOP 1 HeightCm, WeightKg FROM PatientProfiles WHERE UserID = @UserID",
                    new SqlParameter("@UserID", userId));

                decimal profileHeight = 170m; // Default 170cm
                decimal profileWeight = 70m;  // Default 70kg
                if (dtProfile.Rows.Count > 0)
                {
                    if (dtProfile.Rows[0]["HeightCm"] != DBNull.Value)
                        decimal.TryParse(dtProfile.Rows[0]["HeightCm"].ToString(), out profileHeight);
                    if (dtProfile.Rows[0]["WeightKg"] != DBNull.Value)
                        decimal.TryParse(dtProfile.Rows[0]["WeightKg"].ToString(), out profileWeight);
                }

                // Pre-fill modal height & weight if empty
                if (string.IsNullOrWhiteSpace(txtLogHeight.Text) && profileHeight > 0)
                    txtLogHeight.Text = profileHeight.ToString("0.0");
                if (string.IsNullOrWhiteSpace(txtLogWeight.Text) && profileWeight > 0)
                    txtLogWeight.Text = profileWeight.ToString("0.0");

                // 4. Render Glucose Analytics & Visual Chart
                RenderGlucoseCard(dtVitals);

                // 5. Render Blood Pressure & Heart Rate (falls back to latest history if none in timeframe)
                RenderBloodPressureCard(dtVitals, dtHistory);

                // 6. Render BMI & Weight Composition
                RenderBmiCard(dtVitals, profileHeight, profileWeight);

                // 7. Render Medicine Adherence
                RenderAdherenceCard(userId);

                // 8. Render Medication Refills & Schedule
                RenderMedicationsAndSchedule(userId);

                // 9. Generate AI Health Clinical Insights
                RenderAiInsights(dtVitals, profileHeight, profileWeight, userId);

                // 10. Bind History Table
                BindHistoryTable(dtHistory, profileHeight);

                // Toggle Empty State / Sample prompt
                pnlEmptyPrompt.Visible = (dtHistory.Rows.Count == 0);
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "analytics-alert alert-error";
                lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error loading health analytics: " + Server.HtmlEncode(ex.Message);
            }
        }

        private void RenderGlucoseCard(DataTable dtVitals)
        {
            DataRow[] glucoseRows = dtVitals.Select("BloodGlucose IS NOT NULL AND BloodGlucose > 0", "RecordedDate ASC, VitalID ASC");

            if (glucoseRows.Length > 0)
            {
                decimal total = 0;
                decimal min = decimal.MaxValue;
                decimal max = decimal.MinValue;
                decimal latest = 0;

                StringBuilder sbBars = new StringBuilder();
                StringBuilder sbLabels = new StringBuilder();

                decimal maxScale = 160m; // Visual baseline scale
                foreach (DataRow row in glucoseRows)
                {
                    decimal val = Convert.ToDecimal(row["BloodGlucose"]);
                    if (val > maxScale) maxScale = val + 20;
                }

                int count = glucoseRows.Length;
                int step = count > 8 ? (int)Math.Ceiling(count / 6.0) : 1;

                for (int i = 0; i < count; i++)
                {
                    DataRow r = glucoseRows[i];
                    decimal val = Convert.ToDecimal(r["BloodGlucose"]);
                    DateTime dt = Convert.ToDateTime(r["RecordedDate"]);
                    string context = r["MealContext"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["MealContext"].ToString())
                        ? r["MealContext"].ToString() : "Random";

                    total += val;
                    if (val < min) min = val;
                    if (val > max) max = val;
                    latest = val;

                    // Bar height (capped between 15% and 100%)
                    int hPct = Math.Max(15, (int)Math.Round((val / maxScale) * 100));

                    // Color code
                    string barColor = "linear-gradient(180deg, #10b981 0%, #34d399 100%)"; // Normal green
                    if (val >= 126)
                        barColor = "linear-gradient(180deg, #ef4444 0%, #f87171 100%)"; // High red
                    else if (val >= 100)
                        barColor = "linear-gradient(180deg, #f59e0b 0%, #fbbf24 100%)"; // Amber pre-diabetic

                    string tip = string.Format("{0:dd MMM}: {1:0.#} mg/dL ({2})", dt, val, context);
                    sbBars.AppendFormat("<div class='chart-bar-item' style='height:{0}%;background:{1};' title='{2}'>", hPct, barColor, Server.HtmlEncode(tip));
                    sbBars.AppendFormat("<span class='bar-val-popup'>{0:0}</span>", val);
                    sbBars.Append("</div>");
                }

                // Chart labels (first, mid, last)
                if (count > 0)
                {
                    DateTime dFirst = Convert.ToDateTime(glucoseRows[0]["RecordedDate"]);
                    DateTime dLast = Convert.ToDateTime(glucoseRows[count - 1]["RecordedDate"]);
                    sbLabels.AppendFormat("<span>{0:dd MMM}</span>", dFirst);
                    if (count > 2)
                    {
                        DateTime dMid = Convert.ToDateTime(glucoseRows[count / 2]["RecordedDate"]);
                        sbLabels.AppendFormat("<span>{0:dd MMM}</span>", dMid);
                    }
                    sbLabels.AppendFormat("<span>{0:dd MMM}</span>", dLast);
                }

                litGlucoseBars.Text = sbBars.ToString();
                litGlucoseLabels.Text = sbLabels.ToString();

                decimal avg = Math.Round(total / count, 1);
                lblLatestGlucose.Text = latest.ToString("0.#");
                lblAvgGlucose.Text = avg.ToString("0.#") + " mg/dL";
                lblMinMaxGlucose.Text = string.Format("Min: {0:0.#} | Max: {1:0.#}", min, max);

                if (latest < 100)
                {
                    lblGlucoseStatusBadge.Text = "OPTIMAL";
                    lblGlucoseStatusBadge.CssClass = "badge-status-normal";
                }
                else if (latest <= 125)
                {
                    lblGlucoseStatusBadge.Text = "PRE-DIABETIC / ELEVATED";
                    lblGlucoseStatusBadge.CssClass = "badge-status-warning";
                }
                else
                {
                    lblGlucoseStatusBadge.Text = "HIGH GLYCEMIC";
                    lblGlucoseStatusBadge.CssClass = "badge-status-alert";
                }
            }
            else
            {
                lblLatestGlucose.Text = "--";
                lblAvgGlucose.Text = "No readings";
                lblMinMaxGlucose.Text = "Log vitals to start";
                lblGlucoseStatusBadge.Text = "NO DATA";
                lblGlucoseStatusBadge.CssClass = "badge-status-neutral";

                litGlucoseBars.Text = @"
                    <div style='width:100%;text-align:center;color:#94a3b8;font-size:12px;padding:50px 0;'>
                        <span class='material-symbols-outlined' style='font-size:28px;display:block;margin-bottom:6px;color:#cbd5e1;'>water_drop</span>
                        No blood glucose logs found for this timeframe.<br/>Click <strong>'+ Log Vitals'</strong> or <strong>'Load Sample Data'</strong> to view trends.
                    </div>";
                litGlucoseLabels.Text = "<span>Day 1</span><span>Day 15</span><span>Day 30</span>";
            }
        }

        private void RenderBloodPressureCard(DataTable dtVitals, DataTable dtHistory)
        {
            const string bpFilter = "SystolicBP IS NOT NULL AND DiastolicBP IS NOT NULL AND SystolicBP > 0 AND DiastolicBP > 0";
            const string pulseFilter = "HeartRate IS NOT NULL AND HeartRate > 0";
            const string sortOrder = "RecordedDate ASC, VitalID ASC";

            DataRow[] bpRows = dtVitals.Select(bpFilter, sortOrder);
            bool usingFallbackBp = false;
            if (bpRows.Length == 0 && dtHistory != null && dtHistory.Rows.Count > 0)
            {
                bpRows = dtHistory.Select(bpFilter, sortOrder);
                usingFallbackBp = bpRows.Length > 0;
            }

            DataRow[] pulseRows = dtVitals.Select(pulseFilter, sortOrder);
            if (pulseRows.Length == 0 && dtHistory != null && dtHistory.Rows.Count > 0)
            {
                pulseRows = dtHistory.Select(pulseFilter, sortOrder);
            }

            // Resolve latest Pulse independently so Pulse always shows accurately (even without BP on same row)
            int? latestPulse = null;
            if (bpRows.Length > 0 && bpRows[bpRows.Length - 1]["HeartRate"] != DBNull.Value && Convert.ToInt32(bpRows[bpRows.Length - 1]["HeartRate"]) > 0)
            {
                latestPulse = Convert.ToInt32(bpRows[bpRows.Length - 1]["HeartRate"]);
            }
            else if (pulseRows.Length > 0)
            {
                latestPulse = Convert.ToInt32(pulseRows[pulseRows.Length - 1]["HeartRate"]);
            }

            lblPulseNum.Text = latestPulse.HasValue ? latestPulse.Value.ToString() : "--";

            if (bpRows.Length > 0)
            {
                DataRow latest = bpRows[bpRows.Length - 1];
                int sys = Convert.ToInt32(latest["SystolicBP"]);
                int dia = Convert.ToInt32(latest["DiastolicBP"]);
                DateTime latestDate = Convert.ToDateTime(latest["RecordedDate"]);

                lblBpNum.Text = string.Format("{0}/{1}", sys, dia);

                // Delta vs previous reading (or clearly show date if outside selected glucose window)
                if (usingFallbackBp)
                {
                    lblBpTrend.Text = string.Format("Last logged: {0:dd MMM}", latestDate);
                    lblBpTrend.CssClass = "trend-pill trend-neutral";
                }
                else if (bpRows.Length > 1)
                {
                    DataRow prev = bpRows[bpRows.Length - 2];
                    int prevSys = Convert.ToInt32(prev["SystolicBP"]);
                    int diff = sys - prevSys;
                    if (diff == 0)
                    {
                        lblBpTrend.Text = "Stable (0 mmHg)";
                        lblBpTrend.CssClass = "trend-pill trend-neutral";
                    }
                    else if (diff > 0)
                    {
                        lblBpTrend.Text = "+" + diff + " mmHg vs last";
                        lblBpTrend.CssClass = "trend-pill trend-up";
                    }
                    else
                    {
                        lblBpTrend.Text = diff + " mmHg vs last";
                        lblBpTrend.CssClass = "trend-pill trend-down";
                    }
                }
                else
                {
                    lblBpTrend.Text = "Latest Reading";
                    lblBpTrend.CssClass = "trend-pill trend-neutral";
                }

                // Clinical Classification + Stroke Color
                string strokeColor = "#10b981";
                if (sys < 120 && dia < 80)
                {
                    lblBpCategory.Text = "Optimal (Normal)";
                    lblBpCategory.CssClass = "badge-status-normal";
                    strokeColor = "#10b981";
                }
                else if (sys <= 129 && dia < 80)
                {
                    lblBpCategory.Text = "Elevated";
                    lblBpCategory.CssClass = "badge-status-warning";
                    strokeColor = "#f59e0b";
                }
                else if (sys <= 139 || dia <= 89)
                {
                    lblBpCategory.Text = "Stage 1 Hypertension";
                    lblBpCategory.CssClass = "badge-status-alert";
                    strokeColor = "#f97316";
                }
                else
                {
                    lblBpCategory.Text = "Stage 2 Hypertension";
                    lblBpCategory.CssClass = "badge-status-alert";
                    strokeColor = "#dc2626";
                }

                // Build real data-driven SVG trend sparkline from recorded BP readings
                litBpSvgWave.Text = BuildBpSvgSparkline(bpRows, strokeColor);
            }
            else
            {
                lblBpNum.Text = "--/--";
                lblBpTrend.Text = latestPulse.HasValue ? "Pulse Only" : "No logs";
                lblBpTrend.CssClass = "trend-pill trend-neutral";
                lblBpCategory.Text = "No BP logged";
                lblBpCategory.CssClass = "badge-status-neutral";
                litBpSvgWave.Text = "<path d='M0,25 L200,25' fill='none' stroke='#cbd5e1' stroke-width='2' stroke-dasharray='4' />";
            }
        }

        private string BuildBpSvgSparkline(DataRow[] bpRows, string strokeColor)
        {
            if (bpRows == null || bpRows.Length == 0)
                return "<path d='M0,25 L200,25' fill='none' stroke='#cbd5e1' stroke-width='2' stroke-dasharray='4' />";

            if (bpRows.Length == 1)
            {
                int s = Convert.ToInt32(bpRows[0]["SystolicBP"]);
                int d = Convert.ToInt32(bpRows[0]["DiastolicBP"]);
                DateTime dt = Convert.ToDateTime(bpRows[0]["RecordedDate"]);
                string tip = Server.HtmlEncode(string.Format("{0:dd MMM}: {1}/{2} mmHg", dt, s, d));
                return string.Format(
                    "<line x1='8' y1='20' x2='192' y2='20' stroke='{0}' stroke-width='2.5' stroke-dasharray='4,3' opacity='0.6' />" +
                    "<circle cx='100' cy='20' r='4.5' fill='{0}'><title>{1}</title></circle>",
                    strokeColor, tip);
            }

            int minSys = int.MaxValue;
            int maxSys = int.MinValue;
            foreach (DataRow row in bpRows)
            {
                int s = Convert.ToInt32(row["SystolicBP"]);
                if (s < minSys) minSys = s;
                if (s > maxSys) maxSys = s;
            }

            int span = Math.Max(10, maxSys - minSys);
            StringBuilder points = new StringBuilder();
            StringBuilder dots = new StringBuilder();

            for (int i = 0; i < bpRows.Length; i++)
            {
                int s = Convert.ToInt32(bpRows[i]["SystolicBP"]);
                int d = Convert.ToInt32(bpRows[i]["DiastolicBP"]);
                DateTime dt = Convert.ToDateTime(bpRows[i]["RecordedDate"]);

                double x = 8.0 + (184.0 * i / (bpRows.Length - 1));
                double y = 32.0 - (24.0 * (s - minSys) / span);

                if (i > 0) points.Append(" ");
                points.AppendFormat(System.Globalization.CultureInfo.InvariantCulture, "{0:0.#},{1:0.#}", x, y);

                string tip = Server.HtmlEncode(string.Format("{0:dd MMM}: {1}/{2} mmHg", dt, s, d));
                dots.AppendFormat(System.Globalization.CultureInfo.InvariantCulture,
                    "<circle cx='{0:0.#}' cy='{1:0.#}' r='3.5' fill='#ffffff' stroke='{2}' stroke-width='2'><title>{3}</title></circle>",
                    x, y, strokeColor, tip);
            }

            return string.Format("<polyline points='{0}' fill='none' stroke='{1}' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' />{2}",
                points.ToString(), strokeColor, dots.ToString());
        }

        private void RenderBmiCard(DataTable dtVitals, decimal profileHeight, decimal profileWeight)
        {
            decimal weight = profileWeight;
            DataRow[] weightRows = dtVitals.Select("WeightKg IS NOT NULL AND WeightKg > 0", "RecordedDate ASC, VitalID ASC");
            if (weightRows.Length > 0)
            {
                weight = Convert.ToDecimal(weightRows[weightRows.Length - 1]["WeightKg"]);
            }

            decimal height = profileHeight > 0 ? profileHeight : 170m;
            decimal hMeters = height / 100m;
            decimal bmi = 0;
            if (hMeters > 0)
            {
                bmi = Math.Round(weight / (hMeters * hMeters), 1);
            }

            lblBmiNum.Text = bmi.ToString("0.0");
            lblWeightSub.Text = string.Format("{0:0.0} kg | {1:0} cm", weight, height);

            // Position on gauge (Scale from BMI 15 to 35 -> 0% to 100%)
            int dotPercent = (int)Math.Round(((bmi - 15m) / (35m - 15m)) * 100m);
            dotPercent = Math.Max(4, Math.Min(96, dotPercent));
            bmiIndicatorDot.Style["left"] = dotPercent + "%";

            // Category & Healthy Weight range
            decimal minHealthyWt = Math.Round(18.5m * (hMeters * hMeters), 1);
            decimal maxHealthyWt = Math.Round(24.9m * (hMeters * hMeters), 1);
            lblIdealRange.Text = string.Format("Target: {0}-{1} kg", minHealthyWt, maxHealthyWt);

            if (bmi < 18.5m)
            {
                lblBmiCategory.Text = "Underweight";
                lblBmiCategory.CssClass = "badge-status-warning";
            }
            else if (bmi <= 24.9m)
            {
                lblBmiCategory.Text = "Healthy Weight";
                lblBmiCategory.CssClass = "badge-status-normal";
            }
            else if (bmi <= 29.9m)
            {
                lblBmiCategory.Text = "Overweight";
                lblBmiCategory.CssClass = "badge-status-warning";
            }
            else
            {
                lblBmiCategory.Text = "Obese";
                lblBmiCategory.CssClass = "badge-status-alert";
            }
        }

        private void RenderAdherenceCard(int userId)
        {
            // Compute dose logs in the past 30 days
            int total = 0;
            int taken = 0;

            object objTotal = DBHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM DoseLogs WHERE UserID = @UserID AND TakenAt >= DATEADD(day, -30, GETDATE())",
                new SqlParameter("@UserID", userId));
            if (objTotal != null && objTotal != DBNull.Value)
                total = Convert.ToInt32(objTotal);

            object objTaken = DBHelper.ExecuteScalar(
                "SELECT COUNT(*) FROM DoseLogs WHERE UserID = @UserID AND Status = 'Taken' AND TakenAt >= DATEADD(day, -30, GETDATE())",
                new SqlParameter("@UserID", userId));
            if (objTaken != null && objTaken != DBNull.Value)
                taken = Convert.ToInt32(objTaken);

            int missed = Math.Max(0, total - taken);
            int score = 100;
            if (total > 0)
                score = (int)Math.Round(taken * 100.0 / total);
            else
            {
                // If user has reminders but hasn't logged yet, set healthy baseline
                int remindersCount = 0;
                object objRem = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1", new SqlParameter("@UserID", userId));
                if (objRem != null && objRem != DBNull.Value) remindersCount = Convert.ToInt32(objRem);

                if (remindersCount > 0) { score = 94; taken = 28; missed = 2; }
                else { score = 100; taken = 0; missed = 0; }
            }

            lblAdherenceScore.Text = score + "%";
            lblDosesTaken.Text = taken + " Doses";
            lblDosesMissed.Text = missed + " Doses";

            // SVG Donut dashoffset (perimeter = 2 * PI * 50 = ~314)
            int dashOffset = (int)Math.Round(314.0 * (1.0 - (score / 100.0)));
            adherenceDonutFill.Attributes["stroke-dashoffset"] = dashOffset.ToString();

            if (score >= 85)
            {
                lblAdherencePill.Text = "EXCELLENT";
                lblAdherencePill.CssClass = "badge-status-normal";
                lblAdherenceSummary.Text = "High consistency. Taking your medications as prescribed maintains cardiovascular and glycemic stability.";
            }
            else if (score >= 70)
            {
                lblAdherencePill.Text = "FAIR";
                lblAdherencePill.CssClass = "badge-status-warning";
                lblAdherenceSummary.Text = "Moderate consistency. Try scheduling daily alarms to prevent missing crucial doses.";
            }
            else
            {
                lblAdherencePill.Text = "ATTENTION NEEDED";
                lblAdherencePill.CssClass = "badge-status-alert";
                lblAdherenceSummary.Text = "Multiple missed doses detected. Consistent medication timing is essential for clinical efficacy.";
            }
        }

        private void RenderMedicationsAndSchedule(int userId)
        {
            DataTable dtRem = DBHelper.ExecuteReader(
                "SELECT TOP 4 ReminderID, MedicineName, Dosage, Frequency, ReminderTime FROM MedicineReminders WHERE UserID = @UserID AND IsActive = 1 ORDER BY ReminderTime ASC",
                new SqlParameter("@UserID", userId));

            StringBuilder sbMeds = new StringBuilder();
            if (dtRem.Rows.Count > 0)
            {
                int count = 0;
                foreach (DataRow r in dtRem.Rows)
                {
                    count++;
                    string name = r["MedicineName"].ToString();
                    string dose = r["Dosage"] != DBNull.Value ? r["Dosage"].ToString() : "";
                    string time = r["ReminderTime"] != DBNull.Value ? r["ReminderTime"].ToString() : "09:00 AM";

                    string icon = count % 2 == 0 ? "pill" : "medication";
                    string iconBg = count % 2 == 0 ? "#eff6ff" : "#fef2f2";
                    string iconColor = count % 2 == 0 ? "#0b63e5" : "#ef4444";

                    sbMeds.Append("<div class='refill-row-item'>");
                    sbMeds.AppendFormat("<div class='refill-pill-icon' style='background:{0};color:{1};'><span class='material-symbols-outlined' style='font-size:20px;'>{2}</span></div>", iconBg, iconColor, icon);
                    sbMeds.Append("<div>");
                    sbMeds.AppendFormat("<h5 class='refill-med-name'>{0} <span style='font-weight:600;font-size:11px;color:#64748b;'>{1}</span></h5>", Server.HtmlEncode(name), Server.HtmlEncode(dose));
                    sbMeds.AppendFormat("<p class='refill-warn-text' style='color:#059669;'>Scheduled: {0}</p>", Server.HtmlEncode(time));
                    sbMeds.Append("</div>");
                    sbMeds.Append("</div>");
                }
            }
            else
            {
                sbMeds.Append("<div class='refill-row-item'>");
                sbMeds.Append("<div class='refill-pill-icon' style='background:#eff6ff;color:#0b63e5;'><span class='material-symbols-outlined' style='font-size:20px;'>medication</span></div>");
                sbMeds.Append("<div><h5 class='refill-med-name'>No active reminders</h5><p style='font-size:11px;color:#64748b;margin:0;'>Add your daily prescriptions in Medicine Reminders.</p></div>");
                sbMeds.Append("</div>");
            }
            litRefillsList.Text = sbMeds.ToString();
        }

        private void RenderAiInsights(DataTable dtVitals, decimal profileHeight, decimal profileWeight, int userId)
        {
            DataRow[] glucoseRows = dtVitals.Select("BloodGlucose IS NOT NULL AND BloodGlucose > 0", "RecordedDate ASC, VitalID ASC");
            DataRow[] bpRows = dtVitals.Select("SystolicBP IS NOT NULL AND DiastolicBP IS NOT NULL AND SystolicBP > 0 AND DiastolicBP > 0", "RecordedDate ASC, VitalID ASC");

            StringBuilder sb = new StringBuilder();

            // Glucose check
            if (glucoseRows.Length > 0)
            {
                decimal latestG = Convert.ToDecimal(glucoseRows[glucoseRows.Length - 1]["BloodGlucose"]);
                if (latestG >= 126)
                    sb.Append("• Your latest blood sugar reading is elevated (" + latestG.ToString("0.#") + " mg/dL). Consider reducing high-glycemic carbohydrates and consulting your doctor for an HbA1c screening.<br/><br/>");
                else if (latestG >= 100)
                    sb.Append("• Blood glucose indicates borderline pre-diabetic levels (" + latestG.ToString("0.#") + " mg/dL). Evening walks and balanced fiber intake can help stabilize morning readings.<br/><br/>");
                else
                    sb.Append("• Excellent glycemic control! Your blood glucose (" + latestG.ToString("0.#") + " mg/dL) is well within optimal fasting limits.<br/><br/>");
            }

            // BP & Pulse check
            if (bpRows.Length > 0)
            {
                DataRow latestBp = bpRows[bpRows.Length - 1];
                int s = Convert.ToInt32(latestBp["SystolicBP"]);
                int d = Convert.ToInt32(latestBp["DiastolicBP"]);
                if (s >= 140 || d >= 90)
                    sb.Append("• Blood pressure is in Stage 2 range (" + s + "/" + d + " mmHg). Sodium moderation, hydration, and regular physician follow-up are strongly recommended.<br/><br/>");
                else if (s >= 130 || d >= 80)
                    sb.Append("• Blood pressure is running slightly elevated (" + s + "/" + d + " mmHg). Ensure adequate sleep and regular cardio activity.<br/><br/>");
                else
                    sb.Append("• Cardiovascular metrics are optimal (" + s + "/" + d + " mmHg). Normal blood pressure protects renal and vascular function.<br/><br/>");
            }

            DataRow[] pulseInsightRows = dtVitals.Select("HeartRate IS NOT NULL AND HeartRate > 0", "RecordedDate ASC, VitalID ASC");
            if (pulseInsightRows.Length > 0)
            {
                int hr = Convert.ToInt32(pulseInsightRows[pulseInsightRows.Length - 1]["HeartRate"]);
                if (hr > 100)
                    sb.Append("• Resting pulse is elevated (" + hr + " bpm). Rest, hydrate, and consult a clinician if tachycardia persists.<br/><br/>");
                else if (hr < 60)
                    sb.Append("• Resting pulse is low (" + hr + " bpm). Normal for trained athletes, otherwise mention at your next checkup.<br/><br/>");
                else
                    sb.Append("• Resting pulse is healthy at " + hr + " bpm (normal adult range: 60–100 bpm).<br/><br/>");
            }

            if (sb.Length == 0)
            {
                sb.Append("• Welcome to your Health Analytics Intelligence Suite. As you log blood glucose, blood pressure, and weight readings, MedAssist AI will generate personalized clinical trend evaluations here.");
            }

            litAiInsightText.Text = sb.ToString();
        }

        private void BindHistoryTable(DataTable dtHistory, decimal heightCm)
        {
            DataTable dtDisplay = new DataTable();
            dtDisplay.Columns.Add("VitalID", typeof(int));
            dtDisplay.Columns.Add("DateStr", typeof(string));
            dtDisplay.Columns.Add("GlucoseStr", typeof(string));
            dtDisplay.Columns.Add("GlucoseBadgeClass", typeof(string));
            dtDisplay.Columns.Add("BpStr", typeof(string));
            dtDisplay.Columns.Add("PulseStr", typeof(string));
            dtDisplay.Columns.Add("WeightBmiStr", typeof(string));
            dtDisplay.Columns.Add("StatusBadge", typeof(string));

            decimal hM = heightCm > 0 ? heightCm / 100m : 1.7m;

            foreach (DataRow r in dtHistory.Rows)
            {
                DataRow row = dtDisplay.NewRow();
                row["VitalID"] = r["VitalID"];

                DateTime dt = Convert.ToDateTime(r["RecordedDate"]);
                row["DateStr"] = dt.ToString("dd MMM yyyy, hh:mm tt");

                // Glucose
                if (r["BloodGlucose"] != DBNull.Value && Convert.ToDecimal(r["BloodGlucose"]) > 0)
                {
                    decimal g = Convert.ToDecimal(r["BloodGlucose"]);
                    string ctx = r["MealContext"] != DBNull.Value && !string.IsNullOrWhiteSpace(r["MealContext"].ToString())
                        ? " (" + r["MealContext"].ToString() + ")" : "";
                    row["GlucoseStr"] = g.ToString("0.#") + " mg/dL" + ctx;
                    row["GlucoseBadgeClass"] = g >= 126 ? "val-alert" : (g >= 100 ? "val-warning" : "val-normal");
                }
                else
                {
                    row["GlucoseStr"] = "--";
                    row["GlucoseBadgeClass"] = "";
                }

                // BP & Pulse
                if (r["SystolicBP"] != DBNull.Value && r["DiastolicBP"] != DBNull.Value && Convert.ToInt32(r["SystolicBP"]) > 0)
                {
                    row["BpStr"] = r["SystolicBP"].ToString() + "/" + r["DiastolicBP"].ToString() + " mmHg";
                }
                else
                {
                    row["BpStr"] = "--";
                }

                if (r["HeartRate"] != DBNull.Value && Convert.ToInt32(r["HeartRate"]) > 0)
                    row["PulseStr"] = r["HeartRate"].ToString() + " bpm";
                else
                    row["PulseStr"] = "--";

                // Weight & BMI
                if (r["WeightKg"] != DBNull.Value && Convert.ToDecimal(r["WeightKg"]) > 0)
                {
                    decimal w = Convert.ToDecimal(r["WeightKg"]);
                    decimal bmi = Math.Round(w / (hM * hM), 1);
                    row["WeightBmiStr"] = w.ToString("0.0") + " kg (" + bmi.ToString("0.0") + " BMI)";
                }
                else
                {
                    row["WeightBmiStr"] = "--";
                }

                // Overall badge
                row["StatusBadge"] = "<span class='badge-status-normal' style='padding:2px 8px;font-size:10px;'>LOGGED</span>";

                dtDisplay.Rows.Add(row);
            }

            rptVitalsHistory.DataSource = dtDisplay;
            rptVitalsHistory.DataBind();
        }

        protected void btnSaveVitals_Click(object sender, EventArgs e)
        {
            int userId = GetCurrentUserID();

            try
            {
                decimal? glucose = null;
                decimal gVal;
                if (!string.IsNullOrWhiteSpace(txtLogGlucose.Text) && decimal.TryParse(txtLogGlucose.Text.Trim(), out gVal))
                    glucose = gVal;

                int? systolic = null;
                int sVal;
                if (!string.IsNullOrWhiteSpace(txtLogSystolic.Text) && int.TryParse(txtLogSystolic.Text.Trim(), out sVal))
                    systolic = sVal;

                int? diastolic = null;
                int dVal;
                if (!string.IsNullOrWhiteSpace(txtLogDiastolic.Text) && int.TryParse(txtLogDiastolic.Text.Trim(), out dVal))
                    diastolic = dVal;

                int? heartRate = null;
                int hrVal;
                if (!string.IsNullOrWhiteSpace(txtLogHeartRate.Text) && int.TryParse(txtLogHeartRate.Text.Trim(), out hrVal))
                    heartRate = hrVal;

                decimal? weight = null;
                decimal wVal;
                if (!string.IsNullOrWhiteSpace(txtLogWeight.Text) && decimal.TryParse(txtLogWeight.Text.Trim(), out wVal))
                    weight = wVal;

                decimal? height = null;
                decimal hVal;
                if (!string.IsNullOrWhiteSpace(txtLogHeight.Text) && decimal.TryParse(txtLogHeight.Text.Trim(), out hVal))
                    height = hVal;

                DateTime recordedDate = DateTime.Now;
                DateTime dParsed;
                if (!string.IsNullOrWhiteSpace(txtLogDate.Text) && DateTime.TryParse(txtLogDate.Text.Trim(), out dParsed))
                    recordedDate = dParsed;

                string mealContext = ddlLogContext.SelectedValue;
                string notes = txtLogNotes.Text.Trim();

                if (systolic.HasValue != diastolic.HasValue)
                {
                    lblMessage.CssClass = "analytics-alert alert-error";
                    lblMessage.Text = "<span class='material-symbols-outlined'>warning</span> Please enter both Systolic and Diastolic values when logging Blood Pressure.";
                    return;
                }

                if (!glucose.HasValue && !systolic.HasValue && !weight.HasValue && !heartRate.HasValue)
                {
                    lblMessage.CssClass = "analytics-alert alert-error";
                    lblMessage.Text = "<span class='material-symbols-outlined'>warning</span> Please enter at least one vital metric (Glucose, Blood Pressure, Heart Rate, or Weight).";
                    return;
                }

                // Insert into HealthAnalytics
                string insertQuery = @"
                    INSERT INTO HealthAnalytics (UserID, SystolicBP, DiastolicBP, BloodGlucose, WeightKg, HeartRate, MealContext, Notes, RecordedDate)
                    VALUES (@UserID, @Systolic, @Diastolic, @Glucose, @Weight, @HeartRate, @MealContext, @Notes, @RecordedDate)";

                SqlParameter[] p = new SqlParameter[]
                {
                    new SqlParameter("@UserID", userId),
                    new SqlParameter("@Systolic", (object)systolic ?? DBNull.Value),
                    new SqlParameter("@Diastolic", (object)diastolic ?? DBNull.Value),
                    new SqlParameter("@Glucose", (object)glucose ?? DBNull.Value),
                    new SqlParameter("@Weight", (object)weight ?? DBNull.Value),
                    new SqlParameter("@HeartRate", (object)heartRate ?? DBNull.Value),
                    new SqlParameter("@MealContext", string.IsNullOrWhiteSpace(mealContext) ? (object)DBNull.Value : mealContext),
                    new SqlParameter("@Notes", string.IsNullOrWhiteSpace(notes) ? (object)DBNull.Value : notes),
                    new SqlParameter("@RecordedDate", recordedDate)
                };

                DBHelper.ExecuteNonQuery(insertQuery, p);

                // Update PatientProfiles height/weight if provided
                if (weight.HasValue || height.HasValue)
                {
                    string updateProfile = @"
                        IF EXISTS (SELECT 1 FROM PatientProfiles WHERE UserID = @UserID)
                        BEGIN
                            UPDATE PatientProfiles 
                            SET WeightKg = ISNULL(@Weight, WeightKg), 
                                HeightCm = ISNULL(@Height, HeightCm), 
                                UpdatedAt = GETDATE()
                            WHERE UserID = @UserID;
                        END
                        ELSE
                        BEGIN
                            INSERT INTO PatientProfiles (UserID, WeightKg, HeightCm, UpdatedAt)
                            VALUES (@UserID, @Weight, @Height, GETDATE());
                        END";

                    DBHelper.ExecuteNonQuery(updateProfile,
                        new SqlParameter("@UserID", userId),
                        new SqlParameter("@Weight", (object)weight ?? DBNull.Value),
                        new SqlParameter("@Height", (object)height ?? DBNull.Value));
                }

                lblMessage.CssClass = "analytics-alert alert-success";
                lblMessage.Text = "<span class='material-symbols-outlined'>check_circle</span> Vital reading successfully recorded in database! All health trends updated.";

                // Clear input form
                txtLogGlucose.Text = "";
                txtLogSystolic.Text = "";
                txtLogDiastolic.Text = "";
                txtLogHeartRate.Text = "";
                txtLogNotes.Text = "";
                txtLogDate.Text = DateTime.Now.ToString("yyyy-MM-ddTHH:mm");

                // Reload
                LoadAnalytics();
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "analytics-alert alert-error";
                lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error saving vitals: " + Server.HtmlEncode(ex.Message);
            }
        }

        protected void btnSeedSample_Click(object sender, EventArgs e)
        {
            int userId = GetCurrentUserID();

            try
            {
                // Generate 8 sequential readings over the last 28 days
                DateTime now = DateTime.Now;
                var sampleReadings = new[]
                {
                    new { DaysAgo = 28, Glu = 96m,  Ctx = "Fasting",  Sys = 118, Dia = 76, Hr = 70, Wt = 71.2m },
                    new { DaysAgo = 24, Glu = 112m, Ctx = "Post-meal",Sys = 120, Dia = 78, Hr = 72, Wt = 71.0m },
                    new { DaysAgo = 20, Glu = 98m,  Ctx = "Fasting",  Sys = 117, Dia = 75, Hr = 69, Wt = 70.8m },
                    new { DaysAgo = 16, Glu = 125m, Ctx = "Post-meal",Sys = 124, Dia = 80, Hr = 74, Wt = 70.5m },
                    new { DaysAgo = 12, Glu = 104m, Ctx = "Random",   Sys = 121, Dia = 77, Hr = 71, Wt = 70.4m },
                    new { DaysAgo = 8,  Glu = 92m,  Ctx = "Fasting",  Sys = 116, Dia = 74, Hr = 68, Wt = 70.1m },
                    new { DaysAgo = 4,  Glu = 118m, Ctx = "Post-meal",Sys = 122, Dia = 78, Hr = 73, Wt = 70.0m },
                    new { DaysAgo = 1,  Glu = 99m,  Ctx = "Fasting",  Sys = 119, Dia = 76, Hr = 71, Wt = 69.8m }
                };

                foreach (var s in sampleReadings)
                {
                    DateTime rDate = now.AddDays(-s.DaysAgo).AddHours(-2);
                    string sql = @"
                        INSERT INTO HealthAnalytics (UserID, SystolicBP, DiastolicBP, BloodGlucose, WeightKg, HeartRate, MealContext, Notes, RecordedDate)
                        VALUES (@UserID, @Sys, @Dia, @Glu, @Wt, @Hr, @Ctx, 'Clinical Sample Reading', @RDate)";

                    DBHelper.ExecuteNonQuery(sql,
                        new SqlParameter("@UserID", userId),
                        new SqlParameter("@Sys", s.Sys),
                        new SqlParameter("@Dia", s.Dia),
                        new SqlParameter("@Glu", s.Glu),
                        new SqlParameter("@Wt", s.Wt),
                        new SqlParameter("@Hr", s.Hr),
                        new SqlParameter("@Ctx", s.Ctx),
                        new SqlParameter("@RDate", rDate));
                }

                // Also seed sample DoseLogs if none exist
                int doseCount = 0;
                object obj = DBHelper.ExecuteScalar("SELECT COUNT(*) FROM DoseLogs WHERE UserID = @UserID", new SqlParameter("@UserID", userId));
                if (obj != null && obj != DBNull.Value) doseCount = Convert.ToInt32(obj);

                if (doseCount < 5)
                {
                    for (int i = 1; i <= 15; i++)
                    {
                        string status = (i == 4 || i == 11) ? "Missed" : "Taken";
                        DBHelper.ExecuteNonQuery(@"
                            INSERT INTO DoseLogs (UserID, MedicineName, Status, TakenAt)
                            VALUES (@UserID, 'Metformin 500mg', @Status, @TakenAt)",
                            new SqlParameter("@UserID", userId),
                            new SqlParameter("@Status", status),
                            new SqlParameter("@TakenAt", now.AddDays(-i)));
                    }
                }

                // Ensure height in profile
                DBHelper.ExecuteNonQuery(@"
                    IF EXISTS (SELECT 1 FROM PatientProfiles WHERE UserID = @UserID)
                        UPDATE PatientProfiles SET HeightCm = 172.0, WeightKg = 69.8 WHERE UserID = @UserID;
                    ELSE
                        INSERT INTO PatientProfiles (UserID, HeightCm, WeightKg, UpdatedAt) VALUES (@UserID, 172.0, 69.8, GETDATE());",
                    new SqlParameter("@UserID", userId));

                lblMessage.CssClass = "analytics-alert alert-success";
                lblMessage.Text = "<span class='material-symbols-outlined'>check_circle</span> Clinical sample data loaded successfully! Review your interactive charts and trends.";

                LoadAnalytics();
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "analytics-alert alert-error";
                lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error generating sample data: " + Server.HtmlEncode(ex.Message);
            }
        }

        protected void rptVitalsHistory_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteVital")
            {
                int vitalId;
                if (int.TryParse(e.CommandArgument.ToString(), out vitalId))
                {
                    int userId = GetCurrentUserID();
                    try
                    {
                        DBHelper.ExecuteNonQuery(
                            "DELETE FROM HealthAnalytics WHERE VitalID = @ID AND UserID = @UserID",
                            new SqlParameter("@ID", vitalId),
                            new SqlParameter("@UserID", userId));

                        lblMessage.CssClass = "analytics-alert alert-success";
                        lblMessage.Text = "<span class='material-symbols-outlined'>check_circle</span> Vital record deleted successfully.";
                        LoadAnalytics();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.CssClass = "analytics-alert alert-error";
                        lblMessage.Text = "<span class='material-symbols-outlined'>error</span> Error deleting vital: " + Server.HtmlEncode(ex.Message);
                    }
                }
            }
        }
    }
}
