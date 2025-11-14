using System;
using System.Configuration; // To read the Web.config
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Web.UI;

namespace EmployeeDBDemo
{
    public partial class _Default : Page
    {
        // Get the connection string we saved in Web.config
        string connStr = ConfigurationManager.ConnectionStrings["EmployeeConnectionString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // We can leave this empty
        }

        // --- BUTTON 1: CREATE and INSERT ---
        protected void btnStep1_Click(object sender, EventArgs e)
        {
            // We will drop the table first so this button can be run multiple times
            string sqlCommand = @"
            DROP TABLE IF EXISTS employee;

            CREATE TABLE employee (
                 dept_id     INT,
                 Name        NVARCHAR(20),
                 DOJ         DATETIME,
                 Salary      FLOAT,
                 Designation NVARCHAR(30)
            );

            -- Insert the records
            INSERT INTO employee (dept_id, Name, DOJ, Salary, Designation) VALUES
            (10, 'Ansh', '2023-01-15', 8000, 'Trainee'),
            (10, 'Riya', '2022-05-10', 12000, 'Developer'),
            (20, 'Kunal', '2021-11-01', 15000, 'Sr. Developer'),
            (20, 'Meera', '2023-03-20', 9000, 'HR Intern');
        ";

            try
            {
                // Run the combined SQL command
                RunNonQuery(sqlCommand);
                lblMessage.Text = "Success: Table 'employee' created and records inserted.";
                lblMessage.ForeColor = Color.Green;

                // Show all data in the grid
                BindGrid("SELECT * FROM employee");
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = Color.Red;
            }
        }

        // --- BUTTON 2: UPDATE ---
        protected void btnStep2_Click(object sender, EventArgs e)
        {
            string sqlCommand = "UPDATE employee SET Name = 'Alpesh' WHERE Name = 'Ansh';";

            try
            {
                int rowsAffected = RunNonQuery(sqlCommand);
                lblMessage.Text = $"Success: {rowsAffected} row(s) updated. 'Ansh' is now 'Alpesh'.";
                lblMessage.ForeColor = Color.Blue;

                // Refresh the grid to show the change
                BindGrid("SELECT * FROM employee");
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = Color.Red;
            }
        }

        // --- BUTTON 3: SELECT > 10000 ---
        protected void btnStep3_Click(object sender, EventArgs e)
        {
            string sqlCommand = "SELECT * FROM employee WHERE Salary > 10000;";

            try
            {
                BindGrid(sqlCommand);
                lblMessage.Text = "Success: Displaying records with salary > 10,000.";
                lblMessage.ForeColor = Color.Green;
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error: " + ex.Message;
                lblMessage.ForeColor = Color.Red;
            }
        }

        // --- HELPER BUTTON: Show All ---
        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            BindGrid("SELECT * FROM employee");
            lblMessage.Text = "Displaying all records.";
            lblMessage.ForeColor = Color.Gray;
        }

        // --- HELPER METHOD 1: RunNonQuery ---
        // This helper runs commands that don't return data (CREATE, INSERT, UPDATE)
        private int RunNonQuery(string sql)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlCommand cmd = new SqlCommand(sql, conn))
                {
                    conn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();
                    return rowsAffected;
                }
            }
        }

        // --- HELPER METHOD 2: BindGrid ---
        // This helper runs a SELECT query and binds the result to our GridView
        private void BindGrid(string sql)
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                using (SqlDataAdapter sda = new SqlDataAdapter(sql, conn))
                {
                    DataTable dt = new DataTable();
                    sda.Fill(dt); // Fill the DataTable with data from the query

                    // Bind the DataTable to the GridView
                    GridView1.DataSource = dt;
                    GridView1.DataBind();

                    gridTitle.Visible = true;
                }
            }
        }
    }
}