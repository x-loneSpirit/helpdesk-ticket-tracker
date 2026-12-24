<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="TicketDetail.aspx.cs" Inherits="HelpDeskTickettracker.TicketDetail" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Ticket Detail - Help Desk</title>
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

            <asp:Label ID="lblError" runat="server" CssClass="text-danger" />
            <asp:Label ID="lblSuccess" runat="server" CssClass="text-success" />

            <h2><asp:Label ID="lblTitle" runat="server" /></h2>
            <p><strong>Description:</strong> <asp:Label ID="lblDescription" runat="server" /></p>
            <p><strong>Category:</strong> <asp:Label ID="lblCategory" runat="server" /></p>
            <p><strong>Priority:</strong> <asp:Label ID="lblPriority" runat="server" /></p>
            <p><strong>Submitted By:</strong> <asp:Label ID="lblSubmittedBy" runat="server" /></p>
            <p><strong>Created:</strong> <asp:Label ID="lblCreated" runat="server" /></p>
            <p><strong>Closed:</strong> <asp:Label ID="lblClosed" runat="server" /></p>

            <div class="row mb-3">
                <div class="col-md-3">
                    <label>Status</label>
                    <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                        <asp:ListItem Text="Open" Value="Open" />
                        <asp:ListItem Text="In Progress" Value="In Progress" />
                        <asp:ListItem Text="Closed" Value="Closed" />
                    </asp:DropDownList>
                </div>
                <div class="col-md-3">
                    <label>Assigned To</label>
                    <asp:DropDownList ID="ddlAssignedTo" runat="server" CssClass="form-select" />
                </div>
                <div class="col-md-3 d-flex align-items-end">
                    <asp:Button ID="btnUpdate" runat="server" Text="Update Ticket" CssClass="btn btn-primary" OnClick="btnUpdate_Click" />
                </div>
            </div>

            <h4>Comments</h4>
            <asp:Repeater ID="rptComments" runat="server">
                <ItemTemplate>
                    <div class="border rounded p-2 mb-2">
                        <strong><%#: Eval("Name") %></strong>
                        <span class="text-muted"><%# Eval("CreatedDate", "{0:yyyy-MM-dd HH:mm}") %></span>
                        <div><%#: Eval("CommentText") %></div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <asp:Label ID="lblNoComments" runat="server" Text="No comments yet." Visible="false" />

            <div class="mb-3 mt-3">
                <label>Add Comment</label>
                <asp:TextBox ID="txtComment" runat="server" ValidateRequestMode="Disabled" CssClass="form-control" TextMode="MultiLine" Rows="3" />
            </div>
            <asp:Button ID="btnAddComment" runat="server" Text="Add Comment" CssClass="btn btn-secondary" OnClick="btnAddComment_Click" />
        </div>
    </form>
</body>
</html>
