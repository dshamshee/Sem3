<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="EmployeeDBDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<h3>Employee Database Operations</h3>
<p>
    Click the buttons in order to run the SQL commands against the database.
</p>
<hr />

<div class="form-group">
    <asp:Button ID="btnStep1" runat="server" Text="Step 1: Create Table & Insert Records" 
        OnClick="btnStep1_Click" CssClass="btn btn-primary" />
    <br /><br />
    
    <asp:Button ID="btnStep2" runat="server" Text="Step 2: Update 'Ansh' to 'Alpesh'" 
        OnClick="btnStep2_Click" CssClass="btn btn-info" />
    <br /><br />
    
    <asp:Button ID="btnStep3" runat="server" Text="Step 3: Show Salary > 10000" 
        OnClick="btnStep3_Click" CssClass="btn btn-success" />
    <br /><br />
    
    <asp:Button ID="btnShowAll" runat="server" Text="Show All Records" 
        OnClick="btnShowAll_Click" CssClass="btn btn-default" />
</div>
<hr />

<%-- This Label will give us feedback --%>
<asp:Label ID="lblMessage" runat="server" Font-Bold="true" Font-Size="Large" />

<%-- This GridView will display the results of our SELECT query --%>
<h4 id="gridTitle" runat="server" visible="false">Query Results:</h4>
<asp:GridView ID="GridView1" runat="server" 
    CssClass="table table-bordered table-striped"
    EmptyDataText="No records to display.">
</asp:GridView>

</asp:Content>
