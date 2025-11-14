<%-- THIS MUST BE LINE 1 --%>
<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="MasterPageDemo._Default" %>

<%-- This is the content block that matches the ID in your Site.Master --%>
<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <%-- All of your page's unique content (headings, text, buttons) goes INSIDE here. --%>
    
    <div class="jumbotron">
        <h1>Welcome to the Home Page!</h1>
        <p class="lead">This is the main content for our home page.</p>
    </div>

</asp:Content>