using System;
using System.Drawing; // Make sure this is added
using System.Web;     // Make sure this is added
using System.Web.UI;

namespace CookieDemo
{
    public partial class _Default : Page
    {
        // This runs on EVERY page load
        protected void Page_Load(object sender, EventArgs e)
        {
            // We only want to run this code on the *first* load,
            // NOT after a button click (which is a "postback").
            if (!IsPostBack)
            {
                // --- REQUIREMENT 2: Read the cookie ---

                // Check if the cookie "UserName" already exists
                if (Request.Cookies["UserName"] != null)
                {
                    // Yes, it exists. Let's read its value.
                    string savedName = Request.Cookies["UserName"].Value;

                    // Set the textbox's text to the saved value
                    txtName.Text = savedName;

                    // Give the user feedback
                    lblMessage.Text = "Welcome back, " + savedName + "! We loaded your name from the cookie.";
                    lblMessage.ForeColor = Color.Blue;
                }
            }
        }

        // This runs ONLY when the "Save" button is clicked
        protected void btnSave_Click(object sender, EventArgs e)
        {
            // --- REQUIREMENT 1: Store the name in a permanent cookie ---

            // 1. Get the name from the textbox
            string name = txtName.Text;

            // 2. Create a new HttpCookie object
            //    (CookieName, CookieValue)
            HttpCookie nameCookie = new HttpCookie("UserName", name);

            // 3. Make the cookie "permanent" by setting an expiration date
            //    We'll set it to expire 1 year from now.
            nameCookie.Expires = DateTime.Now.AddYears(1);

            // 4. Add the cookie to the user's browser
            //    We use the "Response" object to *send* the cookie.
            Response.Cookies.Add(nameCookie);

            // 5. Give the user feedback
            lblMessage.Text = "Success! Your name ('" + name + "') has been saved to a cookie.";
            lblMessage.ForeColor = Color.Green;
        }
    }
}