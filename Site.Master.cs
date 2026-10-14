using System;
using System.IO;
using System.Web.UI;

namespace MedicineAssistAI
{
    public partial class Site : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        public bool IsPatientPage()
        {
            string path = Request.Url.AbsolutePath;
            return path.IndexOf("/Patient/", StringComparison.OrdinalIgnoreCase) >= 0;
        }

        public string GetActiveClass(string pageName)
        {
            string currentPath = Request.Url.AbsolutePath;
            string currentPage = Path.GetFileName(currentPath);

            if (string.Equals(currentPage, pageName, StringComparison.OrdinalIgnoreCase))
            {
                return "active";
            }

            if ((string.IsNullOrEmpty(currentPage) || string.Equals(currentPage, "default.aspx", StringComparison.OrdinalIgnoreCase)) && 
                string.Equals(pageName, "Home.aspx", StringComparison.OrdinalIgnoreCase))
            {
                return "active";
            }

            return string.Empty;
        }

        public string GetSidebarActiveClass(string pageName)
        {
            string currentPath = Request.Url.AbsolutePath;
            string currentPage = Path.GetFileName(currentPath);

            if (string.Equals(currentPage, pageName, StringComparison.OrdinalIgnoreCase))
            {
                return "active";
            }

            return string.Empty;
        }

        public string GetUserName()
        {
            if (Session["UserName"] != null && !string.IsNullOrWhiteSpace(Session["UserName"].ToString()))
            {
                return Session["UserName"].ToString();
            }
            return "Rachit";
        }
    }
}

