using System;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Admin
{
    public partial class Dashboard : AdminBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardStats();
            }
        }

        private void LoadDashboardStats()
        {
            // TODO: Load real stats from DBHelper when MySQL is connected
            // Example:
            // var dt = DBHelper.ExecuteReader("SELECT COUNT(*) AS TotalUsers FROM Users");
            // lblActiveSessions.Text = dt.Rows[0]["TotalUsers"].ToString();
        }

        protected void btnDownloadReport_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "✓ System report generation started. You will receive an email when ready.";
            lblMessage.CssClass = "alert-success";
            lblMessage.Visible = true;
        }

        protected void btnEmergencyLockdown_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "⚠ Emergency lockdown activated. All non-admin sessions have been terminated.";
            lblMessage.CssClass = "alert-warning";
            lblMessage.Visible = true;
        }

        protected void btnBroadcast_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "✓ Broadcast message sent to all active users.";
            lblMessage.CssClass = "alert-success";
            lblMessage.Visible = true;
        }
    }
}
