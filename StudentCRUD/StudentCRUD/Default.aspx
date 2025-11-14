<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="StudentCRUD._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <%-- 
=================================================
 PART 1: THE "INSERT" FORM
=================================================
--%>
<h3>Add New Student</h3>
<div class="form-horizontal">
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtFirstName" CssClass="col-md-2 control-label">First Name</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtLastName" CssClass="col-md-2 control-label">Last Name</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtDOB" CssClass="col-md-2 control-label">Date of Birth</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtDOB" runat="server" CssClass="form-control" TextMode="Date" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtEmail" CssClass="col-md-2 control-label">Email</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtContact" CssClass="col-md-2 control-label">Contact No</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtContact" runat="server" CssClass="form-control" TextMode="Phone" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" CssClass="col-md-2 control-label">Gender</asp:Label>
        <div class="col-md-4">
            <asp:RadioButtonList ID="rblGender" runat="server" RepeatDirection="Horizontal">
                <asp:ListItem>Male</asp:ListItem>
                <asp:ListItem>Female</asp:ListItem>
            </asp:RadioButtonList>
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtAddress" CssClass="col-md-2 control-label">Address</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtCity" CssClass="col-md-2 control-label">City</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtPinCode" CssClass="col-md-2 control-label">Pin Code</asp:Label>
        <div class="col-md-4">
            <asp:TextBox ID="txtPinCode" runat="server" CssClass="form-control" />
        </div>
    </div>
    <div class="form-group">
        <div class="col-md-offset-2 col-md-10">
            <asp:Button ID="btnSave" runat="server" Text="Save Student" OnClick="btnSave_Click" CssClass="btn btn-primary" />
            <asp:Label ID="lblMessage" runat="server" EnableViewState="false" />
        </div>
    </div>
</div>

<hr />

<%-- 
=================================================
 PART 2: THE "DATA SOURCE"
 This is the magic component that connects our
 database to our GridView.
=================================================
--%>
<asp:SqlDataSource ID="SqlDataSource1" runat="server"
    ConnectionString="<%$ ConnectionStrings:StudentDBConnectionString %>"
    
    SelectCommand="SELECT * FROM [stud_registration]"
    
    UpdateCommand="UPDATE [stud_registration] SET [FirstName] = @FirstName, [LastName] = @LastName, [DOB] = @DOB, [Email] = @Email, [Contact] = @Contact, [Gender] = @Gender, [Address] = @Address, [City] = @City, [PinCode] = @PinCode WHERE [StudentID] = @StudentID"
    
    DeleteCommand="DELETE FROM [stud_registration] WHERE [StudentID] = @StudentID"
    
    InsertCommand="INSERT INTO [stud_registration] ([FirstName], [LastName], [DOB], [Email], [Contact], [Gender], [Address], [City], [PinCode]) VALUES (@FirstName, @LastName, @DOB, @Email, @Contact, @Gender, @Address, @City, @PinCode)"
    
    FilterExpression="FirstName LIKE '%{0}%' OR LastName LIKE '%{0}%' OR Email LIKE '%{0}%'" ProviderName="<%$ ConnectionStrings:StudentDBConnectionString.ProviderName %>">
    
    <%-- Parameters for the INSERT command, linked to our form controls --%>
    <InsertParameters>
        <asp:Parameter Name="FirstName" Type="String" />
        <asp:Parameter Name="LastName" Type="String" />
        <asp:Parameter DbType="Date" Name="DOB" />
        <asp:Parameter Name="Email" Type="String" />
        <asp:Parameter Name="Contact" Type="String" />
        <asp:Parameter Name="Gender" Type="String" />
        <asp:Parameter Name="Address" Type="String" />
        <asp:Parameter Name="City" Type="String" />
        <asp:Parameter Name="PinCode" Type="String" />
    </InsertParameters>
    
    <%-- Parameter for the FILTER (Search) expression, linked to our search box --%>
    <DeleteParameters>
        <asp:Parameter Name="StudentID" Type="Int32" />
    </DeleteParameters>
    <FilterParameters>
        <asp:ControlParameter ControlID="txtSearch" Name="SearchFilter" PropertyName="Text" />
    </FilterParameters>
    
    <UpdateParameters>
        <asp:Parameter Name="FirstName" Type="String" />
        <asp:Parameter Name="LastName" Type="String" />
        <asp:Parameter DbType="Date" Name="DOB" />
        <asp:Parameter Name="Email" Type="String" />
        <asp:Parameter Name="Contact" Type="String" />
        <asp:Parameter Name="Gender" Type="String" />
        <asp:Parameter Name="Address" Type="String" />
        <asp:Parameter Name="City" Type="String" />
        <asp:Parameter Name="PinCode" Type="String" />
        <asp:Parameter Name="StudentID" Type="Int32" />
    </UpdateParameters>
    
</asp:SqlDataSource>


<%-- 
=================================================
 PART 3: THE "SEARCH" and "VIEW" GRID
=================================================
--%>
<h3>Student Records</h3>

<%-- Search Bar --%>
<div class="form-inline" style="margin-bottom: 15px;">
    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search by name or email..."></asp:TextBox>
    <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="btn btn-info" />
    <asp:Button ID="btnClearSearch" runat="server" Text="Clear" OnClick="btnClearSearch_Click" CssClass="btn btn-default" />
</div>

<%-- GridView for View, Update, Delete --%>
<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="StudentID"
    DataSourceID="SqlDataSource1"
    AllowPaging="True"
    CssClass="table table-bordered table-striped"
    AutoGenerateEditButton="True"
    AutoGenerateDeleteButton="True">
    
    <Columns>
        <%-- We only bind columns we want to see. StudentID is the key but is hidden. --%>
        <asp:BoundField DataField="StudentID" HeaderText="StudentID" SortExpression="StudentID" InsertVisible="False" ReadOnly="True" />
        <asp:BoundField DataField="FirstName" HeaderText="FirstName" SortExpression="FirstName" />
        <asp:BoundField DataField="LastName" HeaderText="LastName" SortExpression="LastName" />
        <asp:BoundField DataField="DOB" HeaderText="DOB" SortExpression="DOB" />
        <asp:BoundField DataField="Email" HeaderText="Email" SortExpression="Email" />
        <asp:BoundField DataField="Contact" HeaderText="Contact" SortExpression="Contact" />
        <asp:BoundField DataField="Gender" HeaderText="Gender" SortExpression="Gender" />
        <asp:BoundField DataField="Address" HeaderText="Address" SortExpression="Address" />
        <asp:BoundField DataField="City" HeaderText="City" SortExpression="City" />
        <asp:BoundField DataField="PinCode" HeaderText="PinCode" SortExpression="PinCode" />
    </Columns>
    
</asp:GridView>

</asp:Content>
