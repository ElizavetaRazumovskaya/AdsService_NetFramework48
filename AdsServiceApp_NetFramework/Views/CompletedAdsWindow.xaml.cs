using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using AdsServiceApp.Helpers;
using AdsServiceApp.Models;

namespace AdsServiceApp.Views
{
    /// <summary>
    /// Окно просмотра завершенных объявлений с прибылью (Модуль 4)
    /// </summary>
    public partial class CompletedAdsWindow : Window
    {
        public CompletedAdsWindow()
        {
            InitializeComponent();
            Loaded += CompletedAdsWindow_Loaded;
        }

        private void CompletedAdsWindow_Loaded(object sender, RoutedEventArgs e)
        {
            if (!SessionManager.IsAuthenticated)
            {
                MessageBox.Show(
                    "Необходимо войти в систему.",
                    "Ошибка",
                    MessageBoxButton.OK,
                    MessageBoxImage.Warning);
                Close();
                return;
            }

            LoadCompletedAds();
        }

        /// <summary>
        /// Загружает завершенные объявления текущего пользователя из БД через ADO.NET
        /// </summary>
        private void LoadCompletedAds()
        {
            try
            {
                // Получаем ID статуса "Завершено"
                System.Data.DataTable statusesTable = AdService.GetAdStatuses();
                int? completedStatusId = null;
                
                foreach (System.Data.DataRow row in statusesTable.Rows)
                {
                    if (row["AdStatusName"].ToString() == "Завершено")
                    {
                        completedStatusId = Convert.ToInt32(row["AdStatusID"]);
                        break;
                    }
                }

                if (!completedStatusId.HasValue)
                {
                    MessageBox.Show(
                        "Не найден статус 'Завершено' в базе данных.",
                        "Ошибка",
                        MessageBoxButton.OK,
                        MessageBoxImage.Error);
                    return;
                }

                // Получаем завершенные объявления текущего пользователя
                List<Ad> allAds = AdService.GetAds(
                    searchText: null, 
                    cityId: null, 
                    categoryId: null, 
                    adTypeId: null, 
                    adStatusId: completedStatusId.Value);

                List<Ad> userCompletedAds = allAds
                    .Where(a => a.UserID == SessionManager.CurrentUser.UserID)
                    .OrderByDescending(a => a.PostDate)
                    .ToList();

                CompletedAdsDataGrid.ItemsSource = userCompletedAds;

                // Подсчет статистики
                CompletedCountTextBlock.Text = userCompletedAds.Count.ToString();
                
                decimal totalProfit = userCompletedAds
                    .Where(a => a.Profit.HasValue)
                    .Sum(a => a.Profit.Value);
                
                TotalProfitTextBlock.Text = totalProfit.ToString("N0") + " ₽";

                if (userCompletedAds.Count == 0)
                {
                    MessageBox.Show(
                        "У вас пока нет завершенных объявлений.",
                        "Информация",
                        MessageBoxButton.OK,
                        MessageBoxImage.Information);
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "Ошибка при загрузке завершенных объявлений:\n" + ex.Message,
                    "Ошибка",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
            }
        }

        private void CloseButton_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }
}
