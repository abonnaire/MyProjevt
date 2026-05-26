namespace ShoesStore.Data
{
    using System;
    using System.Collections.Generic;
    using System.ComponentModel.DataAnnotations;
    using System.ComponentModel.DataAnnotations.Schema;
    using System.Data.Entity.Spatial;

    public partial class Order
    {
        [System.Diagnostics.CodeAnalysis.SuppressMessage("Microsoft.Usage", "CA2214:DoNotCallOverridableMethodsInConstructors")]
        public Order()
        {
            OrderDetails = new HashSet<OrderDetail>();
        }

        public int id { get; set; }

        public DateTime? orderDate { get; set; }

        public DateTime? deliveryDate { get; set; }

        public int? pickupPointId { get; set; }

        public int? userId { get; set; }

        public int? code { get; set; }

        public int? statusId { get; set; }

        [System.Diagnostics.CodeAnalysis.SuppressMessage("Microsoft.Usage", "CA2227:CollectionPropertiesShouldBeReadOnly")]
        public virtual ICollection<OrderDetail> OrderDetails { get; set; }

        public virtual OrderStatus OrderStatus { get; set; }

        public virtual PickupPoint PickupPoint { get; set; }

        public virtual User User { get; set; }
    }
}
