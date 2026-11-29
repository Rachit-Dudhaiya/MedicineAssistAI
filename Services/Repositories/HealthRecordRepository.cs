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
    /// Repository managing patient clinical health records.
    /// Demonstrates Collections, Generic Methods, and LINQ GroupBy.
    /// </summary>
    public class HealthRecordRepository : IRepository<HealthRecordEntry>
    {
        public HealthRecordEntry GetById(int id)
        {
            string sql = "SELECT TOP 1 * FROM HealthRecords WHERE RecordID = @Id";
            DataTable dt = DBHelper.ExecuteReader(sql, new SqlParameter("@Id", id));
            if (dt != null && dt.Rows.Count > 0)
            {
                return MapRowToRecord(dt.Rows[0]);
            }
            return null;
        }

        public List<HealthRecordEntry> GetAll()
        {
            var list = new List<HealthRecordEntry>();
            string sql = "SELECT * FROM HealthRecords ORDER BY RecordDate DESC, RecordID DESC";
            DataTable dt = DBHelper.ExecuteReader(sql);

            if (dt != null)
            {
                foreach (DataRow row in dt.Rows)
                {
                    list.Add(MapRowToRecord(row));
                }
            }
            return list;
        }

        public List<HealthRecordEntry> Find(Func<HealthRecordEntry, bool> predicate)
        {
            return GetAll().Where(predicate).ToList();
        }

        public List<HealthRecordEntry> GetByUserId(int userId)
        {
            return GetAll().Where(r => r.UserId == userId).ToList();
        }

        public List<HealthRecordEntry> GetRecentRecords(int userId, int limit = 5)
        {
            return GetAll()
                .Where(r => r.UserId == userId)
                .OrderByDescending(r => r.RecordDate ?? r.CreatedAt)
                .Take(limit)
                .ToList();
        }

        /// <summary>
        /// Groups records by category (e.g., Prescription, Lab Test, Doctor Note).
        /// Demonstrates Dictionary Collections with LINQ.
        /// </summary>
        public Dictionary<string, List<HealthRecordEntry>> GroupByCategory(int userId)
        {
            return GetByUserId(userId)
                .GroupBy(r => r.RecordCategory ?? "General", StringComparer.OrdinalIgnoreCase)
                .ToDictionary(g => g.Key, g => g.ToList(), StringComparer.OrdinalIgnoreCase);
        }

        public int Add(HealthRecordEntry entity)
        {
            if (entity == null) throw new ArgumentNullException("entity");

            string sql = @"
INSERT INTO HealthRecords (UserID, ConditionName, RecordCategory, DoctorName, HospitalClinicName, RecordDate, FilePath, Notes, UploadedAt)
VALUES (@UserID, @ConditionName, @RecordCategory, @DoctorName, @HospitalClinicName, @RecordDate, @FilePath, @Notes, GETDATE());
SELECT SCOPE_IDENTITY();";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@UserID", entity.UserId),
                new SqlParameter("@ConditionName", entity.ConditionName),
                new SqlParameter("@RecordCategory", entity.RecordCategory ?? "Prescription"),
                new SqlParameter("@DoctorName", entity.DoctorName ?? string.Empty),
                new SqlParameter("@HospitalClinicName", entity.HospitalClinicName ?? string.Empty),
                new SqlParameter("@RecordDate", (object)entity.RecordDate ?? DBNull.Value),
                new SqlParameter("@FilePath", entity.FilePath ?? string.Empty),
                new SqlParameter("@Notes", entity.Notes ?? string.Empty)
            };

            object result = DBHelper.ExecuteScalar(sql, parameters);
            return (result != null && result != DBNull.Value) ? Convert.ToInt32(result) : 0;
        }

        public bool Update(HealthRecordEntry entity)
        {
            if (entity == null) throw new ArgumentNullException("entity");

            string sql = @"
UPDATE HealthRecords 
SET ConditionName = @ConditionName, 
    RecordCategory = @RecordCategory, 
    DoctorName = @DoctorName, 
    HospitalClinicName = @HospitalClinicName, 
    RecordDate = @RecordDate, 
    Notes = @Notes
WHERE RecordID = @Id";

            SqlParameter[] parameters = new SqlParameter[]
            {
                new SqlParameter("@Id", entity.Id),
                new SqlParameter("@ConditionName", entity.ConditionName),
                new SqlParameter("@RecordCategory", entity.RecordCategory ?? "Prescription"),
                new SqlParameter("@DoctorName", entity.DoctorName ?? string.Empty),
                new SqlParameter("@HospitalClinicName", entity.HospitalClinicName ?? string.Empty),
                new SqlParameter("@RecordDate", (object)entity.RecordDate ?? DBNull.Value),
                new SqlParameter("@Notes", entity.Notes ?? string.Empty)
            };

            return DBHelper.ExecuteNonQuery(sql, parameters) > 0;
        }

        public bool Delete(int id)
        {
            string sql = "DELETE FROM HealthRecords WHERE RecordID = @Id";
            return DBHelper.ExecuteNonQuery(sql, new SqlParameter("@Id", id)) > 0;
        }

        private HealthRecordEntry MapRowToRecord(DataRow row)
        {
            int id = Convert.ToInt32(row["RecordID"]);
            int userId = Convert.ToInt32(row["UserID"]);
            string condition = row["ConditionName"].ToString();
            string category = row.Table.Columns.Contains("RecordCategory") ? row["RecordCategory"].ToString() : "Prescription";
            string doctor = row.Table.Columns.Contains("DoctorName") ? row["DoctorName"].ToString() : "";
            string hospital = row.Table.Columns.Contains("HospitalClinicName") ? row["HospitalClinicName"].ToString() : "";

            DateTime? recordDate = null;
            if (row.Table.Columns.Contains("RecordDate") && row["RecordDate"] != DBNull.Value)
                recordDate = Convert.ToDateTime(row["RecordDate"]);

            string filePath = row.Table.Columns.Contains("FilePath") ? row["FilePath"].ToString() : "";
            string notes = row.Table.Columns.Contains("Notes") ? row["Notes"].ToString() : "";

            DateTime createdAt = DateTime.Now;
            if (row.Table.Columns.Contains("UploadedAt") && row["UploadedAt"] != DBNull.Value)
                createdAt = Convert.ToDateTime(row["UploadedAt"]);

            return new HealthRecordEntry(id, userId, condition, category, doctor, hospital, recordDate, filePath, notes, createdAt, true);
        }
    }
}
