using System;
using System.Web.UI;

namespace Welcome_App
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // This runs every time the page loads.
            // We'll leave it empty for now.
        }

        // This is the event handler we linked in Step 2
        protected void btnClickMe_Click(object sender, EventArgs e)
        {
            // Set the Text property of our label
            lblMessage.Text = "Welcome to the world of ASP.NET";
        }
    }
}