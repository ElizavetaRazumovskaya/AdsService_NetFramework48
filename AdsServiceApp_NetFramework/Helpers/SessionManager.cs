using AdsServiceApp.Models;

namespace AdsServiceApp.Helpers
{
    /// <summary>
    /// Класс для хранения информации о текущем авторизованном пользователе
    /// </summary>
    public static class SessionManager
    {
        /// <summary>
        /// Текущий авторизованный пользователь
        /// </summary>
        public static User CurrentUser { get; set; }

        /// <summary>
        /// Проверяет, авторизован ли пользователь
        /// </summary>
        public static bool IsAuthenticated
        {
            get { return CurrentUser != null; }
        }

        /// <summary>
        /// Выход из системы
        /// </summary>
        public static void Logout()
        {
            CurrentUser = null;
        }
    }
}
