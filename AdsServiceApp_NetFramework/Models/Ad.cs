using System;

namespace AdsServiceApp.Models
{
    /// <summary>
    /// Модель объявления
    /// </summary>
    public class Ad
    {
        public int AdID { get; set; }
        public int UserID { get; set; }
        public string UserLogin { get; set; }
        public int CityID { get; set; }
        public string CityName { get; set; }
        public int CategoryID { get; set; }
        public string CategoryName { get; set; }
        public int AdTypeID { get; set; }
        public string AdTypeName { get; set; }
        public int AdStatusID { get; set; }
        public string AdStatusName { get; set; }
        public string Title { get; set; }
        public string Description { get; set; }
        public DateTime PostDate { get; set; }
        public decimal Price { get; set; }
        public decimal? Profit { get; set; }
        public string PhotoPath { get; set; }

        /// <summary>
        /// Полный путь к изображению или заглушке
        /// </summary>
        public string ImagePath
        {
            get
            {
                if (!string.IsNullOrEmpty(PhotoPath) && System.IO.File.Exists(PhotoPath))
                {
                    return PhotoPath;
                }
                return "pack://application:,,,/Resources/no-image.png";
            }
        }

        /// <summary>
        /// Форматированная цена
        /// </summary>
        public string PriceFormatted
        {
            get { return Price.ToString("N0") + " ₽"; }
        }

        /// <summary>
        /// Форматированная прибыль
        /// </summary>
        public string ProfitFormatted
        {
            get { return Profit.HasValue ? Profit.Value.ToString("N0") + " ₽" : "-"; }
        }

        /// <summary>
        /// Краткое описание (первые 100 символов)
        /// </summary>
        public string ShortDescription
        {
            get
            {
                if (string.IsNullOrEmpty(Description))
                    return "";
                
                return Description.Length > 100 
                    ? Description.Substring(0, 100) + "..." 
                    : Description;
            }
        }
    }
}
