using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using MedicineAssistAI.Data;
using MedicineAssistAI.Models.Clinical;
using MedicineAssistAI.Services.Interfaces;

namespace MedicineAssistAI.Services.Repositories
{
    /// <summary>
    /// Repository managing patient medication schedules.
    /// Demonstrates Generic Interface Implementation and Collections with LINQ.
    /// </summary>
    public class MedicineReminderRepository : IRepository<MedicineReminderPlan>
    {
        public MedicineReminderPlan GetById(int id)
        {
            string sql = "SELECT TOP 1 * FROM MedicineReminders WHERE ReminderID = @Id";
            DataTable dt = DBHelper.ExecuteReader(sql, new SqlParameter("@Id", id));
            if (dt != null && dt.Rows.Count > 0)
            {
                return MapRowToReminder(dt.Rows[0]);
            }
            return null;
        }

        public List<MedicineReminderPlan> GetAll()
        {
            var list = new List<MedicineReminderPlan>();
            string sql = "SELECT * FROM MedicineReminders ORDER BY ReminderTime ASC";
            DataTable dt = DBHelper.ExecuteReader(sql);

            if (dt != null)
            {
                foreach (DataRow row in dt.Rows)
                {
                    list.Add(MapRowToReminder(row));
                }
            }
            return list;
        }

        public List<MedicineReminderPlan> Find(Func<MedicineReminderPlan, bool> predicate)
        {
            return GetAll().Where(predicate).ToList();
        }

        /// <summary>
        /// Returns all reminder plans for a specific patient.
        /// </summary>
        public List<MedicineReminderPlan> GetByUserId(int userId)
        {
            return GetAll().Where(r => r.UserId == userId).ToList();
        }

        /// <summary>
        /// Returns only active reminders for a user ordered by reminder time.
        /// Demonstrates LINQ sorting and filtering on Collections.
        /// </summary>
        public List<MedicineReminderPlan> GetActiveReminders(int userId)
        {
            return GetAll()
                .Where(r => r.UserId == userId && r.IsActive)
                .OrderBy(r => r.ReminderTime)
                .ToList();
        }

        public int Add(MedicineReminderPlan entity)
        {
            if (entity == null) throw new ArgumentNullException("entity");

            string sql = @"
INSERT INTO MedicineReminders (UserID, MedicineName, Dosage, Frequency, ReminderTime, IsActive, CreatedAt)
VALUES (@UserID, @MedicineName, @Dosage, @Frequency, @ReminderTime, @IsActive, GETDATE());
SELECT SCOPE_IDENTITY();";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@UserID", entity.UserId),
                new SqlParameter("@MedicineName", entity.MedicineName),
                new SqlParameter("@Dosage", entity.Dosage ?? string.Empty),
                new SqlParameter("@Frequency", entity.Frequency ?? "Daily"),
                new SqlParameter("@ReminderTime", entity.ReminderTime),
                new SqlParameter("@IsActive", entity.IsActive)
            };

            object result = DBHelper.ExecuteScalar(sql, parameters);
            return (result != null && result != DBNull.Value) ? Convert.ToInt32(result) : 0;
        }

        public bool Update(MedicineReminderPlan entity)
        {
            if (entity == null) throw new ArgumentNullException("entity");

            string sql = @"
UPDATE MedicineReminders 
SET MedicineName = @MedicineName, 
    Dosage = @Dosage, 
    Frequency = @Frequency, 
    ReminderTime = @ReminderTime, 
    IsActive = @IsActive
WHERE ReminderID = @Id";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Id", entity.Id),
                new SqlParameter("@MedicineName", entity.MedicineName),
                new SqlParameter("@Dosage", entity.Dosage ?? string.Empty),
                new SqlParameter("@Frequency", entity.Frequency ?? "Daily"),
                new SqlParameter("@ReminderTime", entity.ReminderTime),
                new SqlParameter("@IsActive", entity.IsActive)
            };

            return DBHelper.ExecuteNonQuery(sql, parameters) > 0;
        }

        public bool Delete(int id)
        {
            string sql = "DELETE FROM MedicineReminders WHERE ReminderID = @Id";
            return DBHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }

        private MedicineReminderPlan MapRowToReminder(DataRow row)
        {
            int id = Convert.ToInt32(row["ReminderID"]);
            int userId = Convert.ToInt32(row["UserID"]);
            string medName = row["MedicineName"].ToString();
            string dosage = row.Table.Columns.Contains("Dosage") ? row["Dosage"].ToString() : "";
            string freq = row.Table.Columns.Contains("Frequency") ? row["Frequency"].ToString() : "Daily";
            string time = row["ReminderTime"].ToString();

            DateTime createdAt = DateTime.Now;
            if (row.Table.Columns.Contains("CreatedAt") && row["CreatedAt"] != DBNull.Value)
                createdAt = Convert.ToDateTime(row["CreatedAt"]);

            bool isActive = true;
            if (row.Table.Columns.Contains("IsActive") && row["IsActive"] != DBNull.Value)
                isActive = Convert.ToBoolean(row["IsActive"]);

            return new MedicineReminderPlan(id, userId, medName, dosage, freq, time, createdAt, isActive);
        }
    }
}
