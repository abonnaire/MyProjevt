using ShoesStore.Codes;
using ShoesStore.Pages;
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
using System.Windows.Shapes;

namespace ShoesStore.Windows
{
    /// <summary>
    /// Логика взаимодействия для Desktop.xaml
    /// </summary>
    public partial class Desktop : Window
    {
        public Desktop()
        {
            InitializeComponent();

            StaticObjects.desktopFrame = desktopFrame;
            desktopFrame.Navigate(new AuthorizationPage());
            StaticObjects.userFullname = loginInfo;
        }

        private void BtnBackClick(object sender, RoutedEventArgs e)
        {
            if (!StaticObjects.desktopFrame.CanGoBack)
            {
                MessageBox.Show($"Вы на главной странице");
            }
            else
            {
                StaticObjects.desktopFrame.GoBack();
            }
        }

        private void BtnToDesktopClick(object sender, RoutedEventArgs e)
        {
            StaticObjects.desktopFrame.Navigate(new AuthorizationPage());
            loginInfo.Text = string.Empty;
        }
    }
}
