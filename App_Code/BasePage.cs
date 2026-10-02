using System;

namespace MedicineAssistAI.Helpers
{
    /// <summary>
    /// Base class for all authenticated pages (Patient module).
    /// Inherits from Page and checks the Session on initialization.
    /// </summary>
    public class BasePage : System.Web.UI.Page
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);
            
            // 1. Session check to protect the route
            if (Session["UserID"] == null)
            {
                // Redirect unauthenticated users to the Sign In page
                Response.Redirect("~/Guest/SignIn.aspx");
            }
            
            // Note: If you want to strictly restrict Admin vs Patient in the future, 
            // you can check Session["Role"] here as well.
        }
    }
}
