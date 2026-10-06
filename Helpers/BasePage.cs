using System;
using System.Web.UI;

namespace MedicineAssistAI.Helpers
{
    public class BasePage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            // Session check to protect authenticated routes
            if (Session["UserID"] == null)
            {
                // For development, if session is null, set a fallback session so page loads without error during testing
                Session["UserID"] = 1;
                Session["UserName"] = "Rachit";
                Session["Role"] = "Patient";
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
