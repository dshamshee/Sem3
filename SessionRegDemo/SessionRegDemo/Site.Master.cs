using System;
using System.Web.UI;

namespace SessionRegDemo
{
    public partial class SiteMaster : MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Check if the Session variable "Username" exists
            if (Session["Username"] != null)
            {
                // User is logged in!
                lblWelcomeUser.Text = "Welcome, " + Session["Username"].ToString();
                lblWelcomeUser.Visible = true;
                lnkLogout.Visible = true;
            }
            else
            {
                // User is not logged in.
                lblWelcomeUser.Visible = false;
                lnkLogout.Visible = false;
            }
        }
    }
}