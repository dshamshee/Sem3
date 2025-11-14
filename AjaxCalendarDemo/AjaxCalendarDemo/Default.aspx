<%@ Register Assembly="AjaxControlToolkit" Namespace="AjaxControlToolkit" TagPrefix="ajaxToolkit" %>
<%@ Page Title="Home Page" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="AjaxCalendarDemo._Default" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">

    <%-- 
  1. THE SCRIPTMANAGER
  This is REQUIRED for all ASP.NET AJAX controls to work.
--%>

<h3>AJAX Calendar Extender Demo</h3>
<p>Click the textbox to open the calendar. Click the month/year header to navigate.</p>

<div class="form-group" style="width: 300px;">
    <%-- 2. THE TEXTBOX --%>
    <%-- This is the target for our calendar. --%>
    <asp:TextBox ID="txtSelectedDate" runat="server" CssClass="form-control" placeholder="Select a date..."></asp:TextBox>
    
    <%-- 3. THE CALENDAR EXTENDER --%>
    <%-- This control links the calendar popup to the textbox. --%>
    <ajaxToolkit:CalendarExtender ID="calExtender" runat="server"
        TargetControlID="txtSelectedDate"
        Format="MM/dd/yyyy"> 
    </ajaxToolkit:CalendarExtender>
</div>

<br />

<%-- We'll add a button and label to show the selected date --%>
<asp:Button ID="btnShowDate" runat="server" Text="Show Selected Date" 
    OnClick="btnShowDate_Click" CssClass="btn btn-primary" />
<br /><br />
<asp:Label ID="lblResult" runat="server" Font-Size="Large" />

</asp:Content>
