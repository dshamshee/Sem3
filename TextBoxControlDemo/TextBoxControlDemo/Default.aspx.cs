using System;
using System.Web.UI;
using System.Web.UI.WebControls; // Make sure this is added

namespace TextBoxControlDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // This runs on every page load, including button clicks (postbacks)

            // We use !IsPostBack to only run this code on the *first* time the page loads
            if (!IsPostBack)
            {
                // Set initial state on first load
                txtTarget.Width = Unit.Pixel(300);
                lblStatus.Text = "Page Loaded. TextBox is ENABLED. Width is 300px.";
            }
        }

        // --- Event Handlers for Enabling/Disabling ---

        protected void btnEnable_Click(object sender, EventArgs e)
        {
            // Set the 'Enabled' property to true
            txtTarget.Enabled = true;

            // Update the status label
            lblStatus.Text = "TextBox is now ENABLED.";
        }

        protected void btnDisable_Click(object sender, EventArgs e)
        {
            // Set the 'Enabled' property to false
            // This will make the textbox greyed out and read-only in the browser
            txtTarget.Enabled = false;

            // Update the status label
            lblStatus.Text = "TextBox is now DISABLED.";
        }

        // --- Event Handlers for Changing Width ---

        protected void btnWide_Click(object sender, EventArgs e)
        {
            // Set the 'Width' property
            // We use Unit.Pixel() to specify the width in pixels
            txtTarget.Width = Unit.Pixel(500);

            // Update the status label
            lblStatus.Text = "TextBox width set to 500px.";
        }

        protected void btnNarrow_Click(object sender, EventArgs e)
        {
            // Set the 'Width' property
            txtTarget.Width = Unit.Pixel(200);

            // Update the status label
            lblStatus.Text = "TextBox width set to 200px.";
        }
    }
}