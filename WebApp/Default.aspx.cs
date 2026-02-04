using System;
using System.Web;
using System.Web.UI;

namespace Assignment5_MrudulaEluri
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Set the status label based on whether the user is logged in
            if (!IsPostBack)
            {
                if (Context.User != null &&
                    Context.User.Identity != null &&
                    Context.User.Identity.IsAuthenticated)
                {
                    lblStatus.Text = "Logged in as: " + Context.User.Identity.Name;
                }
                else
                {
                    lblStatus.Text = "Not logged in.";
                }
            }
        }

        protected void btnSaveNameSession_Click(object sender, EventArgs e)
        {
            string name = txtSessionName.Text.Trim();

            if (string.IsNullOrEmpty(name))
            {
                lblSessionResult.Text = "Please enter a name first.";
                return;
            }

            // Keep your original session logic
            Session["KrutikaUserName"] = name;

            lblSessionResult.Text = "Stored in Session: " + name +
                ". This value is kept on the server as long as the session is active.";
        }
    }
}
