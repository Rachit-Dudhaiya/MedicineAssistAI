using System;
using System.Web.UI;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Admin
{
    public partial class Profile : AdminBasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            // Populate form fields from Session / ViewState state
            string name = Session["AdminProfile_Name"] != null ? Session["AdminProfile_Name"].ToString() : GetCurrentUserName();
            string email = Session["AdminProfile_Email"] != null ? Session["AdminProfile_Email"].ToString() : "admin@medassist.ai";
            string phone = Session["AdminProfile_Phone"] != null ? Session["AdminProfile_Phone"].ToString() : "+91 9876543210";
            string blood = Session["AdminProfile_BloodGroup"] != null ? Session["AdminProfile_BloodGroup"].ToString() : "A+";
            string height = Session["AdminProfile_Height"] != null ? Session["AdminProfile_Height"].ToString() : "175";
            string weight = Session["AdminProfile_Weight"] != null ? Session["AdminProfile_Weight"].ToString() : "70";
            string address = Session["AdminProfile_Address"] != null ? Session["AdminProfile_Address"].ToString() : "Ahmedabad, Gujarat";
            string dob = Session["AdminProfile_DOB"] != null ? Session["AdminProfile_DOB"].ToString() : "1995-05-15";

            txtFullName.Text = name;
            txtEmail.Text = email;
            txtPhone.Text = phone;
            if (ddlBloodGroup.Items.FindByValue(blood) != null)
            {
                ddlBloodGroup.SelectedValue = blood;
            }
            txtHeightInput.Text = height;
            txtWeightInput.Text = weight;
            txtAddress.Text = address;
            txtDOB.Text = dob;

            UpdateProfileDisplay(name, address, blood, height, weight, dob);
        }

        protected void btnSaveDetails_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string name = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string blood = ddlBloodGroup.SelectedValue;
            string height = txtHeightInput.Text.Trim();
            string weight = txtWeightInput.Text.Trim();
            string address = txtAddress.Text.Trim();
            string dob = txtDOB.Text.Trim();

            // Save to Session state
            Session["UserName"] = name;
            Session["AdminProfile_Name"] = name;
            Session["AdminProfile_Email"] = email;
            Session["AdminProfile_Phone"] = phone;
            Session["AdminProfile_BloodGroup"] = blood;
            Session["AdminProfile_Height"] = height;
            Session["AdminProfile_Weight"] = weight;
            Session["AdminProfile_Address"] = address;
            Session["AdminProfile_DOB"] = dob;

            // Reflect saved details immediately in profile UI
            UpdateProfileDisplay(name, address, blood, height, weight, dob);

            lblSaveMessage.Text = "Profile details updated and saved successfully.";
            lblSaveMessage.Visible = true;
        }

        private void UpdateProfileDisplay(string name, string address, string blood, string height, string weight, string dob)
        {
            // Update Avatar & Name
            lblAdminName.Text = string.IsNullOrEmpty(name) ? "Admin User" : name;
            lblAvatarInitial.Text = !string.IsNullOrEmpty(name) ? name[0].ToString().ToUpper() : "A";

            // Update Meta & Location
            string ageText = "-";
            DateTime dobDate;
            if (!string.IsNullOrEmpty(dob) && DateTime.TryParse(dob, out dobDate))
            {
                int age = DateTime.Today.Year - dobDate.Year;
                if (dobDate.Date > DateTime.Today.AddYears(-age)) age--;
                ageText = age + " yrs";
            }
            lblAdminMeta.Text = "Age: " + ageText + " &bull; Member since Jan 2022";
            lblLocation.Text = !string.IsNullOrEmpty(address) ? address : "-";
            lblAdminID.Text = "ADM-" + GetCurrentUserID().ToString("D3");

            // Update Quick Stats
            lblBloodGroup.Text = !string.IsNullOrEmpty(blood) ? blood : "-";
            lblHeight.Text = !string.IsNullOrEmpty(height) ? height : "-";
            lblWeight.Text = !string.IsNullOrEmpty(weight) ? weight : "-";

            // Calculate BMI dynamically if Height (cm) and Weight (kg) are valid numbers
            double hCm, wKg;
            if (double.TryParse(height, out hCm) && double.TryParse(weight, out wKg) && hCm > 0 && wKg > 0)
            {
                double hM = hCm / 100.0;
                double bmi = wKg / (hM * hM);
                lblBMI.Text = bmi.ToString("F1");
            }
            else
            {
                lblBMI.Text = "-";
            }
        }
    }
}
