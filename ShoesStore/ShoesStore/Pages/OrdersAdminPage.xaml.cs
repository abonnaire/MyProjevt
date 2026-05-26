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
    /// Логика взаимодействия для OrdersAdminPage.xaml
    /// </summary>
    public partial class OrdersAdminPage : Page
    {
        public OrdersAdminPage()
        {
            InitializeComponent();
            
            LoadOrdersList();
        }

        private void LoadOrdersList()
        {
            try
            {
                using (var dbContext = new ShoesStoreEntity())
                {
                    var orders = (from Order in dbContext.Orders
                                  join OrderStatus in dbContext.OrderStatuses
                                      on Order.statusId equals OrderStatus.id
                                  join PickupPoint in dbContext.PickupPoints
                                      on Order.pickupPointId equals PickupPoint.id
                                  select new
                                  {
                                      Order.id,
                                      OrderStatus.status,
                                      PickupPoint.address,
                                      Order.orderDate,
                                      Order.deliveryDate
                                  }).ToList();
                    listOfOrders.ItemsSource = orders;
                    listOfOrders.SelectedValuePath = "id";
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка загрузки базы данных.",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
            
        }

        private void AddOrderClick(object sender, RoutedEventArgs e)
        {
            StaticObjects.desktopFrame.Navigate(new AddOrderPage());
        }

        private void BtnDeleteClick(object sender, RoutedEventArgs e)
        {

        }
    }
}
