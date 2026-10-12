using System;
using System.Web.UI;

namespace MedicineAssistAI.Guest
{
    public partial class Logout : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Clear all user session variables
            Session.Clear();
            Session.Abandon();
            Session.RemoveAll();

            // Clear ASP.NET Session Cookie
            if (Request.Cookies["ASP.NET_SessionId"] != null)
            {
                Response.Cookies["ASP.NET_SessionId"].Value = string.Empty;
                Response.Cookies["ASP.NET_SessionId"].Expires = DateTime.Now.AddDays(-1);
            }

            // Redirect to Sign In (Login) page
            Response.Redirect("~/Guest/SignIn.aspx", true);
        }
    }
}
