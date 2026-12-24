<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TicketList.aspx.cs" Inherits="HelpDeskTickettracker.TicketList" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket List</title>
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
<style>
    body { font-family: 'Segoe UI', Arial, sans-serif; background: #f8f9fa; margin: 0; }
    form { max-width: 1100px; margin: 24px auto; background: #fff; padding: 24px 28px;
           border: 1px solid #dee2e6; border-radius: 8px; }
    h1, h2 { font-size: 28px; margin: 0 0 16px 0; }
    select { padding: 6px 10px; margin: 0 8px 14px 0; border: 1px solid #ced4da;
             border-radius: 6px; background: #fff; font-size: 15px; }
    input[type=submit], button { padding: 6px 16px; border: 0; border-radius: 6px;
             background: #0d6efd; color: #fff; cursor: pointer; font-size: 15px; }
    table { width: 100%; border-collapse: collapse; font-size: 15px; }
    th { background: #f1f3f5; text-align: left; padding: 10px; border: 1px solid #dee2e6; }
    td { padding: 9px 10px; border: 1px solid #dee2e6; }
    tr:nth-child(even) td { background: #f8f9fa; }
    tr:hover td { background: #eef4ff; }
    a { color: #0d6efd; text-decoration: none; }
    a:hover { text-decoration: underline; }
</style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <p>
    <a href="SubmitTicket.aspx">Submit Ticket</a> |
    <a href="TicketList.aspx">Ticket List</a> |
    <a href="Reports.aspx">Reports</a>
</p>
            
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

        <asp:BoundField DataField="AssignedTo" HeaderText="Assigned To" />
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
