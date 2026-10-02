using System;
using System.IO;
using System.Web.UI.WebControls;
using MedicineAssistAI.Helpers;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Patient
{
    public partial class ReportScan : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void cvFile_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (fileUploadReport.HasFile)
            {
                string ext = Path.GetExtension(fileUploadReport.FileName).ToLower();
                // Adding .pdf support for reports, alongside standard images
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png" || ext == ".pdf")
                {
                    args.IsValid = true;
                }
                else
                {
                    args.IsValid = false;
                }
            }
            else
            {
                args.IsValid = false;
            }
        }

        protected void btnScan_Click(object sender, EventArgs e)
        {
            if (Page.IsValid && fileUploadReport.HasFile)
            {
                try
                {
                    // 1. Ensure "File Uploading" folder exists
                    string uploadFolder = Server.MapPath("~/File Uploading/");
                    if (!Directory.Exists(uploadFolder))
                    {
                        Directory.CreateDirectory(uploadFolder);
                    }

                    // 2. Generate a secure, unique filename
                    string ext = Path.GetExtension(fileUploadReport.FileName);
                    string uniqueFileName = Guid.NewGuid().ToString() + "_report" + ext;
                    string savePath = Path.Combine(uploadFolder, uniqueFileName);
                    
                    // 3. Save physical file to disk
                    fileUploadReport.SaveAs(savePath);

                    // 4. Save metadata via parameterized MySQL query
                    string dbPath = "~/File Uploading/" + uniqueFileName;
                    string query = "INSERT INTO ReportScans (UserID, ReportName, FilePath, ScanDate) VALUES (@UserID, @ReportName, @FilePath, GETDATE())";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserID", Session["UserID"].ToString()),
                        new SqlParameter("@ReportName", txtReportName.Text.Trim()),
                        new SqlParameter("@FilePath", dbPath)
                    };

                    int rows = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rows > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Medical report uploaded and queued for analysis!";
                        txtReportName.Text = "";
                    }
                    else
                    {
                        lblMessage.CssClass = "error";
                        lblMessage.Text = "Database failed to register the report.";
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.CssClass = "error";
                    lblMessage.Text = "Upload Error: " + ex.Message;
                }
            }
        }
    }
}


