using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace HelpDeskTickettracker
{
    public partial class TicketList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadCategories();
                LoadTickets();
            }
        }

        private void LoadCategories()
        {
            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["HelpDesk"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(
                "SELECT CategoryID, CategoryName FROM Categories", conn))
            {
                conn.Open();

                ddlCategory.DataSource = cmd.ExecuteReader();
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();

                ddlCategory.Items.Insert(
                    0, new System.Web.UI.WebControls.ListItem(
                        "All Categories", ""));
            }
        }

        protected void FilterChanged(object sender, EventArgs e)
        {
            LoadTickets();
        }

        private void LoadTickets()
        {
            string sql = @"
        SELECT
            T.TicketID,
            T.Title,
            C.CategoryName,
            U.Name AS SubmittedBy,
            T.Priority,
            T.Status

        FROM Tickets T

        INNER JOIN Categories C
            ON T.CategoryID = C.CategoryID

        INNER JOIN Users U
            ON T.SubmittedBy = U.UserID

        WHERE
            (@Status = '' OR T.Status = @Status)
            AND
            (@CategoryID = 0 OR T.CategoryID = @CategoryID)

        ORDER BY T.CreatedDate DESC";

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["HelpDesk"].ConnectionString))
            using (SqlCommand cmd = new SqlCommand(sql, conn))
            {
                cmd.Parameters.Add(
                    "@Status", SqlDbType.NVarChar, 20
                ).Value = ddlStatus.SelectedValue;

                cmd.Parameters.Add(
                    "@CategoryID", SqlDbType.Int
                ).Value = string.IsNullOrEmpty(ddlCategory.SelectedValue)
                    ? 0
                    : Convert.ToInt32(ddlCategory.SelectedValue);

                using (SqlDataAdapter adapter =
                    new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();

                    adapter.Fill(dt);

                    gvTickets.DataSource = dt;
                    gvTickets.DataBind();
                }
            }
        }
    }
}