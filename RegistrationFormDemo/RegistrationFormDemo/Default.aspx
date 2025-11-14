<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="RegistrationFormDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <h3>Registration Form</h3>
<p>Please fill out the details below.</p>
<hr />

<%-- We use the Bootstrap grid for a 2-column layout --%>
<div class="row">
    <%-- COLUMN 1 --%>
    <div class="col-md-6">
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtName">Full Name:</asp:Label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtDob">Date of Birth:</asp:Label>
            <asp:TextBox ID="txtDob" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server">Gender:</asp:Label>
            <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
                <asp:ListItem>Other</asp:ListItem>
            </asp:RadioButtonList>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtEmail">Email ID:</asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtContact">Contact No:</asp:Label>
            <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" TextMode="Phone"></asp:TextBox>
        </div>
    </div>
    
    <%-- COLUMN 2 --%>
    <div class="col-md-6">
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtAddress">Address:</asp:Label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtCity">City:</asp:Label>
            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtPinCode">Pin Code:</asp:Label>
            <asp:TextBox ID="txtPinCode" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server">Hobbies:</asp:Label>
            <asp:CheckBoxList ID="cblHobbies" runat="server">
                <asp:ListItem>Reading</asp:ListItem>
                <asp:ListItem>Sports</asp:ListItem>
                <asp:ListItem>Music</asp:ListItem>
                <asp:ListItem>Traveling</asp:ListItem>
            </asp:CheckBoxList>
        </div>
    </div>
</div>

<%-- SUBMIT BUTTON --%>
<div class="row">
    <div class="col-md-12" style="margin-top: 15px;">
        <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" CssClass="btn btn-primary btn-lg" />
    </div>
</div>

<hr />

<%-- 
  SUMMARY PANEL
  This panel is hidden by default (Visible="false").
  We will make it visible from C# when the button is clicked.
--%>
<asp:Panel ID="pnlSummary" runat="server" Visible="false" CssClass="panel panel-success">
    <div class="panel-heading">
        <h3 class="panel-title">Registration Successful!</h3>
    </div>
    <div class="panel-body" style="font-size: 1.1em;">
        <h4>Your Submitted Details:</h4>
        <p><strong>Name:</strong> <asp:Label ID="lblSummaryName" runat="server"></asp:Label></p>
        <p><strong>Date of Birth:</strong> <asp:Label ID="lblSummaryDob" runat="server"></asp:Label></p>
        <p><strong>Gender:</strong> <asp:Label ID="lblSummaryGender" runat="server"></asp:Label></p>
        <p><strong>Email:</strong> <asp:Label ID="lblSummaryEmail" runat="server"></asp:Label></p>
        <p><strong>Contact No:</strong> <asp:Label ID="lblSummaryContact" runat="server"></asp:Label></p>
        <p><strong>Address:</strong> <asp:Label ID="lblSummaryAddress" runat="server"></asp:Label></p>
        <p><strong>City:</strong> <asp:Label ID="lblSummaryCity" runat="server"></asp:Label></p>
        <p><strong>Pin Code:</strong> <asp:Label ID="lblSummaryPin" runat="server"></asp:Label></p>
        <p><strong>Hobbies:</strong> <asp:Label ID="lblSummaryHobbies" runat="server"></asp:Label></p>
    </div>
</asp:Panel>
    </main>

</asp:Content>
