using System;
using System.Web.UI;
using System.Web.UI.WebControls; // Needed for ListView
using System.Drawing; // For setting label colors

namespace ProductCRUD
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        // --- SEARCH ---
        // This runs when you click "Search"
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            // The SqlDataSource's FilterExpression is already linked to txtSearch.
            // We just need to re-bind the ListView to apply the filter.
            ListView1.DataBind();
        }

        // --- CLEAR SEARCH ---
        // This runs when you click "Clear"
        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            // Re-bind the ListView to show all records again
            ListView1.DataBind();
        }

        // --- DISPLAY MESSAGES ---
        // This single method is called after any Insert, Update, or Delete
        protected void SqlDataSource1_DataModified(object sender, SqlDataSourceStatusEventArgs e)
        {
            if (e.Exception != null)
            {
                // An error occurred
                lblMessage.Text = "Database error: " + e.Exception.Message;
                lblMessage.ForeColor = Color.Red;
                e.ExceptionHandled = true; // Prevents the page from crashing
            }
            else
            {
                // Success!
                lblMessage.Text = "Operation completed successfully!";
                lblMessage.ForeColor = Color.Green;
            }
        }

        // This event fires when the Delete button is clicked
        protected void ListView1_ItemDataBound(object sender, ListViewItemEventArgs e)
        {
            // Find the delete button in the ItemTemplate
            Button btnDelete = e.Item.FindControl("btnDelete") as Button;
            if (btnDelete != null)
            {
                // Add a JavaScript confirmation pop-up
                btnDelete.OnClientClick = "return confirm('Are you sure you want to delete this product?');";
            }
        }
    }
}