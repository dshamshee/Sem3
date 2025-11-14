<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="XmlReadWriteDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
<h3>Write to XML File</h3>
<p>Enter details below and click "Save" to add a new contact to the XML file.</p>

<div class="form-horizontal">
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtName" CssClass="col-md-2 control-label">Name:</asp:Label>
        <div class="col-md-3">
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
        </div>
    </div>
    <div class="form-group">
        <asp:Label runat="server" AssociatedControlID="txtEmail" CssClass="col-md-2 control-label">Email:</asp:Label>
        <div class="col-md-3">
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" />
        </div>
    </div>
    <div class="form-group">
        <div class="col-md-offset-2 col-md-10">
            <asp:Button ID="btnWrite" runat="server" Text="Save to XML" OnClick="btnWrite_Click" CssClass="btn btn-primary" />
        </div>
    </div>
</div>

<hr />

<h3>Read from XML File</h3>
<p>The data below is being read directly from <strong>Contacts.xml</strong>.</p>

<asp:Label ID="lblMessage" runat="server" Font-Bold="true" EnableViewState="false" />

<asp:GridView ID="GridView1" runat="server"
    CssClass="table table-bordered table-striped"
    EmptyDataText="No data found in XML file.">
</asp:GridView>

</asp:Content>
