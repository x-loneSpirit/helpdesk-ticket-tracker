
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace HelpDeskTickettracker
{
    public partial class SubmitTicket : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMessage.Text = "";
                LoadCategories();
            }
        }

        private void LoadCategories()
        {
            using (var con = new SqlConnection(ConfigurationManager.ConnectionStrings["HelpDesk"].ConnectionString))
            using (var cmd = new SqlCommand("SELECT CategoryID, CategoryName FROM Categories ORDER BY CategoryID", con))
            {
                con.Open();
                ddlCategory.DataSource = cmd.ExecuteReader();
                ddlCategory.DataTextField = "CategoryName";
                ddlCategory.DataValueField = "CategoryID";
                ddlCategory.DataBind();
            }
            ddlCategory.Items.Insert(0, new System.Web.UI.WebControls.ListItem("-- Select Category --", ""));
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Get values from the form
            string title = txtTitle.Text.Trim();
            string description = txtDescription.Text.Trim();
            int categoryID;
            string priority = ddlPriority.SelectedValue;

            // Validate title
            if (string.IsNullOrWhiteSpace(title))
            {
                lblMessage.Text = "Please enter a ticket title.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }


            // Validate description
            if (string.IsNullOrWhiteSpace(description))
            {
                lblMessage.Text = "Please enter a description.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            if (description.Length > 2000)
            {
                lblMessage.Text = "Descriptions are limited to 2000 characters.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Validate category
            if (!int.TryParse(ddlCategory.SelectedValue, out categoryID))
            {
                lblMessage.Text = "Please select a valid category.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            // Temporary user ID for testing
            int submittedBy = 1;

            // Connect to database
            ConnectionStringSettings settings =
    ConfigurationManager.ConnectionStrings["HelpDesk"];

            if (settings == null)
            {
                lblMessage.Text = "Database connection string 'HelpDesk' was not found in Web.config.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            string connectionString = settings.ConnectionString;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    string query = @"
                        INSERT INTO Tickets
                        (
                            Title,
                            Description,
                            CategoryID,
                            SubmittedBy,
                            AssignedTo,
                            Priority,
                            Status,
                            CreatedDate,
                            ClosedDate
                        )
                        VALUES
                        (
                            @Title,
                            @Description,
                            @CategoryID,
                            @SubmittedBy,
                            NULL,
                            @Priority,
                            'Open',
                            GETDATE(),
                            NULL
                        )";

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Title", title);
                        command.Parameters.AddWithValue("@Description", description);
                        command.Parameters.AddWithValue("@CategoryID", categoryID);
                        command.Parameters.AddWithValue("@SubmittedBy", submittedBy);
                        command.Parameters.AddWithValue("@Priority", priority);

                        connection.Open();

                        command.ExecuteNonQuery();
                    }
                }

                // Display success message
                lblMessage.Text = "Ticket submitted successfully!";
                lblMessage.ForeColor = System.Drawing.Color.Green;

                // Clear form
                txtTitle.Text = "";
                txtDescription.Text = "";
                ddlCategory.SelectedIndex = 0;
                ddlPriority.SelectedIndex = 0;
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Error submitting ticket: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
