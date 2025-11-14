using System.Configuration; // To read the Web.config file
using System;
using System.Drawing;
using System.Linq;
using System.Web.UI.WebControls;
using System.Data.Linq; // Required for LINQ to SQL
using System.Configuration; // To read the Web.config file

namespace TrainLINQ_SP
{
    // The name 'TrainDataDataContext' comes from your 'TrainData.dbml' file
    public partial class traindata : System.Web.UI.Page
    {
        // Helper function to create the DataContext
        private TrainDataDataContext GetDataContext()
        {
            // Get the connection string from Web.config using the name you found
            string connStr = ConfigurationManager.ConnectionStrings["train_masterConnectionString"].ConnectionString;

            // Pass the connection string to the constructor
            return new TrainDataDataContext(connStr);
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindGrid(); // Bind the grid on initial load
            }
        }

        // --- VIEW / BIND DATA ---
        private void BindGrid(string searchTerm = null)
        {
            try
            {
                TrainDataDataContext db = GetDataContext();

                if (string.IsNullOrWhiteSpace(searchTerm))
                {
                    // Use the "SelectAll" SP
                    GridView1.DataSource = db.sp_SelectAllTrains();
                }
                else
                {
                    // Use the "Search" SP
                    GridView1.DataSource = db.sp_SearchTrains(searchTerm);
                }
                GridView1.DataBind();
                lblMessage.Text = "";
            }
            catch (Exception ex)
            {
                ShowError("Error loading data: " + ex.Message);
            }
        }

        // --- SEARCH ---
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            BindGrid(txtSearch.Text);
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            BindGrid();
        }

        // --- INSERT ---
        // Fired when the "InsertNew" command is clicked in the footer
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "InsertNew")
            {
                // Find all the controls in the GridView's FooterRow
                TextBox txtNewName = (TextBox)GridView1.FooterRow.FindControl("txtNewName");
                TextBox txtNewType = (TextBox)GridView1.FooterRow.FindControl("txtNewType");
                TextBox txtNewArrival = (TextBox)GridView1.FooterRow.FindControl("txtNewArrival");
                TextBox txtNewDeparture = (TextBox)GridView1.FooterRow.FindControl("txtNewDeparture");
                TextBox txtNewStart = (TextBox)GridView1.FooterRow.FindControl("txtNewStart");
                TextBox txtNewEnd = (TextBox)GridView1.FooterRow.FindControl("txtNewEnd");

                try
                {
                    TrainDataDataContext db = GetDataContext();

                    // Call the Insert SP directly (as mapped in the .dbml designer)
                    db.sp_InsertTrain(
                        txtNewName.Text,
                        txtNewType.Text,
                        ParseTime(txtNewArrival.Text),
                        ParseTime(txtNewDeparture.Text),
                        txtNewStart.Text,
                        txtNewEnd.Text
                    );

                    // Note: We don't need SubmitChanges() for calling SPs *directly*.
                    // But if we used the .dbml override, we would. Let's do that instead, it's cleaner.

                    // --- ALTERNATIVE CLEANER METHOD (if overrides are set) ---
                    // train_info newTrain = new train_info();
                    // newTrain.train_name = txtNewName.Text;
                    // ... (set all properties) ...
                    // db.train_infos.InsertOnSubmit(newTrain);
                    // db.SubmitChanges();
                    // --- End of cleaner method ---

                    ShowSuccess("Train inserted successfully!");
                    BindGrid();
                }
                catch (Exception ex)
                {
                    ShowError("Error inserting: " + ex.Message);
                }
            }
        }

        // --- UPDATE ---
        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            try
            {
                // Get the controls from the row in Edit Mode
                TextBox txtEditName = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditName");
                TextBox txtEditType = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditType");
                TextBox txtEditArrival = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditArrival");
                TextBox txtEditDeparture = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditDeparture");
                TextBox txtEditStart = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditStart");
                TextBox txtEditEnd = (TextBox)GridView1.Rows[e.RowIndex].FindControl("txtEditEnd");

                // Get the Primary Key (train_id)
                int trainID = (int)GridView1.DataKeys[e.RowIndex].Value;

                TrainDataDataContext db = GetDataContext();

                // Call the Update SP directly
                db.sp_UpdateTrain(
                    trainID,
                    txtEditName.Text,
                    txtEditType.Text,
                    ParseTime(txtEditArrival.Text),
                    ParseTime(txtEditDeparture.Text),
                    txtEditStart.Text,
                    txtEditEnd.Text
                );

                // Exit Edit Mode
                GridView1.EditIndex = -1;
                ShowSuccess("Train updated successfully!");
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowError("Error updating: " + ex.Message);
            }
        }

        // --- DELETE ---
        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            try
            {
                // Get the Primary Key (train_id)
                int trainID = (int)GridView1.DataKeys[e.RowIndex].Value;

                TrainDataDataContext db = GetDataContext();

                // Call the Delete SP directly
                db.sp_DeleteTrain(trainID);

                ShowSuccess("Train deleted successfully!");
                BindGrid();
            }
            catch (Exception ex)
            {
                ShowError("Error deleting: " + ex.Message);
            }
        }

        // --- GridView Event Handlers ---
        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            BindGrid();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            BindGrid();
        }

        // --- Helper Methods ---
        private void ShowError(string msg)
        {
            lblMessage.Text = msg;
            lblMessage.ForeColor = Color.Red;
        }

        private void ShowSuccess(string msg)
        {
            lblMessage.Text = msg;
            lblMessage.ForeColor = Color.Green;
        }

        // Helper to safely parse TIME from a textbox
        private TimeSpan? ParseTime(string time)
        {
            if (string.IsNullOrWhiteSpace(time))
            {
                return null;
            }
            return TimeSpan.Parse(time);
        }
    }
}