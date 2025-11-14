<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CustomValidationDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
        <h3>CustomValidator Demo</h3>
<p>Create a password. It must be between 8 and 16 characters long.</p>
<hr />

<%-- 1. VALIDATION SUMMARY --%>
<asp:ValidationSummary ID="valSummary" runat="server" 
    HeaderText="Please fix the following errors:" 
    CssClass="alert alert-danger" 
    ValidationGroup="MyForm" />

<div class="form-group">
    <asp:Label runat="server" AssociatedControlID="txtPassword">New Password:</asp:Label>
    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" Width="300px"></asp:TextBox>
    
    <%-- 2. VALIDATOR for "EMPTY" --%>
    <%-- It's good practice to use this *with* a CustomValidator. --%>
    <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
        ControlToValidate="txtPassword"
        ErrorMessage="Password is required." ForeColor="Red" Display="Dynamic" 
        ValidationGroup="MyForm" />
    
    <%-- 3. THE CUSTOM VALIDATOR --%>
    <%-- This runs *after* the RequiredFieldValidator passes. --%>
    <asp:CustomValidator ID="cvPasswordLength" runat="server" 
        ControlToValidate="txtPassword"
        ErrorMessage="Password must be 8-16 characters long."
        ForeColor="Red" Display="Dynamic"
        ValidationGroup="MyForm"
        OnServerValidate="cvPasswordLength_ServerValidate" 
        ClientValidationFunction="validatePasswordLength" />
</div>

<br />

<%-- 4. THE SUBMIT BUTTON --%>
<asp:Button ID="btnSubmit" runat="server" Text="Submit" 
    OnClick="btnSubmit_Click" CssClass="btn btn-primary" 
    ValidationGroup="MyForm" />

<br /><br />

<%-- 5. THE SUCCESS MESSAGE LABEL --%>
<asp:Label ID="lblMessage" runat="server" Font-Bold="true" Font-Size="Large"></asp:Label>

<%-- 6. THE CLIENT-SIDE JAVASCRIPT --%>
<%-- This function's name MUST match the "ClientValidationFunction" property above. --%>
<script type="text/javascript">
    // This function is called by the CustomValidator on the client-side (in the browser).
    // 'source' is the validator control itself.
    // 'args' contains the value and the result (IsValid).
    function validatePasswordLength(source, args) {
        
        // Get the length of the text from the textbox
        var len = args.Value.length;

        if (len >= 8 && len <= 16) {
            // It's valid!
            args.IsValid = true;
        } else {
            // It's invalid (too short or too long).
            args.IsValid = false;
        }
    }
</script>
    </main>

</asp:Content>
