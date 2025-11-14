<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ImageListBoxDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="row">
    <%-- Column for the ListBox --%>
    <div class="col-md-4">
        <h3>Select an Item</h3>
        <p>Click an item to see its image.</p>
        
        <%-- 
          Key Properties:
          1. AutoPostBack="true": This is critical. It tells the page to 
             post back to the server as soon as the selection changes.
          2. OnSelectedIndexChanged="lstItems_SelectedIndexChanged": This is
             the C# method that will run after the postback.
        --%>
        <asp:ListBox ID="lstItems" runat="server" 
            AutoPostBack="true" 
            OnSelectedIndexChanged="lstItems_SelectedIndexChanged"
            CssClass="form-control" 
            Height="200px">
            
            <%-- We add our list items directly here --%>
            <asp:ListItem Value="Cat">Cat</asp:ListItem>
            <asp:ListItem Value="Dog">Dog</asp:ListItem>
            <asp:ListItem Value="Laptop">Laptop</asp:ListItem>
            <asp:ListItem Value="Tree">Tree</asp:ListItem>
            
        </asp:ListBox>
    </div>
    
    <%-- Column for the Image --%>
    <div class="col-md-8">
        <h3>Image Preview</h3>
        
        <%-- 
          This is our Image control. 
          We set some simple styles to keep it from being too big.
        --%>
        <asp:Image ID="imgDisplay" runat="server" 
            style="max-width: 400px; max-height: 400px; border: 1px solid #ccc; padding: 5px;" 
            AlternateText="Select an item to view its image" />
    </div>
</div>

</asp:Content>
