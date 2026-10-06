using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.WebControls;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Admin
{
    public partial class ContactManagement : AdminBasePage
    {
        [Serializable]
        public class ContactItem
        {
            public int ContactID { get; set; }
            public string Name { get; set; }
            public string Role { get; set; }
            public string Institution { get; set; }
            public string Email { get; set; }
            public string Subject { get; set; }
            public string Status { get; set; }
            public string Initials
            {
                get
                {
                    if (string.IsNullOrEmpty(Name)) return "C";
                    var parts = Name.Trim().Split(' ');
                    if (parts.Length >= 2)
                        return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                    return Name.Substring(0, Math.Min(2, Name.Length)).ToUpper();
                }
            }
        }

        private List<ContactItem> ContactList
        {
            get
            {
                if (ViewState["ContactList"] == null)
                {
                    var defaultList = new List<ContactItem>
                    {
                        new ContactItem { ContactID = 1, Name = "Shreya", Role = "Clinician", Institution = "CityGeneral Hospital", Email = "shreya@gmail.com", Subject = "System Navigation", Status = "Active" },
                        new ContactItem { ContactID = 2, Name = "Mayur", Role = "Administrator", Institution = "Mercy Medical Center", Email = "mreyes@gmail.com", Subject = "System", Status = "Pending" },
                        new ContactItem { ContactID = 3, Name = "Rachit", Role = "Clinician", Institution = "Valley Health Clinic", Email = "rachit@gmail.com", Subject = "System", Status = "Active" }
                    };
                    ViewState["ContactList"] = defaultList;
                }
                return (List<ContactItem>)ViewState["ContactList"];
            }
            set
            {
                ViewState["ContactList"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindContactGrid();
            }
        }

        private void BindContactGrid()
        {
            var list = ContactList.AsEnumerable();

            // Filter Role
            string role = ddlRoleFilter.SelectedValue;
            if (!string.IsNullOrEmpty(role))
            {
                list = list.Where(c => c.Role.Equals(role, StringComparison.OrdinalIgnoreCase));
            }

            // Filter Institution
            string inst = ddlInstitutionFilter.SelectedValue;
            if (!string.IsNullOrEmpty(inst))
            {
                list = list.Where(c => c.Institution.Equals(inst, StringComparison.OrdinalIgnoreCase));
            }

            // Filter Status
            string status = ddlStatusFilter.SelectedValue;
            if (!string.IsNullOrEmpty(status))
            {
                list = list.Where(c => c.Status.Equals(status, StringComparison.OrdinalIgnoreCase));
            }

            // Filter Search Text
            string search = txtSearch.Text.Trim();
            if (!string.IsNullOrEmpty(search))
            {
                list = list.Where(c => c.Name.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0 ||
                                       c.Email.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0 ||
                                       c.Institution.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0);
            }

            var filteredList = list.ToList();
            rptContacts.DataSource = filteredList;
            rptContacts.DataBind();

            lblCurrentCount.Text = filteredList.Count.ToString();
            lblTotalCount.Text = "124";
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            BindContactGrid();
        }

        protected void rptContacts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int contactId = Convert.ToInt32(e.CommandArgument);
            var list = ContactList;
            var contact = list.FirstOrDefault(c => c.ContactID == contactId);

            if (contact != null)
            {
                if (e.CommandName == "EditContact")
                {
                    lblMessage.Text = "ℹ Editing contact: <strong>" + Server.HtmlEncode(contact.Name) + "</strong> (" + contact.Institution + ").";
                    lblMessage.CssClass = "alert-info";
                    lblMessage.Visible = true;
                }
                else if (e.CommandName == "DeleteContact")
                {
                    list.Remove(contact);
                    ContactList = list;
                    lblMessage.Text = "✓ Contact <strong>" + Server.HtmlEncode(contact.Name) + "</strong> deleted successfully.";
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                    BindContactGrid();
                }
            }
        }

        protected void btnViewAllPending_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "ℹ Opening all pending network actions queue...";
            lblMessage.CssClass = "alert-info";
            lblMessage.Visible = true;
        }

        public string GetStatusClass(string status)
        {
            switch (status.ToLower())
            {
                case "active": return "status-active";
                case "pending": return "status-pending";
                default: return "status-pending";
            }
        }
    }
}
