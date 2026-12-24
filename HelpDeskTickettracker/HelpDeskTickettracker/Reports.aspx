<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="HelpDeskTickettracker.Reports" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Reports - Help Desk</title>
    <link href="Content/bootstrap.min.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="container mt-4">
            <p>
                <a href="SubmitTicket.aspx">Submit Ticket</a> |
                <a href="TicketList.aspx">Ticket List</a> |
                <a href="Reports.aspx">Reports</a>
            </p>

            <h2>Reports</h2>
            <asp:Label ID="lblError" runat="server" CssClass="text-danger" />

            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="card text-center p-3">
                        <h3><asp:Label ID="lblTotal" runat="server" /></h3>
                        <div>Total Tickets</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3">
                        <h3><asp:Label ID="lblOpen" runat="server" /></h3>
                        <div>Open</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3">
                        <h3><asp:Label ID="lblUnassigned" runat="server" /></h3>
                        <div>Unassigned</div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="card text-center p-3">
                        <h3><asp:Label ID="lblAvgDays" runat="server" /></h3>
                        <div>Avg Days to Close</div>
                    </div>
                </div>
            </div>

            <h4>Tickets by Status</h4>
            <asp:GridView ID="gvByStatus" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered">
                <Columns>
                    <asp:BoundField DataField="Status" HeaderText="Status" />
                    <asp:BoundField DataField="TicketCount" HeaderText="Tickets" />
                </Columns>
            </asp:GridView>

            <h4>Tickets by Category</h4>
            <asp:GridView ID="gvByCategory" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered">
                <Columns>
                    <asp:BoundField DataField="CategoryName" HeaderText="Category" />
                    <asp:BoundField DataField="TicketCount" HeaderText="Tickets" />
                </Columns>
            </asp:GridView>

            <h4>Tickets by Priority</h4>
            <asp:GridView ID="gvByPriority" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered">
                <Columns>
                    <asp:BoundField DataField="Priority" HeaderText="Priority" />
                    <asp:BoundField DataField="TicketCount" HeaderText="Tickets" />
                </Columns>
            </asp:GridView>

            <h4>Tickets per Technician</h4>
            <asp:GridView ID="gvByTechnician" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered">
                <Columns>
                    <asp:BoundField DataField="Technician" HeaderText="Technician" />
                    <asp:BoundField DataField="AssignedTickets" HeaderText="Assigned" />
                    <asp:BoundField DataField="ClosedTickets" HeaderText="Closed" />
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>
