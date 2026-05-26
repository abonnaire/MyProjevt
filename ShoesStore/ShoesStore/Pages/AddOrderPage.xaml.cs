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
    /// Логика взаимодействия для AddOrderPage.xaml
    /// </summary>
    public partial class AddOrderPage : Page
    {
        ShoesStoreEntity dbContext;
        public AddOrderPage()
        {
            InitializeComponent();

            dbContext = new ShoesStoreEntity();
            LoadOrderData();
        }

        /// <summary>
        /// Метод для загрузки данных в формы ComboBox
        /// </summary>
        private void LoadOrderData()
        {
            cbOrderStatus.ItemsSource = dbContext.OrderStatuses.ToList();
            cbOrderStatus.DisplayMemberPath = "status";
            cbOrderStatus.SelectedValuePath = "id";

            cbPickupPoint.ItemsSource = dbContext.PickupPoints.ToList();
            cbPickupPoint.DisplayMemberPath = "address";
            cbPickupPoint.SelectedValuePath = "id";
        }

        /// <summary>
        /// Метод для добавления нового заказа
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void BtnAddClick(object sender, RoutedEventArgs e)
        {
            try
            {
                if (cbOrderStatus.SelectedValue == null)
                {
                    throw new Exception("Выберите статус заказа!");
                }
                if (cbPickupPoint.SelectedValue == null)
                {
                    throw new Exception("Выберите адрес пункта выдачи!");
                }
                if (dpOrderDate.SelectedDate == null)
                {
                    throw new Exception("Выберите дату заказа!");
                }
                if (dpDeliveryDate.SelectedDate == null)
                {
                    throw new Exception("Выберите дату выдачи!");
                }

                var newOrder = new Order()
                {
                    statusId = Convert.ToInt32(cbOrderStatus.SelectedValue),
                    pickupPointId = Convert.ToInt32(cbPickupPoint.SelectedValue),
                    orderDate = dpOrderDate.SelectedDate,
                    deliveryDate = dpDeliveryDate.SelectedDate
                };
                dbContext.Orders.Add(newOrder);
                dbContext.SaveChanges();

                MessageBox.Show($"Новый заказ успешно добавлен!",
                    "Успех", MessageBoxButton.OK, MessageBoxImage.Information);

                cbOrderStatus.Text = string.Empty;
                cbPickupPoint.Text = string.Empty;
                dpDeliveryDate.Text = string.Empty;
                dpOrderDate.Text = string.Empty;

                StaticObjects.desktopFrame.Navigate(new OrdersAdminPage());
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка: {ex.Message}",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}
