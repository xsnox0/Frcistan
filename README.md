# Frcistan

FRC robot parçaları için ASP.NET Core MVC (.NET 8) stok sitesi. Veritabanı: MySQL (XAMPP).

## Başka bilgisayarda çalıştırma

1. Kur:
   - [.NET 8 SDK](https://dotnet.microsoft.com/download/dotnet/8.0) (veya Visual Studio 2022 + "ASP.NET and web development")
   - [XAMPP](https://www.apachefriends.org/) — MySQL'i başlat
2. Repoyu indir:
   ```
   git clone https://github.com/xsnox0/Frcistan.git
   cd Frcistan
   ```
3. Veritabanı: phpMyAdmin > SQL sekmesine `veritabani.sql` içeriğini yapıştırıp çalıştır.
4. Port ayarı: `Frcistan/Models/Context.cs` içindeki bağlantı `Port=3307`. XAMPP varsayılanı `3306`; gerekirse değiştir.
5. Çalıştır:
   - Visual Studio: `Frcistan.slnx` aç, F5
   - veya terminal: `dotnet run --project Frcistan`
