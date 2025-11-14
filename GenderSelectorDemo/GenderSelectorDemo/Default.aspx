<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="GenderSelectorDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<h3>Select Your Gender</h3>
<p>The text will update automatically when you make a selection.</p>

<div class="form-group">
    <%-- 
      Key Properties:
      1. GroupName="GenderGroup": This links the two buttons, so only one 
         can be selected at a time.
      2. AutoPostBack="true": This tells the page to "post back" (refresh and
         run C# code) as soon as the button is clicked.
      3. OnCheckedChanged="Gender_CheckedChanged": This is the C# method that
         will run when the selection changes.
    --%>
    
    <asp:RadioButton ID="rbMale" runat="server" 
        Text="Male" 
        GroupName="GenderGroup" 
        AutoPostBack="true" 
        OnCheckedChanged="Gender_CheckedChanged" />
    <br />
    <asp:RadioButton ID="rbFemale" runat="server" 
        Text="Female" 
        GroupName="GenderGroup" 
        AutoPostBack="true" 
        OnCheckedChanged="Gender_CheckedChanged" />
</div>

<hr />

<%-- This Label will display the result --%>
<div style="font-size: 1.5em; margin-top: 20px;">
    <strong>Selected Gender: </strong>
    <asp:Label ID="lblSelectedGender" runat="server" ForeColor="DarkBlue" Font-Bold="true"></asp:Label>
</div>

</asp:Content>
