using System;
using System.Linq;
using System.Xml.Linq;
using System.Drawing;            // for Color
using MrudulaHashingDLL;         // HashUtility lives here

namespace Assignment5_MrudulaEluri
{
    public partial class Staff : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Always enforce that only staff can see this page
            EnforceStaffOnly();

            if (!IsPostBack)
            {
                // On first load, show the members list
                LoadMembers();
            }
        }

        /// <summary>
        /// Redirects non-staff users to Login.aspx and shows
        /// a welcome message for staff users.
        /// </summary>
        private void EnforceStaffOnly()
        {
            string userType = Session["UserType"] as string;

            // If userType is not "Staff", send them to Login page
            if (!string.Equals(userType, "Staff", StringComparison.OrdinalIgnoreCase))
            {
                Response.Redirect("Login.aspx?target=staff");
                return;
            }

            // If they are staff, show a welcome message
            string username = Session["UserName"] as string;

            // Fallback to authenticated identity if Person C sets it
            if (string.IsNullOrEmpty(username) &&
                Context.User != null &&
                Context.User.Identity != null)
            {
                username = Context.User.Identity.Name;
            }

            if (string.IsNullOrEmpty(username))
            {
                username = "Staff User";
            }

            lblStaffStatus.Text = "Welcome, " + username + ". You are logged in as staff.";
        }

        /// <summary>
        /// Reads Member.xml and binds a simple members list to gvMembers.
        /// </summary>
        private void LoadMembers()
        {
            try
            {
                string path = Server.MapPath("~/App_Data/Member.xml");

                if (!System.IO.File.Exists(path))
                {
                    gvMembers.DataSource = null;
                    gvMembers.DataBind();
                    return;
                }

                XDocument doc = XDocument.Load(path);

                var data = from m in doc.Root.Elements("Member")
                           select new
                           {
                               Username = (string)m.Element("Username"),
                               Email = (string)m.Element("Email"),
                               CreatedAt = (string)m.Element("CreatedAt")
                           };

                gvMembers.DataSource = data.ToList();
                gvMembers.DataBind();
            }
            catch
            {
                lblStaffStatus.Text = "Unable to load members list.";
            }
        }

        /// <summary>
        /// Handles Add Staff button click:
        /// validates input, hashes password, and writes a new <Staff> node to Staff.xml.
        /// </summary>
        protected void btnAddStaff_Click(object sender, EventArgs e)
        {
            lblAddStaffStatus.ForeColor = Color.Red;
            lblAddStaffStatus.Text = string.Empty;

            string username = txtNewStaffUser.Text.Trim();
            string password = txtNewStaffPass.Text;
            string role = ddlNewStaffRole.SelectedValue;

            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblAddStaffStatus.Text = "Username and password are required.";
                return;
            }

            try
            {
                string path = Server.MapPath("~/App_Data/Staff.xml");
                XDocument doc;

                if (System.IO.File.Exists(path))
                {
                    doc = XDocument.Load(path);
                }
                else
                {
                    doc = new XDocument(new XElement("StaffMembers"));
                }

                // Check if staff username already exists
                bool exists = doc.Root.Elements("Staff")
                    .Any(s => (string)s.Element("Username") == username);

                if (exists)
                {
                    lblAddStaffStatus.Text = "That staff username already exists.";
                    return;
                }

                // Hash the password using the DLL
                string hash = HashUtility.ComputeSHA256(password);

                XElement newStaff = new XElement("Staff",
                    new XElement("Username", username),
                    new XElement("PasswordHash", hash),
                    new XElement("Role", role)
                );

                doc.Root.Add(newStaff);
                doc.Save(path);

                lblAddStaffStatus.ForeColor = Color.Green;
                lblAddStaffStatus.Text = "Staff user added successfully.";

                // Clear inputs
                txtNewStaffUser.Text = string.Empty;
                txtNewStaffPass.Text = string.Empty;
                ddlNewStaffRole.SelectedIndex = 0;
            }
            catch
            {
                lblAddStaffStatus.ForeColor = Color.Red;
                lblAddStaffStatus.Text = "Error while adding staff user.";
            }
        }
    }
}
