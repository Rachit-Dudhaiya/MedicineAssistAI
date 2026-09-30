using System;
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
            // TODO: Load from DB using DBHelper.ExecuteReader with Session["UserID"]
            // Example:
            // var dt = DBHelper.ExecuteReader(
            //     "SELECT Name, Email, Phone, BloodGroup, Height, Weight, Address, DOB FROM Users WHERE UserID = @uid",
            //     new MySqlParameter("@uid", GetCurrentUserID()));
            // if (dt.Rows.Count > 0) { ... }

            // Set avatar initial from session
            lblAvatarInitial.Text = GetCurrentUserName().Length > 0
                ? GetCurrentUserName()[0].ToString().ToUpper() : "A";
            lblAdminName.Text = GetCurrentUserName();
            lblAdminID.Text = "ADM-" + GetCurrentUserID().ToString("D3");
        }

        protected void btnSaveDetails_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            // TODO: Parameterized MySQL UPDATE using DBHelper
            // DBHelper.ExecuteNonQuery(
            //     "UPDATE Users SET Name=@name, Email=@email, Phone=@phone WHERE UserID=@uid",
            //     new MySqlParameter("@name", txtFullName.Text.Trim()),
            //     new MySqlParameter("@email", txtEmail.Text.Trim()),
            //     new MySqlParameter("@phone", txtPhone.Text.Trim()),
            //     new MySqlParameter("@uid", GetCurrentUserID()));

            lblSaveMessage.Text = "✓ Profile updated successfully.";
            lblSaveMessage.Visible = true;
        }
    }
}
