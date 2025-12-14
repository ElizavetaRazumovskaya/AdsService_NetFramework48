using System.Windows;

namespace AdsServiceApp
{
    /// <summary>
    /// Главный класс приложения
    /// </summary>
    public partial class App : Application
    {
        protected override void OnStartup(StartupEventArgs e)
        {
            base.OnStartup(e);

            // Здесь можно настроить строку подключения к БД
            // Helpers.DatabaseHelper.SetConnectionString("твоя строка подключения");
        }
    }
}
