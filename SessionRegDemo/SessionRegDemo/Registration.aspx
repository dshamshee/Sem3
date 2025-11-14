<%@ Page Title="Registration" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="SessionRegDemo.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    
    <h2>Register an Account</h2>
    <p>This is the registration page.</p>

    <div class="form-horizontal">
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtRegUser" CssClass="col-md-2 control-label">Username:</asp:Label>
            <div class="col-md-3">
                <asp:TextBox ID="txtRegUser" runat="server" CssClass="form-control" />
            </div>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtRegPass" CssClass="col-md-2 control-label">Password:</asp:Label>
            <div class="col-md-3">
                <asp:TextBox ID="txtRegPass" runat="server" CssClass="form-control" TextMode="Password" />
            </div>
        </div>
        <div class="form-group">
            <div class="col-md-offset-2 col-md-10">
                <asp:Button ID="btnRegister" runat="server" Text="Register" CssClass="btn btn-default" />
            </div>
        </div>
    </div>

</asp:Content>