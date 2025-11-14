using System;
using System.Text; // Make sure this is added
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ValidatedRegistration
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        protected void btnValidate_Click(object sender, EventArgs e)
        {
            // This is the most important step.
            // Page.IsValid checks all validators in the "RegForm" ValidationGroup.
            if (Page.IsValid)
            {
                // --- VALIDATION PASSED ---

                // 1. Show the summary panel
                pnlSummary.Visible = true;

                // 2. Populate the summary labels
                lblSummaryName.Text = txtName.Text;
                lblSummaryDob.Text = txtDob.Text;
                lblSummaryEmail.Text = txtEmail.Text;
                lblSummaryContact.Text = txtContact.Text;
                lblSummaryCity.Text = txtCity.Text;
                lblSummaryPin.Text = txtPinCode.Text;
                lblSummaryGender.Text = rblGender.SelectedValue;
                lblSummaryAddress.Text = txtAddress.Text.Replace(Environment.NewLine, "<br />");

                // 3. Get values from CheckBoxList
                StringBuilder hobbies = new StringBuilder();
                foreach (ListItem item in cblHobbies.Items)
                {
                    if (item.Selected)
                    {
                        hobbies.Append(item.Text + ", ");
                    }
                }

                if (hobbies.Length > 0)
                {
                    lblSummaryHobbies.Text = hobbies.ToString().Remove(hobbies.Length - 2);
                }
                else
                {
                    lblSummaryHobbies.Text = "None selected";
                }
            }
            else
            {
                // --- VALIDATION FAILED ---

                // The ValidationSummary and individual validators will
                // automatically show their error messages.

                // We just need to hide the summary panel in case
                // it was visible from a previous successful submission.
                pnlSummary.Visible = false;
            }
        }
    }
}