<%@ Page Language="C#" AutoEventWireup="true" %>
<script runat="server">
    protected void Page_Load(object sender, EventArgs e)
    {
        Response.Redirect("~/Guest/Home.aspx", true);
    }
</script>
<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta http-equiv="refresh" content="0;url=Guest/Home.aspx" />
    <title>MedicineAssist AI</title>
</head>
<body>
    <form id="form1" runat="server">
        <p>Redirecting to <a href="Guest/Home.aspx">MedicineAssist AI</a>...</p>
    </form>
</body>
</html>
