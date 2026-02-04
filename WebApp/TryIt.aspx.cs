using System;
using Assignment5_MrudulaEluri;
using MrudulaHashingDLL;

namespace Assignment5_MrudulaEluri
{
    public partial class TryIt : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            lblAppStart.Text = Application["StartMessage"]?.ToString();
            lblSessionStart.Text = Session["SessionStartMessage"]?.ToString();
        }

        protected void btnHash_Click(object sender, EventArgs e)
        {
            string input = txtHashInput.Text;
            lblHashOutput.Text = "SHA256 Hash: " + HashUtility.ComputeSHA256(input);
        }

        protected void btnCallService_Click(object sender, EventArgs e)
        {
            MrudulaService client = new MrudulaService();
            lblServiceResult.Text = client.HelloService(txtName.Text);
        }
    }
}
