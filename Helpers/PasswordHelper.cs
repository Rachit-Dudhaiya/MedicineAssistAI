using System;
using System.Security.Cryptography;

namespace MedicineAssistAI.Helpers
{
    /// <summary>
    /// Provides PBKDF2 password hashing and verification while remaining backwards-compatible
    /// with existing plaintext-seeded rows in the local database.
    /// </summary>
    public static class PasswordHelper
    {
        private const string Prefix = "PBKDF2$";
        private const int SaltBytes = 16;
        private const int HashBytes = 32;
        private const int Iterations = 10000;

        public static string HashPassword(string password)
        {
            if (string.IsNullOrEmpty(password))
                throw new ArgumentException("Password cannot be empty.", "password");

            byte[] salt = new byte[SaltBytes];
            using (var rng = RandomNumberGenerator.Create())
            {
                rng.GetBytes(salt);
            }

            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations))
            {
                byte[] hash = pbkdf2.GetBytes(HashBytes);
                return Prefix + Convert.ToBase64String(salt) + "$" + Convert.ToBase64String(hash);
            }
        }

        public static bool VerifyPassword(string storedPasswordOrHash, string inputPassword)
        {
            if (string.IsNullOrEmpty(storedPasswordOrHash) || string.IsNullOrEmpty(inputPassword))
                return false;

            if (storedPasswordOrHash.StartsWith(Prefix, StringComparison.Ordinal))
            {
                string[] parts = storedPasswordOrHash.Split('$');
                if (parts.Length != 3) return false;

                try
                {
                    byte[] salt = Convert.FromBase64String(parts[1]);
                    byte[] expected = Convert.FromBase64String(parts[2]);
                    using (var pbkdf2 = new Rfc2898DeriveBytes(inputPassword, salt, Iterations))
                    {
                        byte[] actual = pbkdf2.GetBytes(expected.Length);
                        return FixedTimeEquals(expected, actual);
                    }
                }
                catch
                {
                    return false;
                }
            }

            return string.Equals(storedPasswordOrHash, inputPassword, StringComparison.Ordinal);
        }

        private static bool FixedTimeEquals(byte[] a, byte[] b)
        {
            if (a == null || b == null || a.Length != b.Length) return false;
            int diff = 0;
            for (int i = 0; i < a.Length; i++)
            {
                diff |= a[i] ^ b[i];
            }
            return diff == 0;
        }
    }
}
