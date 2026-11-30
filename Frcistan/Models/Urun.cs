using System.ComponentModel.DataAnnotations.Schema;

namespace Frcistan.Models
{

    public class Urun
    {
        public int Id { get; set; }

        public int KategoriId { get; set; }
        public Kategori Kategori { get; set; }

        public string Marka { get; set; }
        public string UrunAdi { get; set; }
        public int Adet { get; set; }

        [Column(TypeName = "decimal(10,2)")]   // 12345678.90 gibi, virgulden sonra 2 hane
        public decimal Fiyat { get; set; }

        public string Resim { get; set; }
    }
}
