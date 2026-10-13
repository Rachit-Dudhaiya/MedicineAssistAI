using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI.WebControls;
using MedicineAssistAI.Data;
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
                    if (parts.Length >= 2 && parts[0].Length > 0 && parts[1].Length > 0)
                        return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                    return Name.Substring(0, Math.Min(2, Name.Length)).ToUpper();
                }
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindContactGrid();
            }
        }

        private List<ContactItem> FetchContactsFromDatabase()
        {
            var list = new List<ContactItem>();
            try
            {
                string query = "SELECT InquiryID AS ContactID, Name, Email, PhoneNumber, Subject, Message, Status, CreatedAt FROM ContactInquiries ORDER BY InquiryID DESC";
                DataTable dt = DBHelper.ExecuteReader(query, null);

                foreach (DataRow row in dt.Rows)
                {
                    string name = row["Name"] != DBNull.Value ? row["Name"].ToString().Trim() : "";
                    string email = row["Email"] != DBNull.Value ? row["Email"].ToString().Trim() : "";
                    string subject = row["Subject"] != DBNull.Value ? row["Subject"].ToString().Trim() : "General";
                    string status = row["Status"] != DBNull.Value ? row["Status"].ToString().Trim() : "Pending";

                    // Determine Role/Institution from subject or message if available
                    string role = "Clinician";
                    string inst = "Medical Network";
                    if (email.Contains("admin") || subject.ToLower().Contains("admin") || subject.ToLower().Contains("access"))
                    {
                        role = "Administrator";
                        inst = "Mercy Medical Center";
                    }
                    else if (subject.ToLower().Contains("system") || subject.ToLower().Contains("navigation"))
                    {
                        role = "Clinician";
                        inst = "CityGeneral Hospital";
                    }
                    else
                    {
                        role = "Patient/Partner";
                        inst = "Valley Health Clinic";
                    }

                    list.Add(new ContactItem
                    {
                        ContactID = Convert.ToInt32(row["ContactID"]),
                        Name = name,
                        Role = role,
                        Institution = inst,
                        Email = email,
                        Subject = subject,
                        Status = status
                    });
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Database Warning: " + Server.HtmlEncode(ex.Message);
                lblMessage.CssClass = "alert-warning";
                lblMessage.Visible = true;
            }

            return list;
        }

        private void BindContactGrid()
        {
            var allContacts = FetchContactsFromDatabase();
            var list = allContacts.AsEnumerable();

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
                                       c.Institution.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0 ||
                                       c.Subject.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0);
            }

            var filteredList = list.ToList();
            rptContacts.DataSource = filteredList;
            rptContacts.DataBind();

            lblCurrentCount.Text = filteredList.Count.ToString();
            lblTotalCount.Text = allContacts.Count.ToString();
        }

        protected void Filter_Changed(object sender, EventArgs e)
        {
            BindContactGrid();
        }

        protected void rptContacts_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            int contactId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "EditContact")
            {
                try
                {
                    // Toggle / cycle status in database: Pending -> Active -> Resolved -> Pending
                    string checkQuery = "SELECT Status FROM ContactInquiries WHERE InquiryID = @Id";
                    SqlParameter[] checkParams = new SqlParameter[] { new SqlParameter("@Id", contactId) };
                    object curStatusObj = DBHelper.ExecuteScalar(checkQuery, checkParams);
                    string curStatus = curStatusObj != null ? curStatusObj.ToString() : "Pending";

                    string nextStatus = "Active";
                    if (curStatus.Equals("Pending", StringComparison.OrdinalIgnoreCase)) nextStatus = "Active";
                    else if (curStatus.Equals("Active", StringComparison.OrdinalIgnoreCase)) nextStatus = "Resolved";
                    else nextStatus = "Pending";

                    string updateQuery = "UPDATE ContactInquiries SET Status = @Status WHERE InquiryID = @Id";
                    SqlParameter[] updateParams = new SqlParameter[]
                    {
                        new SqlParameter("@Status", nextStatus),
                        new SqlParameter("@Id", contactId)
                    };

                    int rows = DBHelper.ExecuteNonQuery(updateQuery, updateParams);
                    if (rows > 0)
                    {
                        lblMessage.Text = "Contact inquiry #" + contactId + " status updated to <strong>" + nextStatus + "</strong> in database.";
                        lblMessage.CssClass = "alert-info";
                        lblMessage.Visible = true;
                        BindContactGrid();
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + Server.HtmlEncode(ex.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
            }
            else if (e.CommandName == "DeleteContact")
            {
                try
                {
                    string deleteQuery = "DELETE FROM ContactInquiries WHERE InquiryID = @Id";
                    SqlParameter[] deleteParams = new SqlParameter[] { new SqlParameter("@Id", contactId) };

                    int rows = DBHelper.ExecuteNonQuery(deleteQuery, deleteParams);
                    if (rows > 0)
                    {
                        lblMessage.Text = "Contact inquiry #" + contactId + " permanently deleted from database.";
                        lblMessage.CssClass = "alert-warning";
                        lblMessage.Visible = true;
                        BindContactGrid();
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "Database Error: " + Server.HtmlEncode(ex.Message);
                    lblMessage.CssClass = "alert-warning";
                    lblMessage.Visible = true;
                }
            }
        }

        protected void btnViewAllPending_Click(object sender, EventArgs e)
        {
            ddlStatusFilter.SelectedValue = "Pending";
            BindContactGrid();
            lblMessage.Text = "Filtered to all pending contact inquiries.";
            lblMessage.CssClass = "alert-info";
            lblMessage.Visible = true;
        }

        public string GetStatusClass(string status)
        {
            switch (status.ToLower())
            {
                case "active": return "status-active";
                case "pending": return "status-pending";
                case "resolved": return "status-active";
                default: return "status-pending";
            }
        }
    }
}
