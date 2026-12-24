using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace HelpDeskTickettracker
{
    public partial class TicketDetail : System.Web.UI.Page
    {
        private string ConnectionString =>
            ConfigurationManager.ConnectionStrings["HelpDesk"].ConnectionString;

        private int TicketId
        {
            get
            {
                int id;
                return int.TryParse(Request.QueryString["id"], out id) ? id : 0;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (TicketId == 0)
            {
                Response.Redirect("TicketList.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadTechnicians();
                LoadTicket();
                LoadComments();
            }
        }

        private void LoadTechnicians()
        {
            using (var con = new SqlConnection(ConnectionString))
            using (var cmd = new SqlCommand(
                "SELECT UserID, Name FROM Users WHERE Role='Technician' ORDER BY Name", con))
            {
                con.Open();
                ddlAssignedTo.DataSource = cmd.ExecuteReader();
                ddlAssignedTo.DataTextField = "Name";
                ddlAssignedTo.DataValueField = "UserID";
                ddlAssignedTo.DataBind();
            }
            ddlAssignedTo.Items.Insert(0, new ListItem("-- Unassigned --", ""));
        }

        private void LoadTicket()
        {
            string sql = @"
                SELECT t.Title, t.Description, c.CategoryName, t.Priority, t.Status,
                       t.AssignedTo, submitter.Name AS SubmittedByName,
                       t.CreatedDate, t.ClosedDate
                FROM Tickets t
                JOIN Categories c ON c.CategoryID = t.CategoryID
                JOIN Users submitter ON submitter.UserID = t.SubmittedBy
                WHERE t.TicketID = @TicketID";

            using (var con = new SqlConnection(ConnectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TicketID", TicketId);
                con.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    if (!reader.Read())
                    {
                        Response.Redirect("TicketList.aspx");
                        return;
                    }
                    lblTitle.Text = Server.HtmlEncode(reader["Title"].ToString());
                    lblDescription.Text = Server.HtmlEncode(reader["Description"].ToString());
                    lblCategory.Text = Server.HtmlEncode(reader["CategoryName"].ToString());
                    lblPriority.Text = reader["Priority"].ToString();   // unchanged
                    lblSubmittedBy.Text = Server.HtmlEncode(reader["SubmittedByName"].ToString());
                    lblCreated.Text = Convert.ToDateTime(reader["CreatedDate"]).ToString("yyyy-MM-dd");
                    lblClosed.Text = reader["ClosedDate"] == DBNull.Value
                        ? "-"
                        : Convert.ToDateTime(reader["ClosedDate"]).ToString("yyyy-MM-dd");
                    ddlStatus.SelectedValue = reader["Status"].ToString();
                    ddlAssignedTo.SelectedValue = reader["AssignedTo"] == DBNull.Value
                        ? ""
                        : reader["AssignedTo"].ToString();
                }
            }
        }

        private void LoadComments()
        {
            string sql = @"
                SELECT u.Name, cm.CommentText, cm.CreatedDate
                FROM Comments cm
                JOIN Users u ON u.UserID = cm.UserID
                WHERE cm.TicketID = @TicketID
                ORDER BY cm.CreatedDate";

            using (var con = new SqlConnection(ConnectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@TicketID", TicketId);
                var dt = new DataTable();
                using (var da = new SqlDataAdapter(cmd)) { da.Fill(dt); }
                rptComments.DataSource = dt;
                rptComments.DataBind();
                lblNoComments.Visible = dt.Rows.Count == 0;
            }
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            string sql = @"
                UPDATE Tickets
                SET Status = @Status,
                    AssignedTo = @AssignedTo,
                    ClosedDate = CASE WHEN @Status = 'Closed' THEN ISNULL(ClosedDate, SYSDATETIME()) ELSE NULL END
                WHERE TicketID = @TicketID";

            try
            {
                using (var con = new SqlConnection(ConnectionString))
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                    if (string.IsNullOrEmpty(ddlAssignedTo.SelectedValue))
                        cmd.Parameters.AddWithValue("@AssignedTo", DBNull.Value);
                    else
                        cmd.Parameters.AddWithValue("@AssignedTo", int.Parse(ddlAssignedTo.SelectedValue));
                    cmd.Parameters.AddWithValue("@TicketID", TicketId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                lblSuccess.Text = "Ticket updated.";
                LoadTicket();
            }
            catch (Exception ex)
            {
                lblError.Text = "Error updating ticket: " + ex.Message;
            }
        }

        protected void btnAddComment_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrWhiteSpace(txtComment.Text))
            {
                lblError.Text = "Please enter a comment.";
                return;
            }

            if (txtComment.Text.Trim().Length > 1000)
            {
                lblError.Text = "Comments are limited to 1000 characters.";
                return;
            }

            // TODO: replace hardcoded user 1 with logged-in user when auth is added
            string sql = @"
                INSERT INTO Comments (TicketID, UserID, CommentText, CreatedDate)
                VALUES (@TicketID, 1, @CommentText, GETDATE())";

            try
            {
                using (var con = new SqlConnection(ConnectionString))
                using (var cmd = new SqlCommand(sql, con))
                {
                    cmd.Parameters.AddWithValue("@TicketID", TicketId);
                    cmd.Parameters.AddWithValue("@CommentText", txtComment.Text.Trim());
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                txtComment.Text = "";
                lblSuccess.Text = "Comment added.";
                LoadComments();
            }
            catch (Exception ex)
            {
                lblError.Text = "Error adding comment: " + ex.Message;
            }
        }
    }
}
