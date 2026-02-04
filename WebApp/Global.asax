<%@ Application Language="C#" %>

<script runat="server">

    void Application_Start(object sender, EventArgs e)
    {
        Application["StartMessage"] = "Application started at: " + DateTime.Now.ToString();
    }

    void Session_Start(object sender, EventArgs e)
    {
        Session["SessionStartMessage"] = "New user session started at: " + DateTime.Now.ToString();
    }

</script>
