namespace ShoesStore.Data
{
    using System;
    using System.Collections.Generic;
    using System.ComponentModel.DataAnnotations;
    using System.ComponentModel.DataAnnotations.Schema;
    using System.Data.Entity.Spatial;

    public partial class Product
    {
        [System.Diagnostics.CodeAnalysis.SuppressMessage("Microsoft.Usage", "CA2214:DoNotCallOverridableMethodsInConstructors")]
        public Product()
        {
            OrderDetails = new HashSet<OrderDetail>();
        }

        public int id { get; set; }

        [StringLength(6)]
        public string article { get; set; }

        [StringLength(255)]
        public string productName { get; set; }

        public int? unitId { get; set; }

        public double? price { get; set; }

        public int? supplierId { get; set; }

        public int? manufacturerId { get; set; }

        public int? categoryId { get; set; }

        public double? discount { get; set; }

        public int? quantity { get; set; }

        [StringLength(255)]
        public string description { get; set; }

        [StringLength(255)]
        public string photo { get; set; }

        [DatabaseGenerated(DatabaseGeneratedOption.Computed)]
        public double? discountPrice { get; set; }

        public virtual Category Category { get; set; }

        public virtual Manufacturer Manufacturer { get; set; }

        [System.Diagnostics.CodeAnalysis.SuppressMessage("Microsoft.Usage", "CA2227:CollectionPropertiesShouldBeReadOnly")]
        public virtual ICollection<OrderDetail> OrderDetails { get; set; }

        public virtual Supplier Supplier { get; set; }

        public virtual Unit Unit { get; set; }
    }
}
