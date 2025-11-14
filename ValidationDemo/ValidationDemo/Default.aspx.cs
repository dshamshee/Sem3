using System;
using System.Drawing; // Make sure this is added
using System.Web.UI;

namespace ValidationDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // This is the most important part of server-side validation.
            // Page.IsValid checks if *all* validators on the page have passed.
            if (Page.IsValid)
            {
                // Validation passed! Run your code.
                lblMessage.Text = "Success! Welcome, " + txtName.Text;
                lblMessage.ForeColor = Color.Green;
            }
            else
            {
                // Validation failed.
                // The RequiredFieldValidator will automatically show its error message.
                // We just clear any old success messages.
                lblMessage.Text = "";
            }
        }
    }
}