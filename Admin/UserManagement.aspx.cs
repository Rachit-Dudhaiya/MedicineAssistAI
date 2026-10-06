using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI.WebControls;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Admin
{
    public partial class UserManagement : AdminBasePage
    {
        // Internal User DTO for page display & state management
        [Serializable]
        public class UserItem
        {
            public int UserID { get; set; }
            public string Name { get; set; }
            public string Email { get; set; }
            public string Role { get; set; }
            public string JoinedDate { get; set; }
            public string Status { get; set; }
            public string Verification { get; set; }
            public string Initials
            {
                get
                {
                    if (string.IsNullOrEmpty(Name)) return "U";
                    var parts = Name.Trim().Split(' ');
                    if (parts.Length >= 2)
                        return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                    return Name.Substring(0, Math.Min(2, Name.Length)).ToUpper();
                }
            }
        }

        private List<UserItem> UserList
        {
            get
            {
                if (ViewState["UserList"] == null)
                {
                    // Initial seed data matching source image design: User Manage.png
                    var defaultList = new List<UserItem>
                    {
                        new UserItem { UserID = 1, Name = "Rachit", Email = "rachit@gmail.com", Role = "DOCTOR", JoinedDate = "Oct 12, 2023", Status = "Active", Verification = "Verified" },
                        new UserItem { UserID = 2, Name = "Kanhai", Email = "kanhai@gmail.com", Role = "PATIENT", JoinedDate = "Nov 04, 2023", Status = "Pending", Verification = "Pending" },
                        new UserItem { UserID = 3, Name = "yash", Email = "yash@gmail.com", Role = "DOCTOR", JoinedDate = "Sept 28, 2023", Status = "Active", Verification = "Verified" },
                        new UserItem { UserID = 4, Name = "Rajibul", Email = "Rajibul@gmail.com", Role = "PATIENT", JoinedDate = "Nov 15, 2023", Status = "Suspended", Verification = "Revoked" }
                    };
                    ViewState["UserList"] = defaultList;
                }
                return (List<UserItem>)ViewState["UserList"];
            }
            set
            {
                ViewState["UserList"] = value;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindUserGrid();
            }
        }

        private void BindUserGrid()
        {
            var list = UserList.AsEnumerable();

            // Filter by Role
            string selectedRole = ddlRoleFilter.SelectedValue;
            if (!string.IsNullOrEmpty(selectedRole))
            {
                list = list.Where(u => u.Role.Equals(selectedRole, StringComparison.OrdinalIgnoreCase));
            }

            // Filter by Status
            string selectedStatus = ddlStatusFilter.SelectedValue;
            if (!string.IsNullOrEmpty(selectedStatus))
            {
                list = list.Where(u => u.Status.Equals(selectedStatus, StringComparison.OrdinalIgnoreCase));
            }

            // Filter by Verification
            string selectedVerify = ddlVerificationFilter.SelectedValue;
            if (!string.IsNullOrEmpty(selectedVerify))
            {
                list = list.Where(u => u.Verification.Equals(selectedVerify, StringComparison.OrdinalIgnoreCase));
            }

            var filteredList = list.ToList();
            rptUsers.DataSource = filteredList;
            rptUsers.DataBind();

            lblCurrentCount.Text = filteredList.Count.ToString();
            lblTotalCount.Text = "1,284";
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            BindUserGrid();
        }

        protected void btnOpenCreateModal_Click(object sender, EventArgs e)
        {
            txtNewName.Text = "";
            txtNewEmail.Text = "";
            ddlNewRole.SelectedValue = "";
            pnlCreateUserModal.Visible = true;
        }

        protected void btnCloseModal_Click(object sender, EventArgs e)
        {
            pnlCreateUserModal.Visible = false;
        }

        protected void btnSaveUser_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                var list = UserList;
                int newId = list.Count > 0 ? list.Max(u => u.UserID) + 1 : 1;

                list.Insert(0, new UserItem
                {
                    UserID = newId,
                    Name = txtNewName.Text.Trim(),
                    Email = txtNewEmail.Text.Trim(),
                    Role = ddlNewRole.SelectedValue,
                    JoinedDate = DateTime.Now.ToString("MMM dd, yyyy"),
                    Status = "Active",
                    Verification = "Pending"
                });

                UserList = list;
                pnlCreateUserModal.Visible = false;

                lblMessage.Text = "✓ New user <strong>" + Server.HtmlEncode(txtNewName.Text) + "</strong> created successfully.";
                lblMessage.CssClass = "alert-success";
                lblMessage.Visible = true;

                BindUserGrid();
            }
        }

        protected void rptUsers_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int userId = Convert.ToInt32(e.CommandArgument);
            var list = UserList;
            var user = list.FirstOrDefault(u => u.UserID == userId);

            if (user != null)
            {
                if (e.CommandName == "ToggleStatus")
                {
                    if (user.Status == "Active") user.Status = "Suspended";
                    else if (user.Status == "Suspended") user.Status = "Pending";
                    else user.Status = "Active";

                    lblMessage.Text = "✓ User <strong>" + Server.HtmlEncode(user.Name) + "</strong> status updated to " + user.Status + ".";
                    lblMessage.CssClass = "alert-info";
                    lblMessage.Visible = true;
                }
                else if (e.CommandName == "DeleteUser")
                {
                    list.Remove(user);
                    lblMessage.Text = "✓ User <strong>" + Server.HtmlEncode(user.Name) + "</strong> deleted successfully.";
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }

                UserList = list;
                BindUserGrid();
            }
        }

        protected void btnExport_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "✓ User dataset exported successfully.";
            lblMessage.CssClass = "alert-success";
            lblMessage.Visible = true;
        }

        protected void btnViewQueue_Click(object sender, EventArgs e)
        {
            lblMessage.Text = "ℹ Opening verification queue...";
            lblMessage.CssClass = "alert-info";
            lblMessage.Visible = true;
        }

        // UI Styling Helper Methods
        public string GetRoleBadgeClass(string role)
        {
            switch (role.ToUpper())
            {
                case "DOCTOR": return "badge-doctor";
                case "PATIENT": return "badge-patient";
                case "ADMIN": return "badge-admin";
                default: return "badge-patient";
            }
        }

        public string GetStatusDotClass(string status)
        {
            switch (status.ToLower())
            {
                case "active": return "dot-active";
                case "pending": return "dot-pending";
                case "suspended": return "dot-suspended";
                default: return "dot-pending";
            }
        }

        public string GetVerifyBadgeClass(string verification)
        {
            switch (verification.ToLower())
            {
                case "verified": return "verify-verified";
                case "pending": return "verify-pending";
                case "revoked": return "verify-revoked";
                default: return "verify-pending";
            }
        }
    }
}
