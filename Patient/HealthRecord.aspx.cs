using System;
using System.Data;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace MedicineAssistAI.Patient
{
    public partial class HealthRecord : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRecords();
            }
        }

        private void LoadRecords()
        {
            if (Session["UserID"] == null) return;
            try
            {
                string query = "SELECT RecordID, ConditionName, RecordDate, Notes FROM HealthRecords WHERE UserID = @UserID ORDER BY RecordDate DESC";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@UserID", Session["UserID"].ToString())
                };

                DataTable dt = DBHelper.ExecuteReader(query, parameters);
                gvRecords.DataSource = dt;
                gvRecords.DataBind();
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Failed to load records: " + ex.Message;
            }
        }

        protected void btnAddRecord_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    string query = "INSERT INTO HealthRecords (UserID, ConditionName, RecordDate, Notes, UploadedAt) VALUES (@UserID, @Condition, @Date, @Notes, GETDATE())";
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserID", Session["UserID"].ToString()),
                        new SqlParameter("@Condition", txtCondition.Text.Trim()),
                        new SqlParameter("@Date", txtDate.Text),
                        new SqlParameter("@Notes", txtNotes.Text.Trim())
                    };

                    int rowsAffected = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rowsAffected > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Health record saved successfully to database.";
                        
                        // Clear form and reload grid
                        txtCondition.Text = "";
                        txtDate.Text = "";
                        txtNotes.Text = "";
                        LoadRecords();
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.CssClass = "error";
                    lblMessage.Text = "Database Error: " + ex.Message;
                }
            }
        }

        protected void gvRecords_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                int recordId = Convert.ToInt32(gvRecords.DataKeys[e.RowIndex].Value);
                string deleteQuery = "DELETE FROM HealthRecords WHERE RecordID = @Id";
                SqlParameter[] parameters = new SqlParameter[]
                {
                    new SqlParameter("@Id", recordId)
                };

                int rowsAffected = DBHelper.ExecuteNonQuery(deleteQuery, parameters);
                if (rowsAffected > 0)
                {
                    lblMessage.CssClass = "success";
                    lblMessage.Text = "Health record deleted successfully from database.";
                    LoadRecords();
                }
            }
            catch (Exception ex)
            {
                lblMessage.CssClass = "error";
                lblMessage.Text = "Database Error: " + ex.Message;
            }
        }
    }
}
