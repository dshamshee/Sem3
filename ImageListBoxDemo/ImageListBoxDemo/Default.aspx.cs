using System;
using System.Web.UI;

namespace ImageListBoxDemo
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // This runs only on the *first* load of the page
            if (!IsPostBack)
            {
                // Set a default image when the page first loads
                imgDisplay.ImageUrl = "https://placehold.co/400x300/E0E0E0/black?text=Select+an+Item";
                imgDisplay.AlternateText = "Placeholder image";
            }
        }

        // This method runs when the user changes the selection in the ListBox
        protected void lstItems_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Get the value of the selected item (e.g., "Cat", "Dog")
            string selectedValue = lstItems.SelectedValue;

            // A variable to hold our new image URL
            string newImageUrl = "";

            // Use a switch statement to set the URL based on the selection
            switch (selectedValue)
            {
                case "Cat":
                    newImageUrl = "~/Images/cat.jpg";
                    break;
                case "Dog":
                    newImageUrl = "~/Images/dog.jpeg";
                    break;
                case "Laptop":
                    newImageUrl = "~/Images/laptop.jpg";
                    break;
                case "Tree":
                    newImageUrl = "~/Images/tree.jpg";
                    break;
                default:
                    // Fallback in case something goes wrong
                    newImageUrl = "https://placehold.co/400x300/E0E0E0/black?text=Not+Found";
                    break;
            }

            // Set the Image control's properties
            imgDisplay.ImageUrl = newImageUrl;
            imgDisplay.AlternateText = "Image of a " + selectedValue;
        }
    }
}