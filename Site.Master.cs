using System;

namespace MedicineAssistAI
{
    public partial class SiteMaster : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Basic logic: Hide Sign In / Sign Up if the user is already logged in
            if (Session["UserID"] != null)
            {
                navSignIn.Visible = false;
                navSignUp.Visible = false;
            }
        }
    }
}
