using System;
using System.Windows;
using AdsServiceApp.Helpers;
using AdsServiceApp.Models;

namespace AdsServiceApp.Views
{
    /// <summary>
    /// Окно детального просмотра объявления
    /// </summary>
    public partial class AdDetailWindow : Window
    {
        private Ad currentAd;

        public AdDetailWindow(int adId)
        {
            InitializeComponent();
            LoadAdDetails(adId);
        }

        /// <summary>
        /// Загружает детали объявления из БД через ADO.NET
        /// </summary>
        private void LoadAdDetails(int adId)
        {
            try
            {
                currentAd = AdService.GetAdById(adId);

                if (currentAd == null)
                {
                    MessageBox.Show(
                        "Объявление не найдено.",
                        "Ошибка",
                        MessageBoxButton.OK,
                        MessageBoxImage.Error);
                    Close();
                    return;
                }

                // Заполнение полей
                TitleTextBlock.Text = currentAd.Title;
                PriceTextBlock.Text = currentAd.PriceFormatted;
                CityTextBlock.Text = currentAd.CityName;
                CategoryTextBlock.Text = currentAd.CategoryName;
                TypeTextBlock.Text = currentAd.AdTypeName;
                StatusTextBlock.Text = currentAd.AdStatusName;
                DateTextBlock.Text = currentAd.PostDate.ToString("dd.MM.yyyy");
                UserTextBlock.Text = currentAd.UserLogin;
                DescriptionTextBlock.Text = currentAd.Description;

                // Загрузка изображения
                try
                {
                    AdImage.Source = new System.Windows.Media.Imaging.BitmapImage(
                        new Uri(currentAd.ImagePath, UriKind.RelativeOrAbsolute));
                }
                catch
                {
                    AdImage.Source = new System.Windows.Media.Imaging.BitmapImage(
                        new Uri("pack://application:,,,/Resources/no-image.png"));
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "Ошибка при загрузке объявления:\n" + ex.Message,
                    "Ошибка",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
                Close();
            }
        }

        /// <summary>
        /// Закрытие окна
        /// </summary>
        private void CloseButton_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
