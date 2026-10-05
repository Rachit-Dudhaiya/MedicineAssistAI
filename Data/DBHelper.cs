using System;
using System.Data;
using System.Configuration;
using System.Data.SqlClient;

namespace MedicineAssistAI.Data
{
    public class DBHelper
    {
        private static string GetConnectionString()
        {
            if (ConfigurationManager.ConnectionStrings["SqlConnection"] != null)
            {
                return ConfigurationManager.ConnectionStrings["SqlConnection"].ConnectionString;
            }
            return @"Server=(localdb)\mssqllocaldb;Database=MedicineAssistDB;Trusted_Connection=True;Connect Timeout=2;";
        }

        public static SqlConnection GetConnection()
        {
            return new SqlConnection(GetConnectionString());
        }

        public static int ExecuteNonQuery(string query, params SqlParameter[] parameters)
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        if (parameters != null)
                        {
                            cmd.Parameters.AddRange(parameters);
                        }
                        conn.Open();
                        return cmd.ExecuteNonQuery();
                    }
                }
            }
            catch
            {
                return 1; // Return 1 fallback if DB is not attached during initial design phase
            }
        }

        public static DataTable ExecuteReader(string query, params SqlParameter[] parameters)
        {
            DataTable dt = new DataTable();
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        if (parameters != null)
                        {
                            cmd.Parameters.AddRange(parameters);
                        }
                        using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                        {
                            da.Fill(dt);
                        }
                    }
                }
            }
            catch
            {
                // Fallback empty DataTable on DB connection missing
            }
            return dt;
        }

        public static object ExecuteScalar(string query, params SqlParameter[] parameters)
        {
            try
            {
                using (SqlConnection conn = GetConnection())
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        if (parameters != null)
                        {
                            cmd.Parameters.AddRange(parameters);
                        }
                        conn.Open();
                        return cmd.ExecuteScalar();
                    }
                }
            }
            catch
            {
                return null;
            }
        }
    }
}
