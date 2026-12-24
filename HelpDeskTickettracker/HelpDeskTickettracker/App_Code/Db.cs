
using System.Configuration;
using System.Data.SqlClient;

public class Db
{
    public static SqlConnection GetConnection()
    {
        string connectionString =
            ConfigurationManager.ConnectionStrings[
                "HelpDesk"
            ].ConnectionString;

        return new SqlConnection(connectionString);
    }
}
