<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="MasterPageDemo.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Contact Us</h2>
    <h3>This is our "Contact" page.</h3>
    <address>
        123 Main Street<br />
        Anytown, USA 12345<br />
        <abbr title="Phone">P:</abbr>
        555.010.0101
    </address>

    <address>
        <strong>Support:</strong>   <a href="mailto:Support@example.com">Support@example.com</a>
    </address>

</asp:Content>