using System;

namespace MedicineAssistAI.Helpers
{
    public class AdminBasePage : BasePage
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e); // Syncs latest Role from database automatically

            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Guest/SignIn.aspx");
                return;
            }

            string role = Session["Role"] != null ? Session["Role"].ToString().Trim() : string.Empty;

            // If user's role in database is no longer Admin, direct them to Patient dashboard
            if (!string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase) &&
                !string.Equals(role, "Administrator", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Patient/Dashboard.aspx");
                return;
            }
        }
    }
}
