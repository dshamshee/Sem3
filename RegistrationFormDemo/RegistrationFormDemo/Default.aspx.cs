using System;
using System.Text; // Make sure this is added
using System.Web.UI;
using System.Web.UI.WebControls; // Needed for ListItem

namespace RegistrationFormDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // 1. Get simple text values
            lblSummaryName.Text = txtName.Text;
            lblSummaryDob.Text = txtDob.Text;
            lblSummaryEmail.Text = txtEmail.Text;
            lblSummaryContact.Text = txtContact.Text;
            lblSummaryCity.Text = txtCity.Text;
            lblSummaryPin.Text = txtPinCode.Text;

            // 2. Get value from RadioButtonList
            // SelectedValue returns the "Value" property of the selected item.
            // Since we didn't set one, it defaults to the "Text" property (e.g., "Male").
            lblSummaryGender.Text = rblGender.SelectedValue;

            // 3. Get value from multiline TextBox (preserve line breaks)
            // We replace the "NewLine" character with an HTML <br /> tag
            lblSummaryAddress.Text = txtAddress.Text.Replace(Environment.NewLine, "<br />");

            // 4. Get values from CheckBoxList (requires a loop)
            StringBuilder hobbies = new StringBuilder();
            foreach (ListItem item in cblHobbies.Items)
            {
                if (item.Selected)
                {
                    hobbies.Append(item.Text + ", ");
                }
            }

            // Set the hobbies text
            if (hobbies.Length > 0)
            {
                // Remove the last comma and space (", ")
                lblSummaryHobbies.Text = hobbies.ToString().Remove(hobbies.Length - 2);
            }
            else
            {
                lblSummaryHobbies.Text = "None selected";
            }

            // 5. Make the summary panel visible
            pnlSummary.Visible = true;
        }
    }
}