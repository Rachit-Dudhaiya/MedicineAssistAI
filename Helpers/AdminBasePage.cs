using System;

namespace MedicineAssistAI.Helpers
{
    public class AdminBasePage : BasePage
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            string role = Session["Role"] != null ? Session["Role"].ToString().Trim() : string.Empty;

            if (Session["UserID"] == null || !string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("~/Guest/SignIn.aspx");
            }
        }
    }
}
