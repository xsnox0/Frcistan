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

        // ekle formunu gosterir
        public IActionResult Ekle()
        {
            using (var db = new Context())
            {
                ViewBag.Kategoriler = db.Kategoriler.ToList();
            }
            return View();
        }

        // formdan gelen urunu kaydeder
        [HttpPost]
        public IActionResult Ekle(Urun urun, IFormFile resimDosyasi)
        {
            // resim secildiyse wwwroot/img/urunler klasorune kaydet
            if (resimDosyasi != null)
            {
                using (var dosya = new FileStream("wwwroot/img/urunler/" + resimDosyasi.FileName, FileMode.Create))
                {
                    resimDosyasi.CopyTo(dosya);
                }
                urun.Resim = "/img/urunler/" + resimDosyasi.FileName;
            }

            using (var db = new Context())
            {
                db.Urunler.Add(urun);
                db.SaveChanges();
            }
            return RedirectToAction("Index");
        }

        // onay penceresinde "Sil" basilinca urunu siler
        [HttpPost]
        public IActionResult Sil(int id)
        {
            using (var db = new Context())
            {
                db.Urunler.Where(u => u.Id == id).ExecuteDelete();
            }
            return RedirectToAction("Index");
        }
    }
}
