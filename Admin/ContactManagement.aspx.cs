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
            public string Email { get; set; }
            public string Subject { get; set; }
            public string Message { get; set; }
            public string MessageShort { get; set; }
            public string MetaLine { get; set; }
            public string Status { get; set; }
            public DateTime CreatedAt { get; set; }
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
                PopulateSubjectFilter();
                BindContactGrid();
            }
        }

        private void PopulateSubjectFilter()
        {
            try
            {
                DataTable dt = DBHelper.ExecuteReader("SELECT DISTINCT Subject FROM ContactInquiries WHERE Subject IS NOT NULL AND Subject <> '' ORDER BY Subject", null);
                ddlSubjectFilter.Items.Clear();
                ddlSubjectFilter.Items.Add(new ListItem("All Subjects", ""));
                foreach (DataRow r in dt.Rows)
                {
                    string s = r["Subject"] != DBNull.Value ? r["Subject"].ToString().Trim() : "";
                    if (!string.IsNullOrEmpty(s)) ddlSubjectFilter.Items.Add(new ListItem(s, s));
                }
            }
            catch
            {
                ddlSubjectFilter.Items.Clear();
                ddlSubjectFilter.Items.Add(new ListItem("All Subjects", ""));
                ddlSubjectFilter.Items.Add(new ListItem("General Inquiry", "General Inquiry"));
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
                    string phone = row["PhoneNumber"] != DBNull.Value ? row["PhoneNumber"].ToString().Trim() : "";
                    string subject = row["Subject"] != DBNull.Value ? row["Subject"].ToString().Trim() : "";
                    if (string.IsNullOrWhiteSpace(subject)) subject = "General Inquiry";
                    string message = row["Message"] != DBNull.Value ? row["Message"].ToString().Trim() : "";
                    string status = row["Status"] != DBNull.Value ? row["Status"].ToString().Trim() : "Pending";
                    DateTime created = DateTime.MinValue;
                    if (row["CreatedAt"] != DBNull.Value) DateTime.TryParse(row["CreatedAt"].ToString(), out created);

                    string shortMsg = string.IsNullOrWhiteSpace(message) ? "(no message)"
                        : (message.Length > 60 ? message.Substring(0, 60) + "…" : message);
                    string meta = "";
                    if (!string.IsNullOrWhiteSpace(phone)) meta = phone;
                    if (created != DateTime.MinValue) meta = (meta == "" ? "" : meta + " • ") + created.ToString("dd MMM yyyy");

                    list.Add(new ContactItem
                    {
                        ContactID = Convert.ToInt32(row["ContactID"]),
                        Name = name,
                        Email = email,
                        Subject = subject,
                        Message = message,
                        MessageShort = shortMsg,
                        MetaLine = meta,
                        Status = status,
                        CreatedAt = created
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

            // Filter Subject
            string subj = ddlSubjectFilter.SelectedValue;
            if (!string.IsNullOrEmpty(subj))
            {
                list = list.Where(c => c.Subject.Equals(subj, StringComparison.OrdinalIgnoreCase));
            }

            // Filter Date
            string date = ddlDateFilter.SelectedValue;
            if (date == "today")
            {
                list = list.Where(c => c.CreatedAt.Date == DateTime.Today);
            }
            else if (date == "week")
            {
                list = list.Where(c => c.CreatedAt.Date >= DateTime.Today.AddDays(-7));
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
                                       c.Message.IndexOf(search, StringComparison.OrdinalIgnoreCase) >= 0 ||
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

            if (e.CommandName == "CompleteContact")
            {
                try
                {
                    // Mark inquiry as Resolved (complete) in database
                    string resolveQuery = "UPDATE ContactInquiries SET Status = 'Resolved', ResolvedAt = GETDATE() WHERE InquiryID = @Id AND Status <> 'Resolved'";
                    SqlParameter[] resolveParams = new SqlParameter[] { new SqlParameter("@Id", contactId) };

                    int rows = DBHelper.ExecuteNonQuery(resolveQuery, resolveParams);
                    if (rows > 0)
                    {
                        lblMessage.Text = "Contact inquiry #" + contactId + " marked <strong>Complete (Resolved)</strong> in database.";
                        lblMessage.CssClass = "alert-success";
                        lblMessage.Visible = true;
                        BindContactGrid();
                    }
                    else
                    {
                        lblMessage.Text = "Contact inquiry #" + contactId + " is already marked complete.";
                        lblMessage.CssClass = "alert-info";
                        lblMessage.Visible = true;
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
                case "resolved": return "status-resolved";
                default: return "status-pending";
            }
        }

        public bool IsResolved(object status)
        {
            return status != null && status.ToString().Equals("Resolved", StringComparison.OrdinalIgnoreCase);
        }
    }
}
