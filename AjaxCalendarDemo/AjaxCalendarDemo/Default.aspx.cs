using System;
using System.Drawing;
using System.Web.UI;

namespace AjaxCalendarDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        // This runs when the button is clicked
        protected void btnShowDate_Click(object sender, EventArgs e)
        {
            // We read the text directly from the textbox
            string selectedDate = txtSelectedDate.Text;

            // We use TryParse to safely check if it's a valid date
            if (DateTime.TryParse(selectedDate, out DateTime dateValue))
            {
                lblResult.Text = "You selected: " + dateValue.ToLongDateString();
                lblResult.ForeColor = Color.Green;
            }
            else if (string.IsNullOrEmpty(selectedDate))
            {
                lblResult.Text = "Please select a date from the calendar.";
                lblResult.ForeColor = Color.Red;
            }
            else
            {
                lblResult.Text = "The selected text is not a valid date.";
                lblResult.ForeColor = Color.Red;
            }
        }
    }
}