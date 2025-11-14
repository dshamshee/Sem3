using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Drawing; // For setting label colors

namespace StudentCRUD
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        // --- INSERT (CREATE) ---
        // This runs when you click "Save Student"
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                // Our <InsertParameters> in the .aspx page are already linked.
                // We just need to call the Insert() method.
                SqlDataSource1.Insert();

                // Show a success message
                lblMessage.Text = " Student saved successfully!";
                lblMessage.ForeColor = Color.Green;

                // Refresh the grid to show the new student
                GridView1.DataBind();

                // Clear the form for the next entry
                ClearForm();
            }
            catch (Exception ex)
            {
                // Show an error message
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = Color.Red;
            }
        }

        // --- SEARCH ---
        // This runs when you click "Search"
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            // The SqlDataSource's FilterExpression is already linked to txtSearch.
            // We just need to re-bind the GridView to apply the filter.
            GridView1.DataBind();
        }

        // --- CLEAR SEARCH ---
        // This runs when you click "Clear"
        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            // Re-bind the GridView to show all records again
            GridView1.DataBind();
        }

        // --- HELPER METHOD ---
        // A helper function to clear the form fields
        private void ClearForm()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtDOB.Text = "";
            txtEmail.Text = "";
            txtContact.Text = "";
            txtAddress.Text = "";
            txtCity.Text = "";
            txtPinCode.Text = "";
            rblGender.ClearSelection();
        }
    }
}