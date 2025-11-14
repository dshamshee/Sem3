<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="CookieDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <main>
       <h3>Permanent Cookie Demo</h3>
<p>
    When you enter your name and click 'Save', we will store it in a permanent cookie.
    <br />
    Close your browser and re-open this page to see it automatically load.
</p>
<hr />

<div class="form-group">
    <asp:Label runat="server" AssociatedControlID="txtName">Enter Your Name:</asp:Label>
    <br />
    <asp:TextBox ID="txtName" runat="server" CssClass="form-control" Width="300px"></asp:TextBox>
</div>

<div class="form-group" style="margin-top: 15px;">
    <asp:Button ID="btnSave" runat="server" Text="Save Name to Cookie" 
        OnClick="btnSave_Click" CssClass="btn btn-primary" />
</div>

<br />

<%-- This Label will give us feedback --%>
<asp:Label ID="lblMessage" runat="server" Font-Bold="true" Font-Size="Large"></asp:Label>
    </main>

</asp:Content>
