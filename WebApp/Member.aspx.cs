using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using MrudulaHashingDLL;
using System.Xml.Linq;

namespace Assignment5_MrudulaEluri
{
    public partial class Member : System.Web.UI.Page
    {
        private const string CaptchaSessionKey = "MemberPageCaptcha";
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GenerateCaptcha();
            }

            // Show member-only welcome if already logged in as Member
            if (Session["UserType"] as string == "Member")
            {
                string username = Context.User != null && Context.User.Identity != null
                    ? Context.User.Identity.Name
                    : "(unknown user)";

                lblWelcome.Text = "Welcome, " + username + ". You are logged in as a member.";
            }
            else
            {
                lblWelcome.Text = "You are not logged in as a member yet. Please log in from the Login page.";
            }
        }

        private void GenerateCaptcha()
        {
            // Simple 5-character captcha
            string captcha = Guid.NewGuid().ToString("N").Substring(0, 5).ToUpper();
            Session[CaptchaSessionKey] = captcha;
            lblCaptcha.Text = captcha;
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            lblStatus.ForeColor = Color.Red;

            string username = txtNewUser.Text.Trim();
            string pass = txtNewPass.Text;
            string confirm = txtConfirmPass.Text;
            string email = txtEmail.Text.Trim();
            string captchaInput = txtCaptcha.Text.Trim().ToUpper();
            string captchaExpected = (Session[CaptchaSessionKey] as string ?? "").ToUpper();

            // Basic validation
            if (string.IsNullOrEmpty(username) ||
                string.IsNullOrEmpty(pass) ||
                string.IsNullOrEmpty(confirm) ||
                string.IsNullOrEmpty(email))
            {
                lblStatus.Text = "All fields are required.";
                GenerateCaptcha();
                return;
            }

            if (pass != confirm)
            {
                lblStatus.Text = "Passwords do not match.";
                GenerateCaptcha();
                return;
            }

            if (captchaInput != captchaExpected)
            {
                lblStatus.Text = "Captcha incorrect. Please try again.";
                GenerateCaptcha();
                return;
            }

            try
            {
                string path = Server.MapPath("~/App_Data/Member.xml");
                XDocument doc;

                // Load or create the XML file
                if (System.IO.File.Exists(path))
                {
                    doc = XDocument.Load(path);
                }
                else
                {
                    doc = new XDocument(new XElement("Members"));
                }

                // Check if username already exists
                bool exists = doc.Root.Elements("Member")
                    .Any(m => (string)m.Element("Username") == username);

                if (exists)
                {
                    lblStatus.Text = "Username already exists. Please choose another.";
                    GenerateCaptcha();
                    return;
                }

                // Hash the password using DLL
                string hash = HashUtility.ComputeSHA256(pass);

                XElement newMember = new XElement("Member",
                    new XElement("Username", username),
                    new XElement("PasswordHash", hash),
                    new XElement("Email", email),
                    new XElement("CreatedAt", DateTime.Now.ToString("s"))
                );

                doc.Root.Add(newMember);
                doc.Save(path);

                lblStatus.ForeColor = Color.Green;
                lblStatus.Text = "Registration successful! Please go to the Login page to sign in.";

                // Clear inputs
                txtNewUser.Text = "";
                txtNewPass.Text = "";
                txtConfirmPass.Text = "";
                txtEmail.Text = "";
                txtCaptcha.Text = "";

                GenerateCaptcha();
            }
            catch (Exception ex)
            {
                // generic error
                lblStatus.Text = "An error occurred while registering. Please try again.";
                GenerateCaptcha();
            }
        }
    }
}