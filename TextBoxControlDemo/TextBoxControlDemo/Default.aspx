<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="TextBoxControlDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

   <h3>TextBox Control Panel</h3>
<p>Use the buttons below to change the properties of the textbox from the C# code.</p>

<%-- 1. The TextBox we will be controlling --%>
<div class="form-group">
    <asp:Label runat="server" AssociatedControlID="txtTarget">Target TextBox:</asp:Label>
    <br />
    <asp:TextBox ID="txtTarget" runat="server" Text="You can control me!"></asp:TextBox>
</div>

<hr />

<%-- 2. Buttons to Enable/Disable the TextBox --%>
<div class="form-group">
    <strong>Enable/Disable:</strong>
    <br />
    <asp:Button ID="btnEnable" runat="server" Text="Enable" OnClick="btnEnable_Click" CssClass="btn btn-success" />
    <asp:Button ID="btnDisable" runat="server" Text="Disable" OnClick="btnDisable_Click" CssClass="btn btn-danger" />
</div>

<%-- 3. Buttons to Change the TextBox Width --%>
<div class="form-group">
    <strong>Change Width:</strong>
    <br />
    <asp:Button ID="btnWide" runat="server" Text="Set Wide (500px)" OnClick="btnWide_Click" CssClass="btn btn-primary" />
    <asp:Button ID="btnNarrow" runat="server" Text="Set Narrow (200px)" OnClick="btnNarrow_Click" CssClass="btn btn-info" />
</div>

<br />

<%-- 4. A Label to show the current status --%>
<h4>Current Status:</h4>
<asp:Label ID="lblStatus" runat="server" Font-Bold="true"></asp:Label>

</asp:Content>
