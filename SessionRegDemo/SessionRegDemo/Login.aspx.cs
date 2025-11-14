using System;
using System.Web.UI;

namespace SessionRegDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // --- This handles the logout link ---
            if (Request.QueryString["action"] == "logout")
            {
                Session.Clear();
                Session.Abandon();
                Response.Redirect("~/Login.aspx");
            }

            // --- THIS IS THE REDIRECT LOGIC YOU REQUESTED ---
            // If the user is *already logged in* (session exists)
            // and tries to visit the Login page...
            if (Session["Username"] != null)
            {
                // ...redirect them to the Registration page.
                Response.Redirect("~/Registration.aspx");
            }
        }

        // This runs when the user clicks the "Log In" button
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // We will "fake" a user for this demo.
            // In a real app, you would check a database.
            if (txtUser.Text == "admin" && txtPass.Text == "pass123")
            {
                // --- LOGIN SUCCESSFUL ---
                // 1. Create the Session variable to "maintain identity"
                Session["Username"] = txtUser.Text;

                // 2. Redirect to the welcome page
                Response.Redirect("~/Welcome.aspx");
            }
            else
            {
                // --- LOGIN FAILED ---
                lblMessage.Text = "Invalid username or password.";
            }
        }
    }
}