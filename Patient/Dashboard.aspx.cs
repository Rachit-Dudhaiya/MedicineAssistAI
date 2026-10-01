using System;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    // Inheriting from BasePage ensures the user is logged in
    public partial class Dashboard : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Pull Name from Session set during Login
                if (Session["UserName"] != null)
                {
                    lblUserName.Text = Session["UserName"].ToString();
                }
            }
        }
    }
}
