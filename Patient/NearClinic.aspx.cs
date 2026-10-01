using System;
using System.Data;
using MedicineAssistAI.Data;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    public partial class NearClinic : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadClinics();
            }
        }

        private void LoadClinics()
        {
            try
            {
                string query = "SELECT ClinicName, Address, Phone, DistanceKM FROM Clinics ORDER BY DistanceKM ASC";
                DataTable dt = DBHelper.ExecuteReader(query, null);

                if (dt.Rows.Count > 0)
                {
                    rptClinics.DataSource = dt;
                    rptClinics.DataBind();
                }
                else
                {
                    divEmpty.Visible = true;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Database Error: " + ex.Message;
            }
        }
    }
}
