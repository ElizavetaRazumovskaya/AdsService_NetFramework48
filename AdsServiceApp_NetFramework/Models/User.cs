using System;

namespace AdsServiceApp.Models
{
    /// <summary>
    /// Модель пользователя системы
    /// </summary>
    public class User
    {
        public int UserID { get; set; }
        public string Login { get; set; }
        public string Password { get; set; }
        public decimal TotalProfit { get; set; }

        public User()
        {
            TotalProfit = 0;
        }
    }
}
