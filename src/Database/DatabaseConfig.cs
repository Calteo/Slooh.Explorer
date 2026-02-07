using System;
using System.IO;

namespace Slooh.Explorer.Database
{
    /// <summary>
    /// Configuration for SQLite database location and settings
    /// </summary>
    public static class DatabaseConfig
    {
        /// <summary>
        /// Gets the default database directory path
        /// Location: %LOCALAPPDATA%\Slooh.Explorer\
        /// </summary>
        public static string DatabaseDirectory
        {
            get
            {
                var appData = Environment.GetFolderPath(Environment.SpecialFolder.LocalApplicationData);
                return Path.Combine(appData, "Slooh.Explorer");
            }
        }

        /// <summary>
        /// Gets the full path to the downloads database file
        /// </summary>
        public static string DatabasePath => Path.Combine(DatabaseDirectory, "downloads.db");

        /// <summary>
        /// Gets the SQLite connection string
        /// </summary>
        public static string ConnectionString => $"Data Source={DatabasePath};Version=3;";

        /// <summary>
        /// Ensures the database directory exists
        /// </summary>
        public static void EnsureDirectoryExists()
        {
            if (!Directory.Exists(DatabaseDirectory))
            {
                Directory.CreateDirectory(DatabaseDirectory);
            }
        }
    }
}