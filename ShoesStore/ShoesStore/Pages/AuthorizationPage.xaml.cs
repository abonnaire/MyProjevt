using ShoesStore.Codes;
using ShoesStore.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows;
using System.Windows.Controls;
using System.Windows.Data;
using System.Windows.Documents;
using System.Windows.Input;
using System.Windows.Media;
using System.Windows.Media.Imaging;
using System.Windows.Navigation;
using System.Windows.Shapes;

namespace ShoesStore.Pages
{
    /// <summary>
    /// Логика взаимодействия для AuthorizationPage.xaml
    /// </summary>
    public partial class AuthorizationPage : Page
    {
        public AuthorizationPage()
        {
            InitializeComponent();
        }

        private void BtnLoginClick(object sender, RoutedEventArgs e)
        {
            try
            {
                if (string.IsNullOrEmpty(tbLogin.Text))
                {
                    MessageBox.Show($"Вы не ввели логин!");
                    tbLogin.Focus();
                    return;
                }
                if (string.IsNullOrEmpty(tbPassword.Text))
                {
                    MessageBox.Show($"Вы не ввели пароль!");
                    tbLogin.Focus();
                    return;
                }

                using (var dbContext = new ShoesStoreEntity())
                {
                    User user = dbContext.Users.Where(u => u.login == tbLogin.Text).FirstOrDefault();
                    if (user == null)
                    {
                        MessageBox.Show($"Такого логина нет в системе",
                            "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                    else if (user.password.Trim() == tbPassword.Text)
                    {
                        StaticObjects.user = user;
                        StaticObjects.userFullname.Text = user.fullname;
                        if (dbContext.UserRoles.Find(user.roleId).id == 1)
                        {
                            StaticObjects.desktopFrame.Navigate(new AdminPage());
                        }
                        else if (dbContext.UserRoles.Find(user.roleId).id == 2)
                        {
                            StaticObjects.desktopFrame.Navigate(new ManagerPage());
                        }
                        else if (dbContext.UserRoles.Find(user.roleId).id == 3)
                        {
                            StaticObjects.desktopFrame.Navigate(new ClientPage());
                        }
                    }
                    else
                    {
                        MessageBox.Show($"Неверный пароль. Проверьте ввод.",
                            "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
                    }
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка обработки введенных данных.",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnGuestLodinClick(object sender, RoutedEventArgs e)
        {
            StaticObjects.desktopFrame.Navigate(new GuestPage());
        }
    }
}
