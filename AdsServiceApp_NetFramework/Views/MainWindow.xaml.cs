using System;
using System.Collections.Generic;
using System.Data;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using AdsServiceApp.Helpers;
using AdsServiceApp.Models;

namespace AdsServiceApp.Views
{
    /// <summary>
    /// Главное окно приложения - просмотр всех объявлений
    /// </summary>
    public partial class MainWindow : Window
    {
        private bool isSearchPlaceholder = true;

        public MainWindow()
        {
            InitializeComponent();
            Loaded += MainWindow_Loaded;
        }

        /// <summary>
        /// Загрузка данных при открытии окна
        /// </summary>
        private void MainWindow_Loaded(object sender, RoutedEventArgs e)
        {
            try
            {
                // Проверка подключения к БД
                if (!DatabaseHelper.TestConnection())
                {
                    MessageBox.Show(
                        "Не удалось подключиться к базе данных.\n\n" +
                        "Проверьте строку подключения в файле DatabaseHelper.cs\n" +
                        "Текущая строка подключения:\n" + DatabaseHelper.GetConnectionString(),
                        "Ошибка подключения",
                        MessageBoxButton.OK,
                        MessageBoxImage.Error);
                    return;
                }

                LoadFilters();
                LoadAds();
                UpdateUserInterface();
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "Ошибка при загрузке данных:\n" + ex.Message,
                    "Ошибка",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
            }
        }

        /// <summary>
        /// Загружает фильтры из БД
        /// </summary>
        private void LoadFilters()
        {
            try
            {
                // Загрузка городов
                DataTable cities = AdService.GetCities();
                DataRow allCitiesRow = cities.NewRow();
                allCitiesRow["CityID"] = DBNull.Value;
                allCitiesRow["CityName"] = "Все города";
                cities.Rows.InsertAt(allCitiesRow, 0);
                CityFilterComboBox.ItemsSource = cities.DefaultView;
                CityFilterComboBox.DisplayMemberPath = "CityName";
                CityFilterComboBox.SelectedValuePath = "CityID";
                CityFilterComboBox.SelectedIndex = 0;

                // Загрузка категорий
                DataTable categories = AdService.GetCategories();
                DataRow allCategoriesRow = categories.NewRow();
                allCategoriesRow["CategoryID"] = DBNull.Value;
                allCategoriesRow["CategoryName"] = "Все категории";
                categories.Rows.InsertAt(allCategoriesRow, 0);
                CategoryFilterComboBox.ItemsSource = categories.DefaultView;
                CategoryFilterComboBox.DisplayMemberPath = "CategoryName";
                CategoryFilterComboBox.SelectedValuePath = "CategoryID";
                CategoryFilterComboBox.SelectedIndex = 0;

                // Загрузка типов
                DataTable types = AdService.GetAdTypes();
                DataRow allTypesRow = types.NewRow();
                allTypesRow["AdTypeID"] = DBNull.Value;
                allTypesRow["AdTypeName"] = "Все типы";
                types.Rows.InsertAt(allTypesRow, 0);
                TypeFilterComboBox.ItemsSource = types.DefaultView;
                TypeFilterComboBox.DisplayMemberPath = "AdTypeName";
                TypeFilterComboBox.SelectedValuePath = "AdTypeID";
                TypeFilterComboBox.SelectedIndex = 0;

                // Загрузка статусов
                DataTable statuses = AdService.GetAdStatuses();
                DataRow allStatusesRow = statuses.NewRow();
                allStatusesRow["AdStatusID"] = DBNull.Value;
                allStatusesRow["AdStatusName"] = "Все статусы";
                statuses.Rows.InsertAt(allStatusesRow, 0);
                StatusFilterComboBox.ItemsSource = statuses.DefaultView;
                StatusFilterComboBox.DisplayMemberPath = "AdStatusName";
                StatusFilterComboBox.SelectedValuePath = "AdStatusID";
                
                // По умолчанию показываем только АКТИВНЫЕ объявления (согласно заданию)
                // Ищем статус "Активно" (AdStatusID = 1)
                foreach (DataRowView row in statuses.DefaultView)
                {
                    if (row["AdStatusName"].ToString() == "Активно")
                    {
                        StatusFilterComboBox.SelectedValue = row["AdStatusID"];
                        break;
                    }
                }
                
                // Если не нашли "Активно", показываем все
                if (StatusFilterComboBox.SelectedValue == null)
                {
                    StatusFilterComboBox.SelectedIndex = 0;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show(
                    "Ошибка при загрузке фильтров:\n" + ex.Message,
                    "Ошибка",
                    MessageBoxButton.OK,
                    MessageBoxImage.Error);
            }
        }

        /// <summary>
        /// Загружает объявления с учетом фильтров
        /// </summary>
        private void LoadAds()
        {
            try
            {
                string searchText = isSearchPlaceholder ? null : SearchTextBox.Text;

                int? cityId = CityFilterComboBox.SelectedValue != null && 
                             CityFilterComboBox.SelectedValue != DBNull.Value
                    ? Convert.ToInt32(CityFilterComboBox.SelectedValue)
                    : (int?)null;

                int? categoryId = CategoryFilterComboBox.SelectedValue != null && 
                                 CategoryFilterComboBox.SelectedValue != DBNull.Value
                    ? Convert.ToInt32(CategoryFilterComboBox.SelectedValue)
                    : (int?)null;

                int? typeId = TypeFilterComboBox.SelectedValue != null && 
                             TypeFilterComboBox.SelectedValue != DBNull.Value
                    ? Convert.ToInt32(TypeFilterComboBox.SelectedValue)
                    : (int?)null;

                int? statusId = StatusFilterComboBox.SelectedValue != null && 
                               StatusFilterComboBox.SelectedValue != DBNull.Value
                    ? Convert.ToInt32(StatusFilterComboBox.SelectedValue)
                    : (int?)null;

                List<Ad> ads = AdService.GetAds(searchText, cityId, categoryId, typeId, statusId);
                AdsItemsControl.ItemsSource = ads;

                if (ads.Count == 0)
                {
                    MessageBox.Show(
                        "Объявления не найдены.\nПопробуйте изменить параметры поиска.",
                        "Информация",
                        MessageBoxButton.OK,
                        MessageBoxImage.Information);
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
        /// Обновляет интерфейс в зависимости от состояния авторизации
        /// </summary>
        private void UpdateUserInterface()
        {
            if (SessionManager.IsAuthenticated)
            {
                UserInfoText.Text = "Привет, " + SessionManager.CurrentUser.Login;
                LoginButton.Visibility = Visibility.Collapsed;
                MyAdsButton.Visibility = Visibility.Visible;
                LogoutButton.Visibility = Visibility.Visible;
            }
            else
            {
                UserInfoText.Text = "Гость";
                LoginButton.Visibility = Visibility.Visible;
                MyAdsButton.Visibility = Visibility.Collapsed;
                LogoutButton.Visibility = Visibility.Collapsed;
            }
        }

        /// <summary>
        /// Обработчик кнопки "Войти"
        /// </summary>
        private void LoginButton_Click(object sender, RoutedEventArgs e)
        {
            LoginWindow loginWindow = new LoginWindow();
            loginWindow.Owner = this;
            
            if (loginWindow.ShowDialog() == true)
            {
                UpdateUserInterface();
            }
        }

        /// <summary>
        /// Обработчик кнопки "Мои объявления"
        /// </summary>
        private void MyAdsButton_Click(object sender, RoutedEventArgs e)
        {
            if (!SessionManager.IsAuthenticated)
            {
                MessageBox.Show(
                    "Для просмотра своих объявлений необходимо войти в систему.",
                    "Требуется авторизация",
                    MessageBoxButton.OK,
                    MessageBoxImage.Warning);
                return;
            }

            MyAdsWindow myAdsWindow = new MyAdsWindow();
            myAdsWindow.ShowDialog();
            LoadAds(); // Обновляем список после возможных изменений
        }

        /// <summary>
        /// Обработчик кнопки "Выйти"
        /// </summary>
        private void LogoutButton_Click(object sender, RoutedEventArgs e)
        {
            SessionManager.Logout();
            UpdateUserInterface();
            MessageBox.Show(
                "Вы успешно вышли из системы.",
                "Выход",
                MessageBoxButton.OK,
                MessageBoxImage.Information);
        }

        /// <summary>
        /// Обработчик поиска
        /// </summary>
        private void SearchButton_Click(object sender, RoutedEventArgs e)
        {
            LoadAds();
        }

        /// <summary>
        /// Обработчик изменения фильтров
        /// </summary>
        private void FilterChanged(object sender, SelectionChangedEventArgs e)
        {
            if (IsLoaded)
            {
                LoadAds();
            }
        }

        /// <summary>
        /// Обработчик очистки фильтров
        /// </summary>
        private void ClearFiltersButton_Click(object sender, RoutedEventArgs e)
        {
            SearchTextBox.Text = "Поиск по ключевым словам...";
            SearchTextBox.Foreground = (System.Windows.Media.Brush)FindResource("SecondaryTextBrush");
            isSearchPlaceholder = true;

            CityFilterComboBox.SelectedIndex = 0;
            CategoryFilterComboBox.SelectedIndex = 0;
            TypeFilterComboBox.SelectedIndex = 0;
            StatusFilterComboBox.SelectedIndex = 0;
        }

        /// <summary>
        /// Placeholder для поля поиска - получение фокуса
        /// </summary>
        private void SearchTextBox_GotFocus(object sender, RoutedEventArgs e)
        {
            if (isSearchPlaceholder)
            {
                SearchTextBox.Text = "";
                SearchTextBox.Foreground = (System.Windows.Media.Brush)FindResource("PrimaryTextBrush");
                isSearchPlaceholder = false;
            }
        }

        /// <summary>
        /// Placeholder для поля поиска - потеря фокуса
        /// </summary>
        private void SearchTextBox_LostFocus(object sender, RoutedEventArgs e)
        {
            if (string.IsNullOrWhiteSpace(SearchTextBox.Text))
            {
                SearchTextBox.Text = "Поиск по ключевым словам...";
                SearchTextBox.Foreground = (System.Windows.Media.Brush)FindResource("SecondaryTextBrush");
                isSearchPlaceholder = true;
            }
        }

        /// <summary>
        /// Поиск по Enter
        /// </summary>
        private void SearchTextBox_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                LoadAds();
            }
        }

        /// <summary>
        /// Клик по карточке объявления - открытие детальной информации
        /// </summary>
        private void AdCard_Click(object sender, MouseButtonEventArgs e)
        {
            Border border = sender as Border;
            if (border != null && border.Tag != null)
            {
                int adId = Convert.ToInt32(border.Tag);
                AdDetailWindow detailWindow = new AdDetailWindow(adId);
                detailWindow.ShowDialog();
                LoadAds(); // Обновляем список после возможных изменений
            }
        }
    }
}
