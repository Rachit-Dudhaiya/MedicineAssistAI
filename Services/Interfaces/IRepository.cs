using System;
using System.Collections.Generic;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Services.Interfaces
{
    /// <summary>
    /// Generic repository interface demonstrating Abstraction and Generic Collections (List/IEnumerable).
    /// Enforces standard CRUD operations for all domain entities.
    /// </summary>
    /// <typeparam name="T">Entity type deriving from EntityBase</typeparam>
    public interface IRepository<T> where T : EntityBase
    {
        T GetById(int id);
        List<T> GetAll();
        List<T> Find(Func<T, bool> predicate);
        int Add(T entity);
        bool Update(T entity);
        bool Delete(int id);
    }
}
