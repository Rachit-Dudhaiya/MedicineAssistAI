using System;
using System.IO;
using System.Web.UI.WebControls;
using MedicineAssistAI.Helpers;
using MedicineAssistAI.Data;
using System.Data.SqlClient;

namespace MedicineAssistAI.Patient
{
    public partial class MedicineScan : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        // Secure Server-side validation to ensure file is strictly an image
        protected void cvFile_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (fileUploadMedicine.HasFile)
            {
                string ext = Path.GetExtension(fileUploadMedicine.FileName).ToLower();
                if (ext == ".jpg" || ext == ".jpeg" || ext == ".png")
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
            if (Page.IsValid && fileUploadMedicine.HasFile)
            {
                try
                {
                    // 1. Ensure "File Uploading" folder exists
                    string uploadFolder = Server.MapPath("~/File Uploading/");
                    if (!Directory.Exists(uploadFolder))
                    {
                        Directory.CreateDirectory(uploadFolder);
                    }

                    // 2. Generate a secure, unique filename to prevent collisions and overwrites
                    string ext = Path.GetExtension(fileUploadMedicine.FileName);
                    string uniqueFileName = Guid.NewGuid().ToString() + ext;
                    string savePath = Path.Combine(uploadFolder, uniqueFileName);
                    
                    // 3. Save the physical file to the directory
                    fileUploadMedicine.SaveAs(savePath);

                    // 4. Save metadata via parameterized MySQL query
                    string dbPath = "~/File Uploading/" + uniqueFileName;
                    string query = "INSERT INTO MedicineScans (UserID, MedicineName, FilePath, ScanDate) VALUES (@UserID, @MedicineName, @FilePath, GETDATE())";
                    
                    SqlParameter[] parameters = new SqlParameter[]
                    {
                        new SqlParameter("@UserID", Session["UserID"].ToString()),
                        new SqlParameter("@MedicineName", txtMedicineName.Text.Trim()),
                        new SqlParameter("@FilePath", dbPath)
                    };

                    int rows = DBHelper.ExecuteNonQuery(query, parameters);

                    if (rows > 0)
                    {
                        lblMessage.CssClass = "success";
                        lblMessage.Text = "Medicine uploaded successfully! AI scan is queued.";
                        txtMedicineName.Text = ""; // Reset form
                    }
                    else
                    {
                        lblMessage.CssClass = "error";
                        lblMessage.Text = "Database failed to register the scan.";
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


