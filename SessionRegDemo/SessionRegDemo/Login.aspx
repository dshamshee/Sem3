<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="SessionRegDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <h2>Login</h2>
    <p>Please log in to continue.</p>
    
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red"></asp:Label>

    <div class="form-horizontal">
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtUser" CssClass="col-md-2 control-label">Username:</asp:Label>
            <div class="col-md-3">
                <asp:TextBox ID="txtUser" runat="server" CssClass="form-control" />
            </div>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtPass" CssClass="col-md-2 control-label">Password:</asp:Label>
            <div class="col-md-3">
                <asp:TextBox ID="txtPass" runat="server" CssClass="form-control" TextMode="Password" />
            </div>
        </div>
        <div class="form-group">
            <div class="col-md-offset-2 col-md-10">
                <asp:Button ID="btnLogin" runat="server" Text="Log In" OnClick="btnLogin_Click" CssClass="btn btn-default" />
            </div>
        </div>
    </div>
    
</asp:Content>