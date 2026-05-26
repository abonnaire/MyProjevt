using ShoesStore.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Policy;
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
    /// Логика взаимодействия для GuestPage.xaml
    /// </summary>
    public partial class GuestPage : Page
    {
        public GuestPage()
        {
            InitializeComponent();

            LoadProductsList();
        }

        /// <summary>
        /// Метод для загрузки и вывода списка товаров в интерфейс
        /// </summary>
        private void LoadProductsList()
        {
            try
            {
                using (var dbContext = new ShoesStoreEntity())
                {
                    var products = (from Product in dbContext.Products
                                    join Category in dbContext.Categories
                                        on Product.categoryId equals Category.id
                                    join Manufacturer in dbContext.Manufacturers
                                        on Product.manufacturerId equals Manufacturer.id
                                    join Supplier in dbContext.Suppliers
                                        on Product.supplierId equals Supplier.id
                                    join Unit in dbContext.Units
                                        on Product.unitId equals Unit.id
                                    select new
                                    {
                                        Product.id,
                                        Category.categoryName,
                                        Product.productName,
                                        Product.description,
                                        Manufacturer.manufacturerName,
                                        Supplier.supplierName,
                                        Product.price,
                                        Product.discountPrice,
                                        Product.discount,
                                        Unit.unit1,
                                        Product.quantity,
                                        Product.photo

                                    }).ToList();
                    listOfProducts.SelectedValuePath = "id";
                    listOfProducts.ItemsSource = products;
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка загрузки базы данных.",
                        "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}
