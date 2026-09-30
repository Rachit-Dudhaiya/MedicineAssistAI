using System;
using System.Web.UI;

namespace MedicineAssistAI.Helpers
{
    public class BasePage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);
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
            if (Session["UserName"] != null)
            {
                return Session["UserName"].ToString();
            }
            return "Admin User";
        }

        public string GetCurrentUserRole()
        {
            if (Session["Role"] != null)
            {
                return Session["Role"].ToString();
            }
            return "Admin";
        }
    }

    public class AdminBasePage : BasePage
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);
        }
    }
}
