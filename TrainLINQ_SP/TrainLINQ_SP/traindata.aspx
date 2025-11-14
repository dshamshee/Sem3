<%@ Page Title="Train Data" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="traindata.aspx.cs" Inherits="TrainLINQ_SP.traindata" %>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

   <h3>Train Information Management</h3>
<p>This data is managed using LINQ to SQL and Stored Procedures.</p>

<%-- 1. SEARCH BAR --%>
<div class="form-inline" style="margin-bottom: 15px;">
    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control" placeholder="Search trains..."></asp:TextBox>
    <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click" CssClass="btn btn-info" />
    <asp:Button ID="btnClearSearch" runat="server" Text="Clear" OnClick="btnClearSearch_Click" CssClass="btn btn-default" />
</div>

<%-- 2. MESSAGE LABEL --%>
<asp:Label ID="lblMessage" runat="server" Font-Bold="true" EnableViewState="false" />
<asp:ValidationSummary ID="ValidationSummary1" runat="server" CssClass="alert alert-danger" />
<br />

<%-- 3. THE GRIDVIEW --%>
<asp:GridView ID="GridView1" runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="train_id"
    CssClass="table table-bordered table-striped"
    OnRowEditing="GridView1_RowEditing"
    OnRowUpdating="GridView1_RowUpdating"
    OnRowCancelingEdit="GridView1_RowCancelingEdit"
    OnRowDeleting="GridView1_RowDeleting"
    OnRowCommand="GridView1_RowCommand"
    ShowFooter="True"> <%-- ShowFooter is used for the "Insert" row --%>
    
    <Columns>
        <%-- Command Button Column --%>
        <asp:TemplateField ShowHeader="False">
            <EditItemTemplate>
                <asp:Button ID="btnUpdate" runat="server" CommandName="Update" Text="Update" CssClass="btn btn-xs btn-success" ValidationGroup="EditValidation" />
                <asp:Button ID="btnCancel" runat="server" CommandName="Cancel" Text="Cancel" CssClass="btn btn-xs btn-default" />
            </EditItemTemplate>
            <ItemTemplate>
                <asp:Button ID="btnEdit" runat="server" CommandName="Edit" Text="Edit" CssClass="btn btn-xs btn-primary" />
                <asp:Button ID="btnDelete" runat="server" CommandName="Delete" Text="Delete" CssClass="btn btn-xs btn-danger" OnClientClick="return confirm('Are you sure you want to delete this train?');" />
            </ItemTemplate>
            <FooterTemplate>
                <asp:Button ID="btnInsert" runat="server" CommandName="InsertNew" Text="Insert" CssClass="btn btn-xs btn-success" ValidationGroup="InsertValidation" />
            </FooterTemplate>
        </asp:TemplateField>

        <%-- Data Columns --%>
        <asp:TemplateField HeaderText="Train Name">
            <ItemTemplate><asp:Label ID="lblName" runat="server" Text='<%# Eval("train_name") %>' /></ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditName" runat="server" Text='<%# Bind("train_name") %>' CssClass="form-control" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEditName" ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic" ValidationGroup="EditValidation" />
            </EditItemTemplate>
            <FooterTemplate>
                <asp:TextBox ID="txtNewName" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewName" ErrorMessage="Name is required" ForeColor="Red" Display="Dynamic" ValidationGroup="InsertValidation" />
            </FooterTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Train Type">
            <ItemTemplate><asp:Label ID="lblType" runat="server" Text='<%# Eval("train_type") %>' /></ItemTemplate>
            <EditItemTemplate>
                <asp:TextBox ID="txtEditType" runat="server" Text='<%# Bind("train_type") %>' CssClass="form-control" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtEditType" ErrorMessage="Type is required" ForeColor="Red" Display="Dynamic" ValidationGroup="EditValidation" />
            </EditItemTemplate>
            <FooterTemplate>
                <asp:TextBox ID="txtNewType" runat="server" CssClass="form-control" />
                <asp:RequiredFieldValidator runat="server" ControlToValidate="txtNewType" ErrorMessage="Type is required" ForeColor="Red" Display="Dynamic" ValidationGroup="InsertValidation" />
            </FooterTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Arrival">
            <ItemTemplate><asp:Label ID="lblArrival" runat="server" Text='<%# Eval("arrival_time") %>' /></ItemTemplate>
            <EditItemTemplate><asp:TextBox ID="txtEditArrival" runat="server" Text='<%# Bind("arrival_time") %>' CssClass="form-control" TextMode="Time" /></EditItemTemplate>
            <FooterTemplate><asp:TextBox ID="txtNewArrival" runat="server" CssClass="form-control" TextMode="Time" /></FooterTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Departure">
            <ItemTemplate><asp:Label ID="lblDeparture" runat="server" Text='<%# Eval("departure_time") %>' /></ItemTemplate>
            <EditItemTemplate><asp:TextBox ID="txtEditDeparture" runat="server" Text='<%# Bind("departure_time") %>' CssClass="form-control" TextMode="Time" /></EditItemTemplate>
            <FooterTemplate><asp:TextBox ID="txtNewDeparture" runat="server" CssClass="form-control" TextMode="Time" /></FooterTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="Start Location">
            <ItemTemplate><asp:Label ID="lblStart" runat="server" Text='<%# Eval("start_location") %>' /></ItemTemplate>
            <EditItemTemplate><asp:TextBox ID="txtEditStart" runat="server" Text='<%# Bind("start_location") %>' CssClass="form-control" /></EditItemTemplate>
            <FooterTemplate><asp:TextBox ID="txtNewStart" runat="server" CssClass="form-control" /></FooterTemplate>
        </asp:TemplateField>

        <asp:TemplateField HeaderText="End Location">
            <ItemTemplate><asp:Label ID="lblEnd" runat="server" Text='<%# Eval("end_location") %>' /></ItemTemplate>
            <EditItemTemplate><asp:TextBox ID="txtEditEnd" runat="server" Text='<%# Bind("end_location") %>' CssClass="form-control" /></EditItemTemplate>
            <FooterTemplate><asp:TextBox ID="txtNewEnd" runat="server" CssClass="form-control" /></FooterTemplate>
        </asp:TemplateField>
        
    </Columns>
</asp:GridView>

</asp:Content>
