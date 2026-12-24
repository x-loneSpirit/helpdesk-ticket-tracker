<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SubmitTicket.aspx.cs" Inherits="HelpDeskTickettracker.SubmitTicket" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Submit Ticket</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
        rel="stylesheet" />
</head>
<body class="bg-light">

    <form id="form1" runat="server">

        <div class="container mt-5">
            <p>
                <a href="SubmitTicket.aspx">Submit Ticket</a> |
                <a href="TicketList.aspx">Ticket List</a> |
                <a href="Reports.aspx">Reports</a>
            </p>
            <div class="card shadow p-4">

                <h2>Submit a Support Ticket</h2>

                <asp:Label ID="lblMessage"
                    runat="server" />

                <div class="mb-3">
                    <label>Ticket Title</label>

                    <asp:TextBox ID="txtTitle"
                        runat="server"
                        CssClass="form-control"
                        MaxLength="150" />

                    <asp:RequiredFieldValidator
                        runat="server"
                        ControlToValidate="txtTitle"
                        ErrorMessage="Title is required."
                        ForeColor="Red" />
                </div>

                <div class="mb-3">
                    <label>Description</label>

                    <asp:TextBox ID="txtDescription"
                        runat="server"
                        TextMode="MultiLine"
                        Rows="5"
                        MaxLength="2000"
                        CssClass="form-control" />

                    <asp:RequiredFieldValidator
                        runat="server"
                        ControlToValidate="txtDescription"
                        ErrorMessage="Description is required."
                        ForeColor="Red" />
                </div>

                <div class="mb-3">
                    <label>Category</label>

                    <asp:DropDownList
                        ID="ddlCategory"
                        runat="server"
                        CssClass="form-select">

                        <asp:ListItem Text="-- Select Category --" Value="" />
                        <asp:ListItem Text="Hardware" Value="1" />
                        <asp:ListItem Text="Software" Value="2" />
                        <asp:ListItem Text="Network" Value="3" />
                        <asp:ListItem Text="Account Access" Value="4" />

                    </asp:DropDownList>
                </div>

                <div class="mb-3">
                    <label>Priority</label>

                    <asp:DropDownList ID="ddlPriority"
                        runat="server"
                        CssClass="form-select">

                        <asp:ListItem>Low</asp:ListItem>
                        <asp:ListItem>Medium</asp:ListItem>
                        <asp:ListItem>High</asp:ListItem>
                        <asp:ListItem>Critical</asp:ListItem>

                    </asp:DropDownList>
                </div>

                <asp:Button ID="btnSubmit"
                    runat="server"
                    Text="Submit Ticket"
                    CssClass="btn btn-primary"
                    OnClick="btnSubmit_Click" />

            </div>
        </div>

    </form>
</body>
</html>
