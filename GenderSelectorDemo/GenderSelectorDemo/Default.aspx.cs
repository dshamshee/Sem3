using System;
using System.Web.UI;

namespace GenderSelectorDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // This runs only on the *first* load of the page
            if (!IsPostBack)
            {
                // Set an initial state before the user clicks anything
                lblSelectedGender.Text = "Not selected";
            }
        }

        // This single method handles the "CheckedChanged" event for BOTH radio buttons
        protected void Gender_CheckedChanged(object sender, EventArgs e)
        {
            // We check which radio button is currently checked and update the label

            if (rbMale.Checked)
            {
                lblSelectedGender.Text = "Male";
            }
            else if (rbFemale.Checked)
            {
                lblSelectedGender.Text = "Female";
            }
        }
    }
}