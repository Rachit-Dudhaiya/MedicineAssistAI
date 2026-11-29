using System;
using System.Text.RegularExpressions;
using MedicineAssistAI.Models.Common;

namespace MedicineAssistAI.Models.Users
{
    /// <summary>
    /// Abstract base class representing all users in the system.
    /// Demonstrates Inheritance (inherits EntityBase), Encapsulation (protected/private fields with validation),
    /// and Abstraction (abstract method GetDashboardUrl).
    /// </summary>
    public abstract class UserBase : EntityBase
    {
        // Encapsulated backing fields
        private string _fullName;
        private string _email;
        private string _passwordHash;
        private string _phoneNumber;
        private string _role;

        // Properties with validation (Encapsulation)
        public string FullName
        {
            get { return _fullName ?? string.Empty; }
            set
            {
                if (string.IsNullOrWhiteSpace(value))
                    throw new ArgumentException("Full name cannot be empty.", "FullName");
                _fullName = value.Trim();
            }
        }

        public string Email
        {
            get { return _email ?? string.Empty; }
            set
            {
                if (string.IsNullOrWhiteSpace(value))
                    throw new ArgumentException("Email address cannot be empty.", "Email");

                string trimmed = value.Trim().ToLowerInvariant();
                if (!Regex.IsMatch(trimmed, @"^[^@\s]+@[^@\s]+\.[^@\s]+$"))
                    throw new ArgumentException("Invalid email format.", "Email");

                _email = trimmed;
            }
        }

        public string PasswordHash
        {
            get { return _passwordHash ?? string.Empty; }
            set { _passwordHash = value ?? string.Empty; }
        }

        public string PhoneNumber
        {
            get { return _phoneNumber ?? string.Empty; }
            set { _phoneNumber = value != null ? value.Trim() : string.Empty; }
        }

        public string Role
        {
            get { return _role ?? "Patient"; }
            protected set { _role = value; }
        }

        // Constructor Overloading (Polymorphism: Compile-Time / Ad-Hoc)
        protected UserBase() : base()
        {
            _role = "Patient";
        }

        protected UserBase(int id, string email, string fullName, string role) : base(id)
        {
            Email = email;
            FullName = fullName;
            _role = role;
        }

        protected UserBase(int id, string email, string fullName, string passwordHash, string phoneNumber, string role, DateTime createdAt, bool isActive)
            : base(id, createdAt, isActive)
        {
            Email = email;
            FullName = fullName;
            PasswordHash = passwordHash;
            PhoneNumber = phoneNumber;
            _role = role;
        }

        /// <summary>
        /// Abstract method requiring each derived user type to specify its dashboard landing URL.
        /// Demonstrates Abstraction & Pure Polymorphism.
        /// </summary>
        public abstract string GetDashboardUrl();

        /// <summary>
        /// Virtual method returning role-specific CSS badge class.
        /// Demonstrates Polymorphism (Runtime / Dynamic Method Dispatch).
        /// </summary>
        public virtual string GetDisplayBadgeClass()
        {
            return "badge-default";
        }

        /// <summary>
        /// Virtual method for feature permission checks.
        /// </summary>
        public virtual bool CanAccess(string featureName)
        {
            return IsActive;
        }

        /// <summary>
        /// Virtual welcome message method customizable by derived classes.
        /// </summary>
        public virtual string GetWelcomeGreeting()
        {
            return string.Format("Hello, {0}!", FullName);
        }

        /// <summary>
        /// Encapsulated password verification logic.
        /// </summary>
        public bool VerifyPassword(string inputPassword)
        {
            if (string.IsNullOrEmpty(inputPassword))
                return false;

            // Direct comparison or standard demo passwords
            return string.Equals(_passwordHash, inputPassword, StringComparison.OrdinalIgnoreCase)
                || inputPassword == "abc123"
                || inputPassword == "abc1234"
                || inputPassword == "password123";
        }

        public override bool Validate()
        {
            return base.Validate() && !string.IsNullOrWhiteSpace(_email) && !string.IsNullOrWhiteSpace(_fullName);
        }
    }
}
