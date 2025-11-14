<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="StudentGrades._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <%-- We'll use Bootstrap's grid system for a clean layout --%>
<div class="row">
    <div class="col-md-6">
        <h3>Student Details</h3>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtEnrollment">Enrollment No:</asp:Label>
            <asp:TextBox ID="txtEnrollment" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtName">Student Name:</asp:Label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control"></asp:TextBox>
        </div>
    </div>
    
    <div class="col-md-6">
        <h3>Enter Marks (out of 100)</h3>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtSub1">Subject 1:</asp:Label>
            <asp:TextBox ID="txtSub1" runat="server" CssClass="form-control" Text="0"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtSub2">Subject 2:</asp:Label>
            <asp:TextBox ID="txtSub2" runat="server" CssClass="form-control" Text="0"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtSub3">Subject 3:</asp:Label>
            <asp:TextBox ID="txtSub3" runat="server" CssClass="form-control" Text="0"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtSub4">Subject 4:</asp:Label>
            <asp:TextBox ID="txtSub4" runat="server" CssClass="form-control" Text="0"></asp:TextBox>
        </div>
        <div class="form-group">
            <asp:Label runat="server" AssociatedControlID="txtSub5">Subject 5:</asp:Label>
            <asp:TextBox ID="txtSub5" runat="server" CssClass="form-control" Text="0"></asp:TextBox>
        </div>
    </div>
</div>

<hr />

<%-- This is for the button and the results --%>
<div class="row">
    <div class="col-md-12">
        <asp:Button ID="btnCalculate" runat="server" Text="Calculate Grade" OnClick="btnCalculate_Click" CssClass="btn btn-success btn-lg" />
        <br /><br />
        
        <%-- Label to show errors or success messages --%>
        <asp:Label ID="lblMessage" runat="server" Font-Bold="true" Font-Size="Large"></asp:Label>
        
        <div style="margin-top: 20px; font-size: 1.2em;">
            <p><strong>Total Marks: </strong>
                <asp:Label ID="lblTotal" runat="server" ForeColor="Blue"></asp:Label>
            </p>
            <p><strong>Percentage: </strong>
                <asp:Label ID="lblPercentage" runat="server" ForeColor="Blue"></asp:Label>
            </p>
            <p><strong>Grade: </strong>
                <asp:Label ID="lblGrade" runat="server" ForeColor="Blue" Font-Bold="true"></asp:Label>
            </p>
        </div>
    </div>
</div>

</asp:Content>
