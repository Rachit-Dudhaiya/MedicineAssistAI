using System;
using System.Collections.Generic;

namespace MedicineAssistAI.Models.Common
{
    /// <summary>
    /// Abstract base entity class implementing IEntity.
    /// Demonstrates Inheritance, Encapsulation, and Polymorphism with virtual methods.
    /// </summary>
    public abstract class EntityBase : IEntity
    {
        // Encapsulated backing fields
        private int _id;
        private DateTime _createdAt;
        private DateTime? _updatedAt;
        private bool _isActive;

        // Public properties with encapsulated accessors
        public int Id
        {
            get { return _id; }
            protected set { _id = value; }
        }

        public DateTime CreatedAt
        {
            get { return _createdAt; }
            protected set { _createdAt = value; }
        }

        public DateTime? UpdatedAt
        {
            get { return _updatedAt; }
            set { _updatedAt = value; }
        }

        public bool IsActive
        {
            get { return _isActive; }
            set { _isActive = value; }
        }

        // Default Constructor - Overloading
        protected EntityBase()
        {
            _createdAt = DateTime.Now;
            _isActive = true;
        }

        // Parameterized Constructor - Overloading
        protected EntityBase(int id) : this()
        {
            _id = id;
        }

        // Parameterized Constructor with CreatedAt - Overloading
        protected EntityBase(int id, DateTime createdAt, bool isActive = true)
        {
            _id = id;
            _createdAt = createdAt;
            _isActive = isActive;
        }

        /// <summary>
        /// Virtual validation method that derived classes can override.
        /// Demonstrates Polymorphism.
        /// </summary>
        public virtual bool Validate()
        {
            return _id >= 0;
        }

        /// <summary>
        /// Polymorphic string representation.
        /// </summary>
        public override string ToString()
        {
            return string.Format("{0} [ID: {1}, Created: {2:yyyy-MM-dd}]", GetType().Name, _id, _createdAt);
        }

        /// <summary>
        /// Converts the entity state into a key-value dictionary.
        /// Demonstrates Collection usage (Dictionary).
        /// </summary>
        public virtual Dictionary<string, object> ToDictionary()
        {
            return new Dictionary<string, object>
            {
                { "Id", _id },
                { "CreatedAt", _createdAt },
                { "UpdatedAt", _updatedAt },
                { "IsActive", _isActive }
            };
        }
    }
}
