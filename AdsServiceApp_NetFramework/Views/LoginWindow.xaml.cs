using System;
using System.Windows;
using System.Windows.Input;
using AdsServiceApp.Helpers;
using AdsServiceApp.Models;

namespace AdsServiceApp.Views
{
    /// <summary>
    /// Окно авторизации пользователей
    /// </summary>
    public partial class LoginWindow : Window
    {
        public LoginWindow()
        {
            InitializeComponent();
            LoginTextBox.Focus();
        }

        /// <summary>
        /// Обработчик кнопки "Войти"
        /// </summary>
        private void LoginButton_Click(object sender, RoutedEventArgs e)
        {
            PerformLogin();
        }

        /// <summary>
        /// Обработчик кнопки "Отмена"
        /// </summary>
        private void CancelButton_Click(object sender, RoutedEventArgs e)
        {
            DialogResult = false;
            Close();
        }

        /// <summary>
        /// Вход по нажатию Enter
        /// </summary>
        private void Input_KeyDown(object sender, KeyEventArgs e)
        {
            if (e.Key == Key.Enter)
            {
                PerformLogin();
            }
        }

        /// <summary>
        /// Выполняет авторизацию пользователя
        /// </summary>
        private void PerformLogin()
        {
            // Скрываем предыдущие ошибки
            ErrorMessageTextBlock.Visibility = Visibility.Collapsed;

            // Валидация ввода
            string login = LoginTextBox.Text.Trim();
            string password = PasswordBox.Password;

            if (string.IsNullOrWhiteSpace(login))
            {
                ShowError("Пожалуйста, введите логин.");
                LoginTextBox.Focus();
                return;
            }

            if (string.IsNullOrWhiteSpace(password))
            {
                ShowError("Пожалуйста, введите пароль.");
                PasswordBox.Focus();
                return;
            }

            try
            {
                // Попытка авторизации через ADO.NET
                User user = UserService.Authenticate(login, password);

                if (user != null)
                {
                    // Успешная авторизация
                    SessionManager.CurrentUser = user;
                    
                    MessageBox.Show(
                        $"Добро пожаловать, {user.Login}!",
                        "Успешный вход",
                        MessageBoxButton.OK,
                        MessageBoxImage.Information);

                    DialogResult = true;
                    Close();
                }
                else
                {
                    // Неверные учетные данные
                    ShowError("Неверный логин или пароль.\nПожалуйста, проверьте введенные данные и попробуйте снова.");
                    PasswordBox.Clear();
                    LoginTextBox.SelectAll();
                    LoginTextBox.Focus();
                }
            }
            catch (Exception ex)
            {
                ShowError($"Ошибка при попытке входа:\n{ex.Message}\n\nПроверьте подключение к базе данных.");
            }
        }

        /// <summary>
        /// Отображает сообщение об ошибке
        /// </summary>
        private void ShowError(string message)
        {
            ErrorMessageTextBlock.Text = message;
            ErrorMessageTextBlock.Visibility = Visibility.Visible;
        }
    }
}
