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
                // 1. Get user message
                string userMsg = txtMessage.Text.Trim();

                // 2. Format HTML for user bubble
                string userBubble = string.Format("<div class=\"msg msg-user\">{0}</div>", Server.HtmlEncode(userMsg));

                // 3. Simple Mock AI Response logic
                string botReply = "I am a mock AI assistant. In a fully integrated system, I would process your request regarding: <em>" + Server.HtmlEncode(userMsg) + "</em> and provide a medical response based on your scans.";
                string botBubble = string.Format("<div class=\"msg msg-bot\">{0}</div>", botReply);

                // 4. Append to Chat History
                litChatHistory.Text += userBubble + botBubble;

                // 5. Clear textbox
                txtMessage.Text = "";
            }
        }
    }
}

