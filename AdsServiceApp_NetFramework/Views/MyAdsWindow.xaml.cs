using System;
using System.Collections.Generic;
using System.Linq;
using System.Windows;
using System.Windows.Controls;
using AdsServiceApp.Helpers;
using AdsServiceApp.Models;

namespace AdsServiceApp.Views
{
    /// <summary>
    /// Окно управления объявлениями пользователя
    /// </summary>
    public partial class MyAdsWindow : Window
    {
        public MyAdsWindow()
        {
            InitializeComponent();
            Loaded += MyAdsWindow_Loaded;
        }

        /// <summary>
        /// Загрузка данных при открытии окна
        /// </summary>
        private void MyAdsWindow_Loaded(object sender, RoutedEventArgs e)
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

            LoadUserAds();
        }

        /// <summary>
        /// Загружает объявления текущего пользователя из БД через ADO.NET
        /// </summary>
        private void LoadUserAds()
        {
            try
            {
                // Получаем все объявления текущего пользователя
                List<Ad> allAds = AdService.GetAds();
                List<Ad> userAds = allAds.Where(a => a.UserID == SessionManager.CurrentUser.UserID).ToList();

                MyAdsDataGrid.ItemsSource = userAds;

                // Обновляем информацию о пользователе
                UserNameTextBlock.Text = SessionManager.CurrentUser.Login;
                TotalAdsTextBlock.Text = userAds.Count.ToString();
                
                // Обновляем прибыль из БД
                User updatedUser = UserService.GetUserById(SessionManager.CurrentUser.UserID);
                if (updatedUser != null)
                {
                    SessionManager.CurrentUser.TotalProfit = updatedUser.TotalProfit;
                    TotalProfitTextBlock.Text = updatedUser.TotalProfit.ToString("N0") + " ₽";
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "Ошибка при загрузке объявлений:\n" + ex.Message,
                    "Ошибка",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
            }
        }

        /// <summary>
        /// Добавление нового объявления
        /// </summary>
        private void AddAdButton_Click(object sender, RoutedEventArgs e)
        {
            EditAdWindow editWindow = new EditAdWindow();
            editWindow.Owner = this;
            
            if (editWindow.ShowDialog() == true)
            {
                LoadUserAds();
            }
        }

        /// <summary>
        /// Редактирование объявления
        /// </summary>
        private void EditAdButton_Click(object sender, RoutedEventArgs e)
        {
            Button button = sender as Button;
            if (button != null && button.Tag != null)
            {
                int adId = Convert.ToInt32(button.Tag);
                EditAdWindow editWindow = new EditAdWindow(adId);
                editWindow.Owner = this;
                
                if (editWindow.ShowDialog() == true)
                {
                    LoadUserAds();
                }
            }
        }

        /// <summary>
        /// Удаление объявления
        /// </summary>
        private void DeleteAdButton_Click(object sender, RoutedEventArgs e)
        {
            Button button = sender as Button;
            if (button != null && button.Tag != null)
            {
                int adId = Convert.ToInt32(button.Tag);

                // Запрос подтверждения
                MessageBoxResult result = MessageBox.Show(
                    "Вы уверены, что хотите удалить это объявление?\n\nЭто действие нельзя отменить.",
                    "Подтверждение удаления",
                    MessageBoxButton.YesNo,
                    MessageBoxImage.Warning);

                if (result == MessageBoxResult.Yes)
                {
                    try
                    {
                        AdService.DeleteAd(adId);
                        
                        MessageBox.Show(
                            "Объявление успешно удалено.",
                            "Успех",
                            MessageBoxButton.OK,
                            MessageBoxImage.Information);

                        LoadUserAds();
                    }
                    catch (Exception ex)
                    {
                        MessageBox.Show(
                            "Ошибка при удалении объявления:\n" + ex.Message,
                            "Ошибка",
                            MessageBoxButton.OK,
                            MessageBoxImage.Error);
                    }
                }
            }
        }

        /// <summary>
        /// Открытие детального просмотра по двойному клику
        /// </summary>
        private void MyAdsDataGrid_MouseDoubleClick(object sender, System.Windows.Input.MouseButtonEventArgs e)
        {
            if (MyAdsDataGrid.SelectedItem != null)
            {
                Ad selectedAd = (Ad)MyAdsDataGrid.SelectedItem;
                AdDetailWindow detailWindow = new AdDetailWindow(selectedAd.AdID);
                detailWindow.ShowDialog();
            }
        }

        /// <summary>
        /// Просмотр завершенных объявлений (Модуль 4)
        /// </summary>
        private void CompletedAdsButton_Click(object sender, RoutedEventArgs e)
        {
            CompletedAdsWindow completedWindow = new CompletedAdsWindow();
            completedWindow.ShowDialog();
            LoadUserAds(); // Обновляем после возможных изменений
        }

        /// <summary>
        /// Возврат назад
        /// </summary>
        private void BackButton_Click(object sender, RoutedEventArgs e)
        {
            Close();
        }
    }

    /// <summary>
    /// Конвертер для блокировки кнопки редактирования завершенных объявлений
    /// </summary>
    public class IsNotCompletedConverter : System.Windows.Data.IValueConverter
    {
        public object Convert(object value, Type targetType, object parameter, System.Globalization.CultureInfo culture)
        {
            if (value == null)
                return true;

            string statusName = value.ToString();
            // Кнопка активна только если статус НЕ "Завершено"
            return statusName != "Завершено";
        }

        public object ConvertBack(object value, Type targetType, object parameter, System.Globalization.CultureInfo culture)
        {
            throw new NotImplementedException();
        }
    }
}
