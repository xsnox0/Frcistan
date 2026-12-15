using Frcistan.Models;
using Microsoft.AspNetCore.Mvc;
using Microsoft.EntityFrameworkCore;

namespace Frcistan.Controllers
{
    public class UrunlerController : Controller
    {
        // urunler sayfasi: tum urunleri tablo halinde gosterir
        public IActionResult Index(string ara)
        {
            using (var db = new Context())
            {
                IQueryable<Urun> urunler = db.Urunler.Include(u => u.Kategori);

                // arama kutusu doluysa sadece adinda o yazi gecen urunleri getir
                if (ara != null)
                {
                    urunler = urunler.Where(u => u.UrunAdi.Contains(ara));
                }

                return View(urunler.ToList());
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

        // guncelle formunu urunun eski bilgileriyle gosterir
        public IActionResult Guncelle(int id)
        {
            using (var db = new Context())
            {
                ViewBag.Kategoriler = db.Kategoriler.ToList();
                Urun urun = db.Urunler.Find(id);
                return View(urun);
            }
        }

        // formdan gelen yeni bilgileri kaydeder
        [HttpPost]
        public IActionResult Guncelle(Urun urun, IFormFile resimDosyasi)
        {
            // yeni resim secildiyse kaydet, secilmediyse eski resim kalir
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
                db.Urunler.Update(urun);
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
