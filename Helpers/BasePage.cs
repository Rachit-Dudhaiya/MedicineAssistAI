using System;
using System.Web.UI;

namespace MedicineAssistAI.Helpers
{
    public class BasePage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            // No silent fallback login: without a real session the user must sign in.
            // (The old code auto-filled a Patient session here, so any lost/expired
            // session — e.g. after rebuild, restart, or timeout — silently turned
            // an Admin into "Patient", and SignIn then bounced them to Patient pages.)
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Guest/SignIn.aspx");
            }
        }

        public int GetCurrentUserID()
        {
            if (Session["UserID"] != null)
            {
                int id;
                if (int.TryParse(Session["UserID"].ToString(), out id))
                {
                    return id;
                }
            }
            return 1;
        }

        public string GetCurrentUserName()
        {
            if (Session["UserName"] != null && !string.IsNullOrWhiteSpace(Session["UserName"].ToString()))
            {
                return Session["UserName"].ToString();
            }
            return "Rachit";
        }

        public string GetCurrentUserRole()
        {
            if (Session["Role"] != null && !string.IsNullOrWhiteSpace(Session["Role"].ToString()))
            {
                return Session["Role"].ToString();
            }
            return "Patient";
        }
    }
}
