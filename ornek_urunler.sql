-- Sayfalama denemesi icin 34 ornek urun (veritabani.sql'den SONRA calistirin).
-- phpMyAdmin > frcistan01 > SQL sekmesine yapistirip calistirilabilir.
-- Fiyatlar yaklasik (dolar), stok adetleri ornek. Resimler wwwroot/img/urunler klasorunde.
-- KategoriId: 1 Motor, 2 Motor Surucu, 3 Swerve Modulu, 4 Sensor, 5 Elektronik, 6 Mekanik Parca, 7 Diger

USE frcistan01;

INSERT INTO Urunler (KategoriId, Marka, UrunAdi, Adet, Fiyat, Resim) VALUES
(1, 'REV Robotics', 'NEO 550 Brushless Motor', 12, 27.00, '/img/urunler/neo550.png'),
(1, 'REV Robotics', 'NEO Vortex Brushless Motor', 6, 52.00, '/img/urunler/neovortex.png'),
(1, 'VEX Robotics', 'Falcon 500 Brushless Motor', 4, 150.00, '/img/urunler/falcon500.jpg'),
(1, 'AndyMark', '775 RedLine Motor', 10, 25.00, '/img/urunler/redline775.jpg'),
(1, 'CTR Electronics', 'Minion Brushless Motor', 5, 110.00, '/img/urunler/minion.jpg'),
(1, 'AndyMark', 'Snow Blower Motor', 3, 35.00, '/img/urunler/snowblower.jpg'),
(1, 'WCP', 'Kraken X44 Brushless Motor', 8, 190.00, '/img/urunler/krakenx44.jpg'),
(2, 'REV Robotics', 'SPARK Flex Motor Controller', 6, 220.00, '/img/urunler/sparkflex.png'),
(2, 'Thrifty Bot', 'Thrifty Nova Motor Controller', 4, 90.00, '/img/urunler/thriftynova.jpg'),
(2, 'CTR Electronics', 'Victor SPX Motor Controller', 8, 50.00, '/img/urunler/victorspx.jpg'),
(2, 'CTR Electronics', 'Talon FXS Motor Controller', 3, 150.00, '/img/urunler/talonfxs.png'),
(3, 'Swerve Drive Specialties', 'MK4n Swerve Module', 4, 380.00, '/img/urunler/mk4n.jpg'),
(3, 'WCP', 'Swerve X2 Module', 4, 350.00, '/img/urunler/swervex2.jpg'),
(3, 'Thrifty Bot', 'Thrifty Swerve Module', 4, 220.00, '/img/urunler/thriftyswerve.jpg'),
(4, 'CTR Electronics', 'CANcoder', 8, 70.00, '/img/urunler/cancoder.png'),
(4, 'REV Robotics', 'Through Bore Encoder', 10, 48.00, '/img/urunler/throughbore.png'),
(4, 'CTR Electronics', 'Pigeon 2.0 IMU', 2, 200.00, '/img/urunler/pigeon2.png'),
(4, 'REV Robotics', 'Color Sensor V3', 4, 30.00, '/img/urunler/colorsensor.png'),
(4, 'Limelight', 'Limelight 4 Vision Camera', 2, 540.00, '/img/urunler/limelight4.jpg'),
(4, 'REV Robotics', '2m Distance Sensor', 3, 40.00, '/img/urunler/distancesensor.png'),
(4, 'REV Robotics', 'Magnetic Limit Switch', 15, 15.00, '/img/urunler/limitswitch.png'),
(5, 'REV Robotics', 'Power Distribution Hub', 2, 225.00, '/img/urunler/pdh.png'),
(5, 'National Instruments', 'roboRIO 2.0', 2, 450.00, '/img/urunler/roborio2.jpg'),
(5, 'REV Robotics', 'Pneumatic Hub', 1, 175.00, '/img/urunler/pneumatichub.png'),
(5, 'CTR Electronics', 'CANivore', 1, 300.00, '/img/urunler/canivore.png'),
(5, 'REV Robotics', 'Mini Power Module', 4, 30.00, '/img/urunler/minipower.png'),
(5, 'MK Battery', '12V 18Ah Robot Battery', 9, 65.00, '/img/urunler/battery.jpg'),
(5, 'Eaton Bussmann', '120A Main Breaker', 3, 50.00, '/img/urunler/breaker120.jpg'),
(6, 'REV Robotics', 'MAXPlanetary Gearbox', 6, 80.00, '/img/urunler/maxplanetary.png'),
(6, 'AndyMark', 'Toughbox Mini S Gearbox', 2, 110.00, '/img/urunler/toughboxmini.jpg'),
(6, 'VEX Robotics', 'VersaPlanetary Gearbox', 5, 50.00, '/img/urunler/versaplanetary.jpg'),
(6, 'WCP', '1/2 inch Hex Shaft 36 inch', 20, 15.00, '/img/urunler/hexshaft.jpg'),
(6, 'Swerve Drive Specialties', '4 inch Colson Wheel', 16, 12.00, '/img/urunler/colson.jpg'),
(7, 'Anderson Power', 'SB50 Connector Pack', 10, 15.00, '/img/urunler/sb50.jpg');
