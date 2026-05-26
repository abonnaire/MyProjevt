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
    /// Логика взаимодействия для EditProduct.xaml
    /// </summary>
    public partial class EditProduct : Page
    {
        ShoesStoreEntity dbContext;
        Product product;
        public EditProduct(Product product)
        {
            InitializeComponent();

            dbContext = new ShoesStoreEntity();
            this.product = product;
            LoadProductData();
        }

        /// <summary>
        /// Метод для загрузки данных в формы ComboBox
        /// </summary>
        private void LoadProductData()
        {
            cbCategoryName.ItemsSource = dbContext.Categories.ToList();
            cbCategoryName.DisplayMemberPath = "categoryName";
            cbCategoryName.SelectedValuePath = "id";

            cbManufacturer.ItemsSource = dbContext.Manufacturers.ToList();
            cbManufacturer.DisplayMemberPath = "manufacturerName";
            cbManufacturer.SelectedValuePath = "id";

            cbSupplier.ItemsSource = dbContext.Suppliers.ToList();
            cbSupplier.DisplayMemberPath = "supplierName";
            cbSupplier.SelectedValuePath = "id";

            cbUnit.ItemsSource = dbContext.Units.ToList();
            cbUnit.DisplayMemberPath = "unit1";
            cbUnit.SelectedValuePath = "id";

            if (product != null)
            {
                tblProductId.Text = Convert.ToString(product.id);
                tbArticle.Text = product.article;
                tbProductName.Text = product.productName;
                tbDescription.Text = product.description;
                tbPrice.Text = Convert.ToString(product.price);
                tbDiscount.Text = Convert.ToString(product.discount);
                tbQuantity.Text = Convert.ToString(product.quantity);
                cbCategoryName.SelectedValue = product.categoryId;
                cbManufacturer.SelectedValue = product.manufacturerId;
                cbSupplier.SelectedValue = product.supplierId;
                cbUnit.SelectedValue = product.unitId;
            }
        }

        /// <summary>
        /// Метод для добавления нового товара
        /// </summary>
        /// <param name="sender"></param>
        /// <param name="e"></param>
        private void BtnEditClick(object sender, RoutedEventArgs e)
        {
            try
            {
                Product editProduct = dbContext.Products.Find(product.id);

                if (string.IsNullOrWhiteSpace(tbArticle.Text))
                {
                    throw new Exception("Артикул не может быть пустым!");
                }
                if (string.IsNullOrWhiteSpace(tbProductName.Text))
                {
                    throw new Exception("Наименование товара не может быть пустым!");
                }
                if (string.IsNullOrWhiteSpace(tbDescription.Text))
                {
                    throw new Exception("Описание не может быть пустым!");
                }
                if (cbCategoryName.SelectedValue == null)
                {
                    throw new Exception("Выберите категорию товара!");
                }
                if (cbManufacturer.SelectedValue == null)
                {
                    throw new Exception("Выберите производителя!");
                }
                if (cbSupplier.SelectedValue == null)
                {
                    throw new Exception("Выберите поставщика!");
                }
                if (cbUnit.SelectedValue == null)
                {
                    throw new Exception("Выберите единицу измерения!");
                }
                if (!double.TryParse(tbPrice.Text, out double price) || price <= 0)
                {
                    throw new Exception("Цена должна быть положительным числом!");
                }
                if (!int.TryParse(tbQuantity.Text, out int quantity) || quantity < 0)
                {
                    throw new Exception("Количество не может быть отрицательным!");
                }
                if (!double.TryParse(tbDiscount.Text, out double discount) || discount < 0 || discount > 100)
                {
                    throw new Exception("Скидка должна быть от 0 до 100%!");
                }

                editProduct.article = tbArticle.Text.Trim();
                editProduct.productName = tbProductName.Text.Trim();
                editProduct.categoryId = Convert.ToInt32(cbCategoryName.SelectedValue);
                editProduct.description = tbDescription.Text.Trim();
                editProduct.manufacturerId = Convert.ToInt32(cbManufacturer.SelectedValue);
                editProduct.supplierId = Convert.ToInt32(cbSupplier.SelectedValue);
                editProduct.unitId = Convert.ToInt32(cbUnit.SelectedValue);
                editProduct.price = price;
                editProduct.quantity = quantity;
                editProduct.discount = discount;

                dbContext.SaveChanges();

                MessageBox.Show($"Товар успешно изменен!",
                    "Успех", MessageBoxButton.OK, MessageBoxImage.Information);

                tbArticle.Text = string.Empty;
                tbProductName.Text = string.Empty;
                tbDescription.Text = string.Empty;
                tbDiscount.Text = string.Empty;
                tbPrice.Text = string.Empty;
                tbQuantity.Text = string.Empty;
                cbCategoryName.Text = string.Empty;
                cbManufacturer.Text = string.Empty;
                cbSupplier.Text = string.Empty;
                cbUnit.Text = string.Empty;

                StaticObjects.desktopFrame.Navigate(new AdminPage());
            }
            catch (Exception ex)
            {
                MessageBox.Show($"Ошибка: {ex.Message}",
                    "Ошибка", MessageBoxButton.OK, MessageBoxImage.Error);
            }
        }
    }
}

