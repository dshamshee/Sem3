<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="ProductCRUD._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<%-- 
=================================================
 PART 1: SEARCH and MESSAGES
=================================================
--%>
<h3>Product Management</h3>

<%-- Search Bar --%>
<div class="form-inline" style="margin-bottom: 15px;">
    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by product name..."></asp:TextBox>
    <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="btn btn-info" />
    <asp:Button ID="btnClearSearch" runat="server" Text="Clear" OnClick="btnClearSearch_Click" CssClass="btn btn-default" />
</div>

<%-- Message Label --%>
<asp:Label ID="lblMessage" runat="server" Font-Bold="true" EnableViewState="false" />
<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" />


<%-- 
=================================================
 PART 2: THE "DATA SOURCE"
 This connects the database to the ListView.
=================================================
--%>
<asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:ProductDBConnectionString %>"
    
    SelectCommand="SELECT * FROM [product_info]"
    
    UpdateCommand="UPDATE [product_info] SET [ProductName] = @ProductName, [ProductQuantity] = @ProductQuantity, [Price] = @Price WHERE [ProductID] = @ProductID"
    
    DeleteCommand="DELETE FROM [product_info] WHERE [ProductID] = @ProductID"
    
    InsertCommand="INSERT INTO [product_info] ([ProductName], [ProductQuantity], [Price]) VALUES (@ProductName, @ProductQuantity, @Price)"
    
    FilterExpression="ProductName LIKE '%{0}%'"
    
    OnInserted="SqlDataSource1_DataModified"
    OnUpdated="SqlDataSource1_DataModified"
    OnDeleted="SqlDataSource1_DataModified">
    
    <FilterParameters>
        <asp:ControlParameter ControlID="txtSearch" Name="SearchFilter" PropertyName="Text" DefaultValue="%" />
    </FilterParameters>
</asp:SqlDataSource>


<%-- 
=================================================
 PART 3: THE "LISTVIEW"
 This is where all the HTML templates are defined.
=================================================
--%>
<asp:ListView ID="ListView1" runat="server"
    DataSourceID="SqlDataSource1"
    DataKeyNames="ProductID"
    InsertItemPosition="LastItem" 
    OnItemDataBound="ListView1_ItemDataBound">
    
    <%-- 
    1. LayoutTemplate: The outer shell (our table structure).
       The "itemPlaceholder" is where the Item/Edit templates will be rendered.
    --%>
    <LayoutTemplate>
        <table class="table table-bordered table-striped">
            <thead>
                <tr style="background-color: #337ab7; color: white;">
                    <th>Product Name</th>
                    <th>Quantity</th>
                    <th>Price</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:PlaceHolder ID="itemPlaceholder" runat="server" />
            </tbody>
            <tfoot>
                <tr style="background-color: #f9f9f9;">
                    <td colspan="4">
                        <strong>Add New Product:</strong>
                    </td>
                </tr>
                <%-- The InsertItemTemplate will be rendered here --%>
                <asp:PlaceHolder ID="insertItemPlaceholder" runat="server" />
            </tfoot>
        </table>
    </LayoutTemplate>

    <%-- 
    2. ItemTemplate: How each normal row is displayed.
    --%>
    <ItemTemplate>
        <tr>
            <td><%# Eval("ProductName") %></td>
            <td><%# Eval("ProductQuantity") %></td>
            <td><%# Eval("Price", "{0:c}") %></td> <%-- {0:c} formats as currency --%>
            <td>
                <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-xs btn-primary" />
                <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-xs btn-danger" />
            </td>
        </tr>
    </ItemTemplate>

    <%-- 
    3. EditItemTemplate: How a row is displayed when "Edit" is clicked.
    --%>
    <EditItemTemplate>
        <tr style="background-color: #ffffcc;">
            <td>
                <asp:TextBox ID="txtEditName" runat="server" Text='<%# Bind("ProductName") %>' CssClass="form-control" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEditName" ErrorMessage="Name is required." Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
            </td>
            <td>
                <asp:TextBox ID="txtEditQty" runat="server" Text='<%# Bind("ProductQuantity") %>' CssClass="form-control" />
                <asp:CompareValidator runat="server" ControlToValidate="txtEditQty" Operator="DataTypeCheck" Type="Integer" ErrorMessage="Must be a number." Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
            </td>
            <td>
                <asp:TextBox ID="txtEditPrice" runat="server" Text='<%# Bind("Price") %>' CssClass="form-control" />
                <asp:CompareValidator runat="server" ControlToValidate="txtEditPrice" Operator="DataTypeCheck" Type="Currency" ErrorMessage="Must be currency." Display="Dynamic" ForeColor="Red" ValidationGroup="EditGroup" />
            </td>
            <td>
                <asp:Button ID="btnUpdate" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-xs btn-success" ValidationGroup="EditGroup" />
                <asp:Button ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-xs btn-default" />
            </td>
        </tr>
    </EditItemTemplate>
    
    <%-- 
    4. InsertItemTemplate: The "Add New" row.
    --%>
    <InsertItemTemplate>
        <tr style="background-color: #f9f9f9;">
            <td>
                <asp:TextBox ID="txtInsertName" runat="server" Text='<%# Bind("ProductName") %>' CssClass="form-control" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtInsertName" ErrorMessage="Name is required." Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
            </td>
            <td>
                <asp:TextBox ID="txtInsertQty" runat="server" Text='<%# Bind("ProductQuantity") %>' CssClass="form-control" />
                <asp:CompareValidator runat="server" ControlToValidate="txtInsertQty" Operator="DataTypeCheck" Type="Integer" ErrorMessage="Must be a number." Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
            </td>
            <td>
                <asp:TextBox ID="txtInsertPrice" runat="server" Text='<%# Bind("Price") %>' CssClass="form-control" />
                <asp:CompareValidator runat="server" ControlToValidate="txtInsertPrice" Operator="DataTypeCheck" Type="Currency" ErrorMessage="Must be currency." Display="Dynamic" ForeColor="Red" ValidationGroup="InsertGroup" />
            </td>
            <td>
                <asp:Button ID="btnInsert" runat="server" CommandName="Insert" Text="Insert" CssClass="btn btn-xs btn-success" ValidationGroup="InsertGroup" />
                <asp:Button ID="btnCancelInsert" runat="server" CommandName="Cancel" Text="Clear" CssClass="btn btn-xs btn-default" />
            </td>
        </tr>
    </InsertItemTemplate>

</asp:ListView>

</asp:Content>
