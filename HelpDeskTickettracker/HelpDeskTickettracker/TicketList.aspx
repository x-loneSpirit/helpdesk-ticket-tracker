<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TicketList.aspx.cs" Inherits="HelpDeskTickettracker.TicketList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            
<h2>All Support Tickets</h2>

<div class="row mb-3">

    <div class="col-md-4">
        <asp:DropDownList ID="ddlStatus"
            runat="server"
            CssClass="form-select"
            AutoPostBack="true"
            OnSelectedIndexChanged="FilterChanged">

            <asp:ListItem Value="">All Statuses</asp:ListItem>
            <asp:ListItem>Open</asp:ListItem>
            <asp:ListItem>In Progress</asp:ListItem>
            <asp:ListItem>Closed</asp:ListItem>

        </asp:DropDownList>
    </div>

    <div class="col-md-4">
        <asp:DropDownList ID="ddlCategory"
            runat="server"
            CssClass="form-select"
            AutoPostBack="true"
            OnSelectedIndexChanged="FilterChanged" />
    </div>

</div>

<asp:GridView ID="gvTickets"
    runat="server"
    AutoGenerateColumns="False"
    CssClass="table table-striped table-bordered"
    DataKeyNames="TicketID">

    <Columns>

        <asp:BoundField
            DataField="TicketID"
            HeaderText="Ticket ID" />

        <asp:BoundField
            DataField="Title"
            HeaderText="Title" />

        <asp:BoundField
            DataField="CategoryName"
            HeaderText="Category" />

        <asp:BoundField
            DataField="SubmittedBy"
            HeaderText="Employee" />

        <asp:BoundField
            DataField="Priority"
            HeaderText="Priority" />

        <asp:BoundField
            DataField="Status"
            HeaderText="Status" />

        <asp:HyperLinkField
            Text="View"
            DataNavigateUrlFields="TicketID"
            DataNavigateUrlFormatString="TicketDetail.aspx?id={0}" />

    </Columns>

</asp:GridView>

        </div>
    </form>
</body>
</html>
