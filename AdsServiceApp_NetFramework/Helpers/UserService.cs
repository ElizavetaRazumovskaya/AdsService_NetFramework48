using System;
using System.Data;
using System.Data.SqlClient;
using AdsServiceApp.Models;

namespace AdsServiceApp.Helpers
{
    /// <summary>
    /// Сервис для работы с пользователями
    /// </summary>
    public static class UserService
    {
        /// <summary>
        /// Проверяет учетные данные пользователя
        /// </summary>
        public static User Authenticate(string login, string password)
        {
            try
            {
                string query = "SELECT UserID, Login, Password, TotalProfit FROM Users WHERE Login = @Login AND Password = @Password";
                
                SqlParameter[] parameters = {
                    new SqlParameter("@Login", login),
                    new SqlParameter("@Password", password)
                };

                DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    return new User
                    {
                        UserID = Convert.ToInt32(row["UserID"]),
                        Login = row["Login"].ToString(),
                        Password = row["Password"].ToString(),
                        TotalProfit = Convert.ToDecimal(row["TotalProfit"])
                    };
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при авторизации: " + ex.Message, ex);
            }

            return null;
        }

        /// <summary>
        /// Получает информацию о пользователе по ID
        /// </summary>
        public static User GetUserById(int userId)
        {
            try
            {
                string query = "SELECT UserID, Login, Password, TotalProfit FROM Users WHERE UserID = @UserID";
                SqlParameter[] parameters = { new SqlParameter("@UserID", userId) };
                DataTable dt = DatabaseHelper.ExecuteQuery(query, parameters);

                if (dt.Rows.Count > 0)
                {
                    DataRow row = dt.Rows[0];
                    return new User
                    {
                        UserID = Convert.ToInt32(row["UserID"]),
                        Login = row["Login"].ToString(),
                        Password = row["Password"].ToString(),
                        TotalProfit = Convert.ToDecimal(row["TotalProfit"])
                    };
                }
            }
            catch (Exception ex)
            {
                throw new Exception("Ошибка при получении пользователя: " + ex.Message, ex);
            }

            return null;
        }
    }
}
