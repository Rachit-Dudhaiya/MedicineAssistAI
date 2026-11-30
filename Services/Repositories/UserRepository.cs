using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using MedicineAssistAI.Data;
using MedicineAssistAI.Models.Users;
using MedicineAssistAI.Services.Interfaces;

namespace MedicineAssistAI.Services.Repositories
{
    /// <summary>
    /// Repository managing UserBase, PatientUser, and AdminUser entities.
    /// Demonstrates Inheritance, Polymorphism (instantiating derived classes),
    /// and Collections (List, Dictionary, LINQ operations).
    /// </summary>
    public class UserRepository : IRepository<UserBase>
    {
        public UserBase GetById(int id)
        {
            string sql = "SELECT TOP 1 * FROM Users WHERE Id = @Id";
            DataTable dt = DBHelper.ExecuteReader(sql, new SqlParameter("@Id", id));
            if (dt != null && dt.Rows.Count > 0)
            {
                return MapRowToUser(dt.Rows[0]);
            }
            return null;
        }

        public UserBase GetByEmail(string email)
        {
            if (string.IsNullOrWhiteSpace(email)) return null;

            string sql = "SELECT TOP 1 * FROM Users WHERE LOWER(Email) = LOWER(@Email)";
            DataTable dt = DBHelper.ExecuteReader(sql, new SqlParameter("@Email", email.Trim()));
            if (dt != null && dt.Rows.Count > 0)
            {
                return MapRowToUser(dt.Rows[0]);
            }
            return null;
        }

        public List<UserBase> GetAll()
        {
            var list = new List<UserBase>();
            string sql = "SELECT * FROM Users ORDER BY CreatedAt DESC";
            DataTable dt = DBHelper.ExecuteReader(sql);

            if (dt != null)
            {
                foreach (DataRow row in dt.Rows)
                {
                    UserBase user = MapRowToUser(row);
                    if (user != null)
                    {
                        list.Add(user);
                    }
                }
            }
            return list;
        }

        public List<UserBase> Find(Func<UserBase, bool> predicate)
        {
            return GetAll().Where(predicate).ToList();
        }

        public List<PatientUser> GetPatients()
        {
            return GetAll().OfType<PatientUser>().ToList();
        }

        public List<AdminUser> GetAdmins()
        {
            return GetAll().OfType<AdminUser>().ToList();
        }

        /// <summary>
        /// Returns user counts grouped by role using a Dictionary.
        /// Demonstrates Generic Dictionary & LINQ GroupBy.
        /// </summary>
        public Dictionary<string, int> GetRoleDistribution()
        {
            return GetAll()
                .GroupBy(u => u.Role, StringComparer.OrdinalIgnoreCase)
                .ToDictionary(g => g.Key, g => g.Count(), StringComparer.OrdinalIgnoreCase);
        }

        public int Add(UserBase entity)
        {
            if (entity == null) throw new ArgumentNullException("entity");

            string sql = @"
INSERT INTO Users (FullName, Email, PasswordHash, PhoneNumber, Role, IsActive, CreatedAt)
VALUES (@FullName, @Email, @PasswordHash, @PhoneNumber, @Role, @IsActive, GETDATE());
SELECT SCOPE_IDENTITY();";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@FullName", entity.FullName),
                new SqlParameter("@Email", entity.Email),
                new SqlParameter("@PasswordHash", entity.PasswordHash),
                new SqlParameter("@PhoneNumber", entity.PhoneNumber ?? string.Empty),
                new SqlParameter("@Role", entity.Role),
                new SqlParameter("@IsActive", entity.IsActive)
            };

            object result = DBHelper.ExecuteScalar(sql, parameters);
            return (result != null && result != DBNull.Value) ? Convert.ToInt32(result) : 0;
        }

        public bool Update(UserBase entity)
        {
            if (entity == null) throw new ArgumentNullException("entity");

            string sql = @"
UPDATE Users 
SET FullName = @FullName, 
    PhoneNumber = @PhoneNumber, 
    IsActive = @IsActive
WHERE Id = @Id";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Id", entity.Id),
                new SqlParameter("@FullName", entity.FullName),
                new SqlParameter("@PhoneNumber", entity.PhoneNumber ?? string.Empty),
                new SqlParameter("@IsActive", entity.IsActive)
            };

            return DBHelper.ExecuteNonQuery(sql, parameters) > 0;
        }

        public bool Delete(int id)
        {
            string sql = "DELETE FROM Users WHERE Id = @Id";
            return DBHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }

        /// <summary>
        /// Factory method mapping relational DataRow into polymorphic UserBase instances.
        /// Demonstrates Runtime Polymorphism.
        /// </summary>
        private UserBase MapRowToUser(DataRow row)
        {
            if (row == null) return null;

            int id = 0;
            if (row.Table.Columns.Contains("Id") && row["Id"] != DBNull.Value)
                id = Convert.ToInt32(row["Id"]);
            else if (row.Table.Columns.Contains("UserID") && row["UserID"] != DBNull.Value)
                id = Convert.ToInt32(row["UserID"]);

            string fullName = row.Table.Columns.Contains("FullName") ? row["FullName"].ToString() : (row.Table.Columns.Contains("Name") ? row["Name"].ToString() : "");
            string email = row.Table.Columns.Contains("Email") ? row["Email"].ToString() : "";
            string passwordHash = row.Table.Columns.Contains("PasswordHash") ? row["PasswordHash"].ToString() : "";
            string phone = row.Table.Columns.Contains("PhoneNumber") ? row["PhoneNumber"].ToString() : (row.Table.Columns.Contains("Phone") ? row["Phone"].ToString() : "");
            string role = (row.Table.Columns.Contains("Role") && row["Role"] != DBNull.Value)
                ? row["Role"].ToString().Trim()
                : "Patient";

            bool isActive = true;
            if (row.Table.Columns.Contains("IsActive") && row["IsActive"] != DBNull.Value)
                isActive = Convert.ToBoolean(row["IsActive"]);

            DateTime createdAt = DateTime.Now;
            if (row.Table.Columns.Contains("CreatedAt") && row["CreatedAt"] != DBNull.Value)
                createdAt = Convert.ToDateTime(row["CreatedAt"]);

            // Polymorphic instantiation based on role
            if (string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase) ||
                string.Equals(role, "Administrator", StringComparison.OrdinalIgnoreCase))
            {
                return new AdminUser(id, email, fullName, passwordHash, phone, createdAt, isActive);
            }
            else
            {
                return new PatientUser(id, email, fullName, passwordHash, phone, createdAt, isActive);
            }
        }
    }
}
