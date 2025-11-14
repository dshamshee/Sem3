using System.Drawing; // Needed for setting label colors
using System;
//using System.Drawing; // Make sure this is added
using System.Web.UI;

namespace StudentGrades
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // We'll leave this empty
        }

        // This is the event handler for our button
        protected void btnCalculate_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. --- GET INPUTS and VALIDATE ---
                // We use double.TryParse to safely convert text to numbers.
                // This prevents the app from crashing if the user enters "abc".

                double sub1, sub2, sub3, sub4, sub5;

                bool s1Valid = double.TryParse(txtSub1.Text, out sub1);
                bool s2Valid = double.TryParse(txtSub2.Text, out sub2);
                bool s3Valid = double.TryParse(txtSub3.Text, out sub3);
                bool s4Valid = double.TryParse(txtSub4.Text, out sub4);
                bool s5Valid = double.TryParse(txtSub5.Text, out sub5);

                // Check if all inputs were valid numbers
                if (!s1Valid || !s2Valid || !s3Valid || !s4Valid || !s5Valid)
                {
                    ShowError("Error: Please enter valid numbers for all marks.");
                    return;
                }

                // Optional: Check if marks are in a valid range (0-100)
                double[] marks = { sub1, sub2, sub3, sub4, sub5 };
                foreach (double mark in marks)
                {
                    if (mark < 0 || mark > 100)
                    {
                        ShowError("Error: Marks must be between 0 and 100.");
                        return;
                    }
                }

                // 2. --- CALCULATIONS ---
                double total = sub1 + sub2 + sub3 + sub4 + sub5;

                // We divide by 500.0 (not 500) to force decimal/floating-point division
                double percentage = (total / 500.0) * 100;

                // 3. --- GRADING LOGIC ---
                string grade = "";
                if (percentage >= 90)
                {
                    grade = "A+ (Outstanding)";
                }
                else if (percentage >= 80)
                {
                    grade = "A (Excellent)";
                }
                else if (percentage >= 70)
                {
                    grade = "B (Very Good)";
                }
                else if (percentage >= 60)
                {
                    grade = "C (Good)";
                }
                else if (percentage >= 50)
                {
                    grade = "D (Satisfactory)";
                }
                else
                {
                    grade = "F (Fail)";
                }

                // 4. --- DISPLAY RESULTS ---
                ShowSuccess("Calculation Successful!");

                // Format "F2" to show 2 decimal places
                lblTotal.Text = total.ToString("F2") + " / 500";
                lblPercentage.Text = percentage.ToString("F2") + " %";
                lblGrade.Text = grade;

            }
            catch (Exception ex)
            {
                // Catch any other unexpected errors
                ShowError($"An unexpected error occurred: {ex.Message}");
            }
        }

        // --- Helper functions to show messages ---

        private void ShowError(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = Color.Red;

            // Clear previous results
            lblTotal.Text = "";
            lblPercentage.Text = "";
            lblGrade.Text = "";
        }

        private void ShowSuccess(string message)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = Color.Green;
        }
    }
}