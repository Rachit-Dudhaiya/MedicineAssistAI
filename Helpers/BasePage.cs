using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using MedicineAssistAI.Data;

namespace MedicineAssistAI.Helpers
{
    public class BasePage : Page
    {
        protected override void OnInit(EventArgs e)
        {
            base.OnInit(e);

            // Without a valid session, redirect to SignIn
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Guest/SignIn.aspx");
                return;
            }

            // Real-time synchronization: read role and status directly from database
            // so any changes in the database immediately take effect on the website
            SyncUserFromDatabase();
        }

        /// <summary>
        /// Reads the user's latest Role, Name, and Active status directly from the database
        /// on every page request. If the Role is modified in the database (e.g. from Admin to Patient
        /// or Patient to Admin), the change takes effect immediately without needing to re-login.
        /// </summary>
        public void SyncUserFromDatabase()
        {
            try
            {
                int userId = GetCurrentUserID();
                if (userId > 0)
                {
                    string sql = "SELECT Role, FullName, IsActive FROM Users WHERE Id = @Id OR UserID = @Id";
                    SqlParameter param = new SqlParameter("@Id", userId);
                    DataTable dt = DBHelper.ExecuteReader(sql, param);

                    if (dt != null && dt.Rows.Count > 0)
                    {
                        DataRow row = dt.Rows[0];

                        bool isActive = true;
                        if (dt.Columns.Contains("IsActive") && row["IsActive"] != DBNull.Value)
                            isActive = Convert.ToBoolean(row["IsActive"]);

                        if (!isActive)
                        {
                            Session.Clear();
                            Session.Abandon();
                            Response.Redirect("~/Guest/SignIn.aspx");
                            return;
                        }

                        if (dt.Columns.Contains("Role") && row["Role"] != DBNull.Value)
                        {
                            string freshRole = row["Role"].ToString().Trim();
                            Session["Role"] = freshRole;
                        }

                        if (dt.Columns.Contains("FullName") && row["FullName"] != DBNull.Value)
                        {
                            string freshName = row["FullName"].ToString().Trim();
                            Session["UserName"] = freshName;
                        }
                    }
                }
            }
            catch
            {
                // Fallback to existing session values if DB is temporarily unreachable
            }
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
            if (Session["UserName"] != null && !string.IsNullOrWhiteSpace(Session["UserName"].ToString()))
            {
                return Session["UserName"].ToString();
            }
            return "User";
        }

        public string GetCurrentUserRole()
        {
            if (Session["Role"] != null && !string.IsNullOrWhiteSpace(Session["Role"].ToString()))
            {
                return Session["Role"].ToString().Trim();
            }
            return "Patient";
        }
    }
}
