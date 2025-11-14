<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Welcome_App._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

   <div class="jumbotron">
    <h1>My First ASP.NET App</h1>
    <p class="lead">Click the button to see a message.</p>
</div>

<div class="row">
    <div class="col-md-12">
        <h2>Your Controls</h2>
        
        <asp:Button ID="btnClickMe" runat="server" Text="Click" OnClick="btnClickMe_Click" CssClass="btn btn-primary" />
        
        <br /><br />
        
        <asp:Label ID="lblMessage" runat="server" Text="" Font-Size="Large" ForeColor="Green"></asp:Label>
        
    </div>
</div>

</asp:Content>
