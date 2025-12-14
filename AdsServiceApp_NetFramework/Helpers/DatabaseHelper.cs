using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace AdsServiceApp.Helpers
{
    /// <summary>
    /// Класс для работы с базой данных через ADO.NET
    /// Подключение к удаленной БД колледжа
    /// </summary>
    public static class DatabaseHelper
    {
        // Строка подключения к удаленной БД
        // Server: bd-kip.fa.ru
        // User: sa
        // Password: 1qaz!QAZ
        // Trust Server Certificate: True
        private static string connectionString = "Server=bd-kip.fa.ru;Database=AdsServiceDB;User Id=sa;Password=1qaz!QAZ;TrustServerCertificate=True;";

        /// <summary>
        /// Устанавливает строку подключения к БД
        /// </summary>
        public static void SetConnectionString(string connString)
        {
            connectionString = connString;
        }

        /// <summary>
        /// Получает строку подключения к БД
        /// </summary>
        public static string GetConnectionString()
        {
            return connectionString;
        }

        /// <summary>
        /// Проверяет подключение к базе данных
        /// </summary>
        public static bool TestConnection()
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();
                    return true;
                }
            }
            catch
            {
                return false;
            }
        }

        /// <summary>
        /// Выполняет SQL запрос и возвращает DataTable
        /// </summary>
        public static DataTable ExecuteQuery(string query, SqlParameter[] parameters = null)
        {
            DataTable dataTable = new DataTable();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        if (parameters != null)
                        {
                            command.Parameters.AddRange(parameters);
                        }

                        connection.Open();
                        SqlDataAdapter adapter = new SqlDataAdapter(command);
                        adapter.Fill(dataTable);
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка выполнения запроса: " + ex.Message, ex);
            }

            return dataTable;
        }

        /// <summary>
        /// Выполняет SQL команду (INSERT, UPDATE, DELETE) и возвращает количество затронутых строк
        /// </summary>
        public static int ExecuteNonQuery(string query, SqlParameter[] parameters = null)
        {
            int rowsAffected = 0;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        if (parameters != null)
                        {
                            command.Parameters.AddRange(parameters);
                        }

                        connection.Open();
                        rowsAffected = command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка выполнения команды: " + ex.Message, ex);
            }

            return rowsAffected;
        }

        /// <summary>
        /// Выполняет SQL команду и возвращает первое значение
        /// </summary>
        public static object ExecuteScalar(string query, SqlParameter[] parameters = null)
        {
            object result = null;

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        if (parameters != null)
                        {
                            command.Parameters.AddRange(parameters);
                        }

                        connection.Open();
                        result = command.ExecuteScalar();
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка выполнения команды: " + ex.Message, ex);
            }

            return result;
        }

        /// <summary>
        /// Выполняет хранимую процедуру
        /// </summary>
        public static DataTable ExecuteStoredProcedure(string procedureName, SqlParameter[] parameters = null)
        {
            DataTable dataTable = new DataTable();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(procedureName, connection))
                    {
                        command.CommandType = CommandType.StoredProcedure;

                        if (parameters != null)
                        {
                            command.Parameters.AddRange(parameters);
                        }

                        connection.Open();
                        SqlDataAdapter adapter = new SqlDataAdapter(command);
                        adapter.Fill(dataTable);
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка выполнения процедуры: " + ex.Message, ex);
            }

            return dataTable;
        }

        /// <summary>
        /// Выполняет хранимую процедуру без возврата данных
        /// </summary>
        public static void ExecuteStoredProcedureNonQuery(string procedureName, SqlParameter[] parameters = null)
        {
            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(procedureName, connection))
                    {
                        command.CommandType = CommandType.StoredProcedure;

                        if (parameters != null)
                        {
                            command.Parameters.AddRange(parameters);
                        }

                        connection.Open();
                        command.ExecuteNonQuery();
                    }
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка выполнения процедуры: " + ex.Message, ex);
            }
        }
    }
}
