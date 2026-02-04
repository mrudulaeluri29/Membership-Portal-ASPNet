using System;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.Security;
using System.Xml.Linq;
using MrudulaHashingDLL;   // HashUtility from TeamHashingDLL project

namespace Assignment5_MrudulaEluri 
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // If the user is already authenticated, don't show the Login page again.
                if (Context.User != null &&
                    Context.User.Identity != null &&
                    Context.User.Identity.IsAuthenticated)
                {
                    Response.Redirect("Default.aspx");
                    return;
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            lblLoginMessage.Text = string.Empty;

            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text;
            string role = rblRole.SelectedValue;   // "Member" or "Staff"

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblLoginMessage.Text = "Username and password are required.";
                return;
            }

            try
            {
                bool isValid = false;

                if (string.Equals(role, "Member", StringComparison.OrdinalIgnoreCase))
                {
                    isValid = ValidateMember(username, password);
                    if (isValid)
                    {
                        Session["UserType"] = "Member";
                    }
                }
                else if (string.Equals(role, "Staff", StringComparison.OrdinalIgnoreCase))
                {
                    isValid = ValidateStaff(username, password);
                    if (isValid)
                    {
                        Session["UserType"] = "Staff";
                    }
                }

                if (!isValid)
                {
                    lblLoginMessage.Text = "Invalid username, password, or role.";
                    return;
                }

                // Store username in Session for use on other pages
                Session["UserName"] = username;

                // Create forms-auth ticket so Web.config auth + Location rules work
                FormsAuthentication.RedirectFromLoginPage(username, false);
            }
            catch
            {
                lblLoginMessage.Text = "An error occurred while logging in.";
            }
        }

        /// <summary>
        /// Validates a member against App_Data/Member.xml using hashed password.
        /// </summary>
        private bool ValidateMember(string username, string password)
        {
            string path = Server.MapPath("~/App_Data/Member.xml");
            if (!System.IO.File.Exists(path))
                return false;

            XDocument doc = XDocument.Load(path);

            string hash = HashUtility.ComputeSHA256(password);

            var match = doc.Root
                .Elements("Member")
                .FirstOrDefault(m =>
                    string.Equals((string)m.Element("Username"), username, StringComparison.OrdinalIgnoreCase) &&
                    string.Equals((string)m.Element("PasswordHash"), hash, StringComparison.OrdinalIgnoreCase));

            return match != null;
        }

        /// <summary>
        /// Validates a staff user against App_Data/Staff.xml using hashed password.
        /// </summary>
        private bool ValidateStaff(string username, string password)
        {
            string path = Server.MapPath("~/App_Data/Staff.xml");
            if (!System.IO.File.Exists(path))
                return false;

            XDocument doc = XDocument.Load(path);

            string hash = HashUtility.ComputeSHA256(password);

            var match = doc.Root
                .Elements("Staff")
                .FirstOrDefault(s =>
                    string.Equals((string)s.Element("Username"), username, StringComparison.OrdinalIgnoreCase) &&
                    string.Equals((string)s.Element("PasswordHash"), hash, StringComparison.OrdinalIgnoreCase));

            return match != null;
        }
    }
}
