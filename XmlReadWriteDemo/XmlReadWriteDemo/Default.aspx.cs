using System;
using System.Drawing;
using System.Linq;
using System.Web.UI;
using System.Xml.Linq; // This is the main one for LINQ to XML

namespace XmlReadWriteDemo
{
    public partial class _Default : Page
    {
        // Class-level variable to hold the path to our XML file
        private string xmlFilePath;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Get the physical path to the file in App_Data
            xmlFilePath = Server.MapPath("~/App_Data/Contacts.xml");

            if (!IsPostBack)
            {
                // Load and display the data when the page first loads
                BindGrid();
            }
        }

        // --- WRITE DATA ---
        protected void btnWrite_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Load the existing XML document
                XDocument doc = XDocument.Load(xmlFilePath);

                // 2. Create the new <Contact> element
                XElement newContact = new XElement("Contact",
                    new XElement("Name", txtName.Text),
                    new XElement("Email", txtEmail.Text)
                );

                // 3. Add the new element to the root (<Contacts>)
                doc.Root.Add(newContact);

                // 4. Save the document back to the file
                doc.Save(xmlFilePath);

                // 5. Show success and refresh the grid
                ShowMessage("Contact saved successfully!", Color.Green);
                BindGrid();
                ClearForm();
            }
            catch (Exception ex)
            {
                ShowMessage("Error: " + ex.Message, Color.Red);
            }
        }

        // --- READ DATA ---
        private void BindGrid()
        {
            try
            {
                // 1. Load the XML document
                XDocument doc = XDocument.Load(xmlFilePath);

                // 2. Use a LINQ query to select all <Contact> elements
                //    and transform them into an object
                var contacts = from contact in doc.Descendants("Contact")
                               select new
                               {
                                   Name = contact.Element("Name").Value,
                                   Email = contact.Element("Email").Value
                               };

                // 3. Bind the query result to the GridView
                GridView1.DataSource = contacts.ToList();
                GridView1.DataBind();
            }
            catch (Exception ex)
            {
                ShowMessage("Error reading XML: " + ex.Message, Color.Red);
            }
        }

        // --- Helper Methods ---
        private void ClearForm()
        {
            txtName.Text = "";
            txtEmail.Text = "";
        }

        private void ShowMessage(string message, Color color)
        {
            lblMessage.Text = message;
            lblMessage.ForeColor = color;
        }
    }
}