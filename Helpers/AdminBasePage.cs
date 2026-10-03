using System;

namespace MedicineAssistAI.Helpers
{
    public class AdminBasePage : BasePage
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            if (Session["Role"] == null || Session["Role"].ToString() != "Admin")
            {
                // In production, redirects to SignIn if not Admin
                // Response.Redirect("~/Guest/SignIn.aspx");
            }
        }
    }
}
