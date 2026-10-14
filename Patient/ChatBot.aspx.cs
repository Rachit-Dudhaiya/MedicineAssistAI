using System;
using MedicineAssistAI.Helpers;

namespace MedicineAssistAI.Patient
{
    public partial class ChatBot : BasePage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (Page.IsValid && !string.IsNullOrWhiteSpace(txtMessage.Text))
            {
                // 1. Get patient inquiry
                string userMsg = txtMessage.Text.Trim();

                // 2. Format user chat bubble
                string userBubble = string.Format("<div class=\"msg msg-user\">{0}</div>", Server.HtmlEncode(userMsg));

                // 3. Clinical knowledge response rule lookup
                string botReply = GetAssistantResponse(userMsg);
                string botBubble = string.Format("<div class=\"msg msg-bot\">{0}</div>", botReply);

                // 4. Append to chat thread
                litChatHistory.Text += userBubble + botBubble;

                // 5. Clear message input
                txtMessage.Text = "";
            }
        }

        private string GetAssistantResponse(string userMessage)
        {
            string msg = userMessage.ToLower().Trim();

            if (msg.Contains("fever") || msg.Contains("temperature"))
            {
                return "For mild fever, drink adequate fluids and rest. Over-the-counter paracetamol (500mg) can help reduce fever after meals. If fever persists above 101°F for over 48 hours, please consult a physician.";
            }
            if (msg.Contains("headache") || msg.Contains("head ache") || msg.Contains("migraine"))
            {
                return "Headaches can be triggered by stress, eye fatigue, or dehydration. Drink plenty of water and rest in a well-ventilated room. Seek immediate attention if accompanied by vision issues.";
            }
            if (msg.Contains("cold") || msg.Contains("cough") || msg.Contains("throat"))
            {
                return "For cough and mild throat irritation, warm saline gargles, steam inhalation, and honey with warm water provide relief. Avoid chilled drinks.";
            }
            if (msg.Contains("reminder") || msg.Contains("dose") || msg.Contains("medicine time"))
            {
                return "You can easily schedule and track your daily prescription dosages on our <strong>Medicine Reminders</strong> page. The system will alert you when it's time for each dose.";
            }
            if (msg.Contains("clinic") || msg.Contains("hospital") || msg.Contains("doctor") || msg.Contains("appointment"))
            {
                return "You can find registered hospitals, clinics, and 24/7 pharmacies within 50 km on our <strong>Nearby Clinics</strong> section with direct Google Maps directions and telephone access.";
            }
            if (msg.Contains("scan") || msg.Contains("report") || msg.Contains("prescription"))
            {
                return "Use our <strong>Medicine Scan</strong> or <strong>Report Scan</strong> modules to digitize and store your medical records and prescriptions securely.";
            }
            if (msg.Contains("hello") || msg.Contains("hi") || msg.Contains("hey"))
            {
                return "Hello! How can I assist you with your medicines, symptom queries, or clinic appointments today?";
            }

            return "Thank you for your question regarding <em>" + Server.HtmlEncode(userMessage) + "</em>. Please ensure you take all prescribed medicines on time and consult your physician for individualized medical advice.";
        }
    }
}
