using Frcistan.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace Frcistan.Controllers
{
    public class UrunlerController : Controller
    {
        // urunler sayfasi: tum urunleri tablo halinde gosterir
        public IActionResult Index()
        {
            using (var db = new Context())
            {
                List<Urun> urunler = db.Urunler.Include(u => u.Kategori).OrderBy(u => u.Id).ToList();
                return View(urunler);
            }
        }
    }
}
