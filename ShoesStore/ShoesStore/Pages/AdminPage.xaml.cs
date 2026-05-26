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
    /// Логика взаимодействия для AdminPage.xaml
    /// </summary>
    public partial class AdminPage : Page
    {
        public AdminPage()
        {
            InitializeComponent();

            LoadProductsList();

            if (cbFilter != null)
            {
                cbFilter.SelectedIndex = 0;
            }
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

                    ApplySearchFilterSort();
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка загрузки базы данных.",
                        "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void ApplySearchFilterSort()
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
                                        Product.supplierId,
                                        Supplier.supplierName,
                                        Product.price,
                                        Product.discountPrice,
                                        Product.discount,
                                        Unit.unit1,
                                        Product.quantity,
                                        Product.photo

                                    }).ToList();

                    var searchText = tbSearch.Text.ToLower();
                    var foundProducts = products.Where(p => p.categoryName.ToLower().Contains(searchText)
                                                        || p.productName.ToLower().Contains(searchText)
                                                        || p.description.ToLower().Contains(searchText)
                                                        || p.manufacturerName.ToLower().Contains(searchText)
                                                        || p.supplierName.ToLower().Contains(searchText)
                                                        || p.unit1.ToLower().Contains(searchText)).ToList();
                    listOfProducts.ItemsSource = foundProducts;

                    var filteredProducts = foundProducts;
                    if (cbFilter != null && cbFilter.SelectedIndex >= 0)
                    {
                        if (cbFilter.SelectedIndex == 1)
                        {
                            filteredProducts = foundProducts.Where(p => (p.supplierId == 1)).ToList();
                        }
                        else if (cbFilter.SelectedIndex == 2)
                        {
                            filteredProducts = foundProducts.Where(p => (p.supplierId == 2)).ToList();
                        }

                        listOfProducts.ItemsSource = filteredProducts;
                    }

                    var sortedProducts = filteredProducts;
                    if (cbSort != null && cbSort.SelectedIndex >= 0)
                    {
                        switch (cbSort.SelectedIndex)
                        {
                            case 0:
                                sortedProducts = filteredProducts.OrderBy(p => p.quantity).ToList();
                                break;
                            case 1:
                                sortedProducts = filteredProducts.OrderByDescending(p => p.quantity).ToList();
                                break;
                        }

                        listOfProducts.ItemsSource = sortedProducts;
                    }
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка применения фильтрации и сортировки.",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void TbSearchTextChanged(object sender, TextChangedEventArgs e)
        {
            ApplySearchFilterSort();
        }

        private void CbSortSelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            ApplySearchFilterSort();
        }

        private void CbFilterSelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            ApplySearchFilterSort();
        }

        private void AddProductClick(object sender, RoutedEventArgs e)
        {
            StaticObjects.desktopFrame.Navigate(new AddProduct());
        }

        private void ListOfProductsSelectionChanged(object sender, SelectionChangedEventArgs e)
        {
            StaticObjects.desktopFrame.Navigate(new EditProduct(listOfProducts.SelectedItem as Product));
        }

        private void BtnDeleteClick(object sender, RoutedEventArgs e)
        {
            try
            {
                int SelectedProduct = (int)listOfProducts.SelectedValue;

                using (var dbContext = new ShoesStoreEntity())
                {
                    bool isProductInOrders = dbContext.OrderDetails.Any(o => o.productId == SelectedProduct);

                    if (isProductInOrders)
                    {
                        MessageBox.Show($"Ошибка удаления товара. Невозможно удалить товар, который присутствует в заказах!",
                            "Внимание!", MessageBoxButton.OK, MessageBoxImage.Warning);
                    }

                    if (MessageBox.Show($"Вы точно хотите удалить выбранный товар?", "Внимание!",
                        MessageBoxButton.YesNo, MessageBoxImage.Question) == MessageBoxResult.Yes)
                    {
                        var product = dbContext.Products.FirstOrDefault(p => p.id == SelectedProduct);

                        if (product != null)
                        {
                            dbContext.Products.Remove(product);
                            dbContext.SaveChanges();

                            MessageBox.Show($"Товар успешно удален.", "Внимание!",
                                MessageBoxButton.OK, MessageBoxImage.Information);

                            LoadProductsList();
                        }
                        else
                        {
                            MessageBox.Show($"Товар не найден в базе данных.", "Ошибка",
                                MessageBoxButton.OK, MessageBoxImage.Error);
                        }
                    }
                }
            }
            catch
            {
                MessageBox.Show($"Ошибка при попытке удалить товар.",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }

        private void BtnOrdersClick(object sender, RoutedEventArgs e)
        {
            StaticObjects.desktopFrame.Navigate(new OrdersAdminPage());
        }
    }
}
