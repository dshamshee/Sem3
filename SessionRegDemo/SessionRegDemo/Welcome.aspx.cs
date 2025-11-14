using System;
using System.Web.UI;

namespace SessionRegDemo
{
    public partial class Welcome : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // --- THIS IS THE SESSION CHECK ---
            // If the "Username" session variable does NOT exist...
            if (Session["Username"] == null)
            {
                // ...kick them back to the Login page.
                Response.Redirect("~/Login.aspx");
            }
            else
            {
                // They are logged in, so show the welcome message.
                lblWelcomeMessage.Text = "You have successfully logged in as "
                    + Session["Username"].ToString();
            }
        }
    }
}