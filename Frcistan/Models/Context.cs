using Microsoft.EntityFrameworkCore;

namespace Frcistan.Models
{

    public class Context : DbContext
    {
        // masaustu surumle ayni veritabani. XAMPP bende 3307 portunda, baska pc'de genelde 3306
        const string Baglanti = "Server=localhost;Port=3307;Database=frcistan01;Uid=root;Pwd=;";

     
        public DbSet<Urun> Urunler { get; set; }
        public DbSet<Kategori> Kategoriler { get; set; }

        protected override void OnConfiguring(DbContextOptionsBuilder optionsBuilder)
        {
            optionsBuilder.UseMySql(Baglanti, ServerVersion.AutoDetect(Baglanti));
        }
    }
}
