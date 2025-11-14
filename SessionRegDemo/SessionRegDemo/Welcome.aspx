<%@ Page Title="Welcome" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Welcome.aspx.cs" Inherits="SessionRegDemo.Welcome" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Welcome!</h2>
    <p>
        <asp:Label ID="lblWelcomeMessage" runat="server" Font-Size="Large" />
    </p>

</asp:Content>