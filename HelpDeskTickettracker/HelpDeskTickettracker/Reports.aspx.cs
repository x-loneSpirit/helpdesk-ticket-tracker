using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace HelpDeskTickettracker
{
    public partial class Reports : System.Web.UI.Page
    {
        private string ConnectionString =>
            ConfigurationManager.ConnectionStrings["HelpDesk"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    LoadSummary();
                    BindGrid(gvByStatus, @"
                        SELECT Status, COUNT(*) AS TicketCount
                        FROM Tickets GROUP BY Status ORDER BY Status");

                    BindGrid(gvByCategory, @"
                        SELECT c.CategoryName, COUNT(t.TicketID) AS TicketCount
                        FROM Categories c
                        LEFT JOIN Tickets t ON t.CategoryID = c.CategoryID
                        GROUP BY c.CategoryName ORDER BY TicketCount DESC");

                    BindGrid(gvByPriority, @"
                        SELECT Priority, COUNT(*) AS TicketCount
                        FROM Tickets GROUP BY Priority ORDER BY TicketCount DESC");

                    BindGrid(gvByTechnician, @"
                        SELECT u.Name AS Technician,
                               COUNT(t.TicketID) AS AssignedTickets,
                               SUM(CASE WHEN t.Status='Closed' THEN 1 ELSE 0 END) AS ClosedTickets
                        FROM Users u
                        LEFT JOIN Tickets t ON t.AssignedTo = u.UserID
                        WHERE u.Role='Technician'
                        GROUP BY u.Name ORDER BY AssignedTickets DESC");
                }
                catch (Exception ex)
                {
                    lblError.Text = "Error loading reports: " + ex.Message;
                }
            }
        }

        private void LoadSummary()
        {
            string sql = @"
                SELECT
                    COUNT(*) AS TotalTickets,
                    SUM(CASE WHEN Status='Open' THEN 1 ELSE 0 END) AS OpenTickets,
                    SUM(CASE WHEN AssignedTo IS NULL THEN 1 ELSE 0 END) AS UnassignedTickets,
                    AVG(CASE WHEN ClosedDate IS NOT NULL
                             THEN CAST(DATEDIFF(day, CreatedDate, ClosedDate) AS FLOAT)
                        END) AS AvgDaysToClose
                FROM Tickets";

            using (var con = new SqlConnection(ConnectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                con.Open();
                using (var reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        lblTotal.Text = reader["TotalTickets"].ToString();
                        lblOpen.Text = reader["OpenTickets"].ToString();
                        lblUnassigned.Text = reader["UnassignedTickets"].ToString();
                        lblAvgDays.Text = reader["AvgDaysToClose"] == DBNull.Value
                            ? "-"
                            : Convert.ToDouble(reader["AvgDaysToClose"]).ToString("0.0");
                    }
                }
            }
        }

        private void BindGrid(GridView grid, string sql)
        {
            using (var con = new SqlConnection(ConnectionString))
            using (var cmd = new SqlCommand(sql, con))
            {
                var dt = new DataTable();
                using (var da = new SqlDataAdapter(cmd)) { da.Fill(dt); }
                grid.DataSource = dt;
                grid.DataBind();
            }
        }
    }
}
