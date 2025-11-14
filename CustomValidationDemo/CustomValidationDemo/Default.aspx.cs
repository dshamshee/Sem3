using System;
using System.Drawing; // Make sure this is added
using System.Web.UI;
using System.Web.UI.WebControls; // Needed for ServerValidateEventArgs

namespace CustomValidationDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        // This is the C# method for the submit button
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // We check Page.IsValid, which runs all validators in the "MyForm" group
            if (Page.IsValid)
            {
                // All validation passed!
                lblMessage.Text = "Success! Your new password has been set.";
                lblMessage.ForeColor = Color.Green;
            }
            else
            {
                // Validation failed. Clear any old success messages.
                lblMessage.Text = "";
            }
        }

        // This is the C# method for the CustomValidator
        // Its name MUST match the "OnServerValidate" property in the .aspx file.
        protected void cvPasswordLength_ServerValidate(object source, ServerValidateEventArgs args)
        {
            // 'args.Value' contains the text from the textbox
            int len = args.Value.Length;

            if (len >= 8 && len <= 16)
            {
                // It's valid!
                args.IsValid = true;
            }
            else
            {
                // It's invalid (too short or too long).
                args.IsValid = false;
            }
        }
    }
}