using System;
using System.Data;
using System.Text.RegularExpressions;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Input;
using Microsoft.Win32;
using AdsServiceApp.Helpers;
using AdsServiceApp.Models;

namespace AdsServiceApp.Views
{
    public partial class EditAdWindow : Window
    {
        private int? editingAdId = null;
        private string selectedPhotoPath = null;

        // Конструктор для добавления нового объявления
        public EditAdWindow()
        {
            InitializeComponent();
            WindowTitleTextBlock.Text = "Добавление объявления";
            Loaded += EditAdWindow_Loaded;
        }

        // Конструктор для редактирования существующего объявления
        public EditAdWindow(int adId) : this()
        {
            editingAdId = adId;
            WindowTitleTextBlock.Text = "Редактирование объявления";
        }

        private void EditAdWindow_Loaded(object sender, RoutedEventArgs e)
        {
            LoadComboBoxes();
            
            if (editingAdId.HasValue)
            {
                LoadAdData(editingAdId.Value);
            }
        }

        private void LoadComboBoxes()
        {
            try
            {
                // Города
                DataTable cities = AdService.GetCities();
                CityComboBox.ItemsSource = cities.DefaultView;
                CityComboBox.DisplayMemberPath = "CityName";
                CityComboBox.SelectedValuePath = "CityID";

                // Категории
                DataTable categories = AdService.GetCategories();
                CategoryComboBox.ItemsSource = categories.DefaultView;
                CategoryComboBox.DisplayMemberPath = "CategoryName";
                CategoryComboBox.SelectedValuePath = "CategoryID";

                // Типы
                DataTable types = AdService.GetAdTypes();
                TypeComboBox.ItemsSource = types.DefaultView;
                TypeComboBox.DisplayMemberPath = "AdTypeName";
                TypeComboBox.SelectedValuePath = "AdTypeID";

                // Статусы
                DataTable statuses = AdService.GetAdStatuses();
                StatusComboBox.ItemsSource = statuses.DefaultView;
                StatusComboBox.DisplayMemberPath = "AdStatusName";
                StatusComboBox.SelectedValuePath = "AdStatusID";
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка загрузки справочников:\n" + ex.Message, 
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void LoadAdData(int adId)
        {
            try
            {
                Ad ad = AdService.GetAdById(adId);
                if (ad == null)
                {
                    MessageBox.Show("Объявление не найдено.", "Ошибка", 
                        MessageBoxButton.OK, MessageBoxImage.Error);
                    Close();
                    return;
                }

                TitleTextBox.Text = ad.Title;
                DescriptionTextBox.Text = ad.Description;
                PriceTextBox.Text = ad.Price.ToString();
                CityComboBox.SelectedValue = ad.CityID;
                CategoryComboBox.SelectedValue = ad.CategoryID;
                TypeComboBox.SelectedValue = ad.AdTypeID;
                StatusComboBox.SelectedValue = ad.AdStatusID;
                
                if (ad.Profit.HasValue)
                {
                    ProfitTextBox.Text = ad.Profit.Value.ToString();
                }

                selectedPhotoPath = ad.PhotoPath;
                if (!string.IsNullOrEmpty(ad.PhotoPath) && System.IO.File.Exists(ad.PhotoPath))
                {
                    PreviewImage.Source = new System.Windows.Media.Imaging.BitmapImage(
                        new Uri(ad.PhotoPath));
                    NoImageText.Visibility = Visibility.Collapsed;
                }
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка загрузки данных:\n" + ex.Message,
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void StatusComboBox_SelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            if (StatusComboBox.SelectedItem != null)
            {
                DataRowView row = (DataRowView)StatusComboBox.SelectedItem;
                string statusName = row["AdStatusName"].ToString();

                if (statusName == "Завершено")
                {
                    ProfitPanel.Visibility = Visibility.Visible;
                }
                else
                {
                    ProfitPanel.Visibility = Visibility.Collapsed;
                }
            }
        }

        private void SelectPhotoButton_Click(object sender, RoutedEventArgs e)
        {
            OpenFileDialog openFileDialog = new OpenFileDialog
            {
                Filter = "Изображения (*.jpg;*.jpeg;*.png)|*.jpg;*.jpeg;*.png",
                Title = "Выберите изображение"
            };

            if (openFileDialog.ShowDialog() == true)
            {
                try
                {
                    selectedPhotoPath = openFileDialog.FileName;
                    PreviewImage.Source = new System.Windows.Media.Imaging.BitmapImage(
                        new Uri(selectedPhotoPath));
                    NoImageText.Visibility = Visibility.Collapsed;
                }
                catch (Exception ex)
                {
                    MessageBox.Show("Ошибка загрузки изображения:\n" + ex.Message,
                        "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                }
            }
        }

        private void PriceTextBox_PreviewTextInput(object sender, TextCompositionEventArgs e)
        {
            e.Handled = !IsTextNumeric(e.Text);
        }

        private bool IsTextNumeric(string text)
        {
            Regex regex = new Regex("[^0-9]+");
            return !regex.IsMatch(text);
        }

        private void SaveButton_Click(object sender, RoutedEventArgs e)
        {
            if (!ValidateInput())
                return;

            try
            {
                Ad ad = new Ad
                {
                    UserID = SessionManager.CurrentUser.UserID,
                    Title = TitleTextBox.Text.Trim(),
                    Description = DescriptionTextBox.Text.Trim(),
                    Price = decimal.Parse(PriceTextBox.Text),
                    CityID = (int)CityComboBox.SelectedValue,
                    CategoryID = (int)CategoryComboBox.SelectedValue,
                    AdTypeID = (int)TypeComboBox.SelectedValue,
                    AdStatusID = (int)StatusComboBox.SelectedValue,
                    PhotoPath = selectedPhotoPath,
                    PostDate = DateTime.Now
                };

                DataRowView statusRow = (DataRowView)StatusComboBox.SelectedItem;
                string statusName = statusRow["AdStatusName"].ToString();

                if (statusName == "Завершено" && !string.IsNullOrWhiteSpace(ProfitTextBox.Text))
                {
                    ad.Profit = decimal.Parse(ProfitTextBox.Text);
                }

                if (editingAdId.HasValue)
                {
                    ad.AdID = editingAdId.Value;
                    AdService.UpdateAd(ad);
                    
                    if (statusName == "Завершено" && ad.Profit.HasValue)
                    {
                        AdService.CompleteAd(ad.AdID, ad.Profit.Value);
                    }

                    MessageBox.Show("Объявление успешно обновлено!", "Успех",
                        MessageBoxButton.OK, MessageBoxImage.Information);
                }
                else
                {
                    AdService.AddAd(ad);
                    MessageBox.Show("Объявление успешно добавлено!", "Успех",
                        MessageBoxButton.OK, MessageBoxImage.Information);
                }

                DialogResult = true;
                Close();
            }
            catch (Exception ex)
            {
                MessageBox.Show("Ошибка при сохранении:\n" + ex.Message,
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private bool ValidateInput()
        {
            if (string.IsNullOrWhiteSpace(TitleTextBox.Text))
            {
                MessageBox.Show("Введите название объявления.", "Ошибка валидации",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                TitleTextBox.Focus();
                return false;
            }

            if (string.IsNullOrWhiteSpace(DescriptionTextBox.Text))
            {
                MessageBox.Show("Введите описание объявления.", "Ошибка валидации",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                DescriptionTextBox.Focus();
                return false;
            }

            if (string.IsNullOrWhiteSpace(PriceTextBox.Text))
            {
                MessageBox.Show("Введите цену.", "Ошибка валидации",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                PriceTextBox.Focus();
                return false;
            }

            if (!decimal.TryParse(PriceTextBox.Text, out decimal price) || price < 0)
            {
                MessageBox.Show("Введите корректную цену (неотрицательное число).", 
                    "Ошибка валидации", MessageBoxButton.OK, MessageBoxImage.Warning);
                PriceTextBox.Focus();
                return false;
            }

            if (CityComboBox.SelectedValue == null)
            {
                MessageBox.Show("Выберите город.", "Ошибка валидации",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                return false;
            }

            if (CategoryComboBox.SelectedValue == null)
            {
                MessageBox.Show("Выберите категорию.", "Ошибка валидации",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                return false;
            }

            if (TypeComboBox.SelectedValue == null)
            {
                MessageBox.Show("Выберите тип объявления.", "Ошибка валидации",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                return false;
            }

            if (StatusComboBox.SelectedValue == null)
            {
                MessageBox.Show("Выберите статус.", "Ошибка валидации",
                    MessageBoxButton.OK, MessageBoxImage.Warning);
                return false;
            }

            DataRowView statusRow = (DataRowView)StatusComboBox.SelectedItem;
            string statusName = statusRow["AdStatusName"].ToString();

            if (statusName == "Завершено")
            {
                // Прибыль опциональна - пользователь может не указывать (товар не продан)
                if (!string.IsNullOrWhiteSpace(ProfitTextBox.Text))
                {
                    if (!decimal.TryParse(ProfitTextBox.Text, out decimal profit) || profit < 0)
                    {
                        MessageBox.Show("Введите корректную прибыль (неотрицательное число).",
                            "Ошибка валидации", MessageBoxButton.OK, MessageBoxImage.Warning);
                        ProfitTextBox.Focus();
                        return false;
                    }
                }
            }

            return true;
        }

        private void CancelButton_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
        }
    }
}
