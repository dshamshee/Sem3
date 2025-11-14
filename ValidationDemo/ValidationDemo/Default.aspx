<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ValidationDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <h3>RequiredFieldValidator Demo</h3>
<p>The form will not submit until you enter a name.</p>

<div class="form-group">
    <asp:Label runat="server" AssociatedControlID="txtName">Enter Your Name:</asp:Label>
    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Width="300px"></asp:TextBox>
</div>

<%-- 
  1. THE VALIDATOR CONTROL
  Key Properties:
  - ControlToValidate="txtName": This links the validator to the TextBox.
  - ErrorMessage="Name is required.": This is the text that will appear.
  - ForeColor="Red": Makes the error message red.
  - Display="Dynamic": Prevents the control from taking up space when it's hidden.
--%>
<asp:RequiredFieldValidator ID="rfvName" runat="server" 
    ControlToValidate="txtName"
    ErrorMessage="Name is required."
    ForeColor="Red" 
    Display="Dynamic">
</asp:RequiredFieldValidator>

<br /><br />

<%-- 2. THE SUBMIT BUTTON --%>
<asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" CssClass="btn btn-primary" />

<br /><br />

<%-- 3. THE SUCCESS MESSAGE LABEL --%>
<asp:Label ID="lblMessage" runat="server" Font-Bold="true" Font-Size="Large"></asp:Label>
    </main>

</asp:Content>
