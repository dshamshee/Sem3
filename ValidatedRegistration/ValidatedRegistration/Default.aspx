<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ValidatedRegistration._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <h3>Registration Form with Validation</h3>
<p>Please fill out the details below. All fields are required.</p>
<hr />

<%-- 
  1. VALIDATION SUMMARY
  This control will display a summary of all validation errors at the top.
  We set ValidationGroup="RegForm" to link it to our button and validators.
--%>
<asp:ValidationSummary ID="valSummary" runat="server" 
    HeaderText="Please fix the following errors:" 
    CssClass="alert alert-danger" 
    ValidationGroup="RegForm" />

<%-- We use the Bootstrap grid for a 2-column layout --%>
<div class="row">
    <%-- COLUMN 1 --%>
    <div class="col-md-6">
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtName">Full Name:</asp:Label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtName" 
                ErrorMessage="Name is required." ForeColor="Red" Display="Dynamic" 
                ValidationGroup="RegForm" />
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtDob">Date of Birth:</asp:Label>
            <asp:TextBox ID="txtDob" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtDob" 
                ErrorMessage="Date of Birth is required." ForeColor="Red" Display="Dynamic" 
                ValidationGroup="RegForm" />
            <asp:CompareValidator runat="server" ControlToValidate="txtDob" Operator="DataTypeCheck"
                Type="Date" ErrorMessage="Please enter a valid date." ForeColor="Red" 
                Display="Dynamic" ValidationGroup="RegForm" />
        </div>
        <div class="form-group">
            <asp:Label runat="server">Gender:</asp:Label>
            <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
                <asp:ListItem>Other</asp:ListItem>
            </asp:RadioButtonList>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="rblGender" 
                ErrorMessage="Gender is required." ForeColor="Red" Display="Dynamic" 
                InitialValue="" ValidationGroup="RegForm" />
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtEmail">Email ID:</asp:Label>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEmail" 
                ErrorMessage="Email is required." ForeColor="Red" Display="Dynamic" 
                ValidationGroup="RegForm" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtEmail" 
                ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                ErrorMessage="Please enter a valid email format." ForeColor="Red" 
                Display="Dynamic" ValidationGroup="RegForm" />
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtContact">Contact No (10 digits):</asp:Label>
            <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" TextMode="Phone"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtContact" 
                ErrorMessage="Contact No is required." ForeColor="Red" Display="Dynamic" 
                ValidationGroup="RegForm" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtContact" 
                ValidationExpression="^\d{10}$" ErrorMessage="Must be 10 digits." 
                ForeColor="Red" Display="Dynamic" ValidationGroup="RegForm" />
        </div>
    </div>
    
    <%-- COLUMN 2 --%>
    <div class="col-md-6">
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtAddress">Address:</asp:Label>
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtAddress" 
                ErrorMessage="Address is required." ForeColor="Red" Display="Dynamic" 
                ValidationGroup="RegForm" />
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtCity">City:</asp:Label>
            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtCity" 
                ErrorMessage="City is required." ForeColor="Red" Display="Dynamic" 
                ValidationGroup="RegForm" />
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtPinCode">Pin Code (6 digits):</asp:Label>
            <asp:TextBox ID="txtPinCode" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server" ControlToValidate="txtPinCode" 
                ErrorMessage="Pin Code is required." ForeColor="Red" Display="Dynamic" 
                ValidationGroup="RegForm" />
            <asp:RegularExpressionValidator runat="server" ControlToValidate="txtPinCode" 
                ValidationExpression="^\d{6}$" ErrorMessage="Must be 6 digits." 
                ForeColor="Red" Display="Dynamic" ValidationGroup="RegForm" />
        </div>
        <div class="form-group">
            <asp:Label runat="server">Hobbies:</asp:Label>
            <asp:CheckBoxList ID="cblHobbies" runat="server">
                <asp:ListItem>Reading</asp:ListItem>
                <asp:ListItem>Sports</asp:ListItem>
                <asp:ListItem>Music</asp:ListItem>
                <asp:ListItem>Traveling</asp:ListItem>
            </asp:CheckBoxList>
            <%-- Note: Validation for CheckBoxList is more complex; we'll skip it for this demo. --%>
        </div>
    </div>
</div>

<%-- 2. VALIDATE BUTTON --%>
<div class="row">
    <div class="col-md-12" style="margin-top: 15px;">
        <asp:Button ID="btnValidate" runat="server" Text="Validate & Register" 
            OnClick="btnValidate_Click" CssClass="btn btn-primary btn-lg" 
            ValidationGroup="RegForm" />
    </div>
</div>

<hr />

<%-- 
  3. SUMMARY PANEL
  This panel is hidden by default (Visible="false").
  We will only show it if Page.IsValid is true in our C# code.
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
