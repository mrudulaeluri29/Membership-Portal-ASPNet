using System;
using System.Security.Cryptography;
using System.Text;

namespace MrudulaHashingDLL
{
    public static class HashUtility
    {
        // Computes a SHA256 hash of the input string and returns it as a hex string
        public static string ComputeSHA256(string input)
        {
            if (input == null)
                input = string.Empty;

            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = Encoding.UTF8.GetBytes(input);
                byte[] hash = sha.ComputeHash(bytes);

                StringBuilder sb = new StringBuilder();
                foreach (byte b in hash)
                {
                    sb.Append(b.ToString("x2"));  // lowercase hex
                }
                return sb.ToString();
            }
        }
    }
}
