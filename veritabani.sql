-- Frcistan web sürümü veritabanı (masaüstü sürümle aynı veritabanı: frcistan01)
-- phpMyAdmin > SQL sekmesine yapıştırıp çalıştırılabilir.
-- Fiyatlar üretici sitelerinden alındı (Kasım 2026, dolar).

CREATE DATABASE IF NOT EXISTS frcistan01 CHARACTER SET utf8mb4;
USE frcistan01;

CREATE TABLE IF NOT EXISTS Kategoriler (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Ad VARCHAR(50) NOT NULL
);

CREATE TABLE IF NOT EXISTS Kullanicilar (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    KullaniciAdi VARCHAR(50) NOT NULL,
    Sifre VARCHAR(64) NOT NULL,
    Rol VARCHAR(20) NOT NULL
);

CREATE TABLE IF NOT EXISTS Urunler (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    KategoriId INT NOT NULL,
    Marka VARCHAR(50) NOT NULL,
    UrunAdi VARCHAR(100) NOT NULL,
    Adet INT NOT NULL,
    Fiyat DECIMAL(10,2) NOT NULL,
    Resim VARCHAR(200) NULL,
    FOREIGN KEY (KategoriId) REFERENCES Kategoriler (Id)
);

INSERT INTO Kategoriler (Ad) VALUES
('Motor'), ('Motor Sürücü'), ('Swerve Modülü'), ('Sensör'), ('Elektronik'), ('Mekanik Parça'), ('Diğer');

INSERT INTO Kullanicilar (KullaniciAdi, Sifre, Rol) VALUES
('admin', '1234', 'Admin'),
('personel', '1234', 'Personel');

-- Resim: wwwroot/img/urunler klasöründeki dosya. Boşsa sitede "Resim yok" gözükür.
INSERT INTO Urunler (KategoriId, Marka, UrunAdi, Adet, Fiyat, Resim) VALUES
(1, 'REV Robotics', 'NEO Brushless Motor V1.1', 8, 42.50, '/img/urunler/neo.webp'),
(2, 'REV Robotics', 'SPARK MAX Motor Controller', 10, 100.00, '/img/urunler/sparkmax.png'),
(3, 'REV Robotics', 'MAXSwerve Module', 4, 275.00, '/img/urunler/maxswerve.webp'),
(1, 'AndyMark', 'CIM Motor', 7, 43.00, NULL),
(1, 'WCP', 'Kraken X60 Brushless Motor', 16, 217.99, '/img/urunler/kraken.png'),
(3, 'Swerve Drive Specialties', 'MK4i Swerve Module L2', 40, 370.00, NULL);

-- Masaüstü sürümle kurulmuş, Resim sütunu olmayan veritabanı için bunu çalıştırın:
-- ALTER TABLE Urunler ADD COLUMN Resim VARCHAR(200) NULL;
