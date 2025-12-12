-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Anamakine: 127.0.0.1
-- Üretim Zamanı: 12 Ara 2025, 10:51:47
-- Sunucu sürümü: 10.4.32-MariaDB
-- PHP Sürümü: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Veritabanı: `hastane`
--

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `doktorlar`
--

CREATE TABLE `doktorlar` (
  `doktor_id` int(11) NOT NULL,
  `doktorad` varchar(50) NOT NULL,
  `uzmanlikalani` varchar(50) NOT NULL,
  `calistigiyer` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `doktorlar`
--

INSERT INTO `doktorlar` (`doktor_id`, `doktorad`, `uzmanlikalani`, `calistigiyer`) VALUES
(101, 'Ayşe Yılmaz', 'Kardiyoloji', 'Birim A'),
(102, 'Burak Öztürk', 'Ortopedi', 'Birim B'),
(103, 'Canan Demir', 'Dahiliye', 'Birim A'),
(104, 'Deniz Kaya', 'Nöroloji', 'Birim C'),
(105, 'Zeynep Akın', 'Pediatri', 'Çocuk Sağlığı'),
(106, 'Mert Çetin', 'Göz Hastalıkları', 'Göz Kliniği'),
(107, 'Selin Koç', 'Genel Cerrahi', 'Cerrahi Birim'),
(108, 'Hakan Yıldız', 'KBB', 'Birim B'),
(109, 'Eda Özdemir', 'Fizik Tedavi', 'FTR Merkezi'),
(110, 'Furkan Ertaş', 'Üroloji', 'Cerrahi Birim'),
(111, 'Gizem Güneş', 'Radyoloji', 'Görüntüleme'),
(112, 'Halil Aksoy', 'Acil Tıp', 'Acil Servis');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `hastalar`
--

CREATE TABLE `hastalar` (
  `hasta_id` int(11) NOT NULL,
  `yas` int(11) NOT NULL,
  `cinsiyet` char(1) NOT NULL CHECK (`cinsiyet` in ('E','K')),
  `bolge` varchar(50) DEFAULT NULL,
  `kronik_mi` bit(1) DEFAULT NULL,
  `kayittarihi` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `hastalar`
--

INSERT INTO `hastalar` (`hasta_id`, `yas`, `cinsiyet`, `bolge`, `kronik_mi`, `kayittarihi`) VALUES
(1, 65, 'K', 'Çankaya', b'1', '2024-01-10'),
(2, 30, 'E', 'Bostancı', b'0', '2024-02-15'),
(3, 72, 'K', 'Karşıyaka', b'1', '2024-03-01'),
(4, 22, 'E', 'Kadıköy', b'0', '2024-04-05'),
(5, 48, 'K', 'Beşiktaş', b'0', '2024-05-20'),
(6, 68, 'E', 'Ataşehir', b'1', '2024-06-10'),
(7, 25, 'K', 'Esenler', b'0', '2024-07-01'),
(8, 55, 'E', 'Fatih', b'0', '2024-08-15'),
(9, 62, 'K', 'Maltepe', b'1', '2024-09-01'),
(10, 35, 'E', 'Şişli', b'0', '2024-10-10'),
(11, 18, 'K', 'Üsküdar', b'0', '2024-10-25'),
(12, 80, 'E', 'Kadıköy', b'1', '2024-11-05'),
(13, 40, 'K', 'Çankaya', b'0', '2024-11-15'),
(14, 58, 'E', 'Bostancı', b'1', '2024-11-20'),
(15, 33, 'K', 'Fatih', b'0', '2024-12-01'),
(16, 12, 'K', 'Sancaktepe', b'0', '2024-05-01'),
(17, 38, 'E', 'Pendik', b'0', '2024-05-10'),
(18, 51, 'K', 'Ümraniye', b'1', '2024-06-05'),
(19, 29, 'E', 'Eyüp', b'0', '2024-06-20'),
(20, 75, 'K', 'Tuzla', b'1', '2024-07-01'),
(21, 60, 'E', 'Beykoz', b'1', '2024-07-15'),
(22, 44, 'K', 'Kâğıthane', b'0', '2024-08-01'),
(23, 15, 'E', 'Şişli', b'0', '2024-08-10'),
(24, 63, 'K', 'Sarıyer', b'1', '2024-09-01'),
(25, 31, 'E', 'Zeytinburnu', b'0', '2024-09-20'),
(26, 57, 'K', 'Kadıköy', b'1', '2024-10-01'),
(27, 49, 'E', 'Fatih', b'0', '2024-10-15'),
(28, 70, 'K', 'Ataşehir', b'1', '2024-11-01'),
(29, 26, 'E', 'Bakırköy', b'0', '2024-11-10'),
(30, 8, 'K', 'Çankaya', b'0', '2024-12-01'),
(31, 36, 'E', 'Şişli', b'0', '2024-03-01'),
(32, 53, 'K', 'Tuzla', b'1', '2024-03-10'),
(33, 41, 'E', 'Fatih', b'0', '2024-04-05'),
(34, 66, 'K', 'Beşiktaş', b'1', '2024-04-20'),
(35, 14, 'E', 'Kadıköy', b'0', '2024-05-01'),
(36, 77, 'K', 'Sarıyer', b'1', '2024-05-15'),
(37, 24, 'E', 'Esenler', b'0', '2024-06-01'),
(38, 59, 'K', 'Maltepe', b'1', '2024-06-10'),
(39, 45, 'E', 'Üsküdar', b'0', '2024-07-01'),
(40, 39, 'K', 'Çankaya', b'0', '2024-07-15'),
(41, 61, 'E', 'Pendik', b'1', '2024-08-01'),
(42, 33, 'K', 'Beykoz', b'0', '2024-08-10'),
(43, 19, 'E', 'Eyüp', b'0', '2024-09-01'),
(44, 52, 'K', 'Ümraniye', b'1', '2024-09-15'),
(45, 29, 'E', 'Zeytinburnu', b'0', '2024-10-01'),
(46, 64, 'K', 'Kâğıthane', b'1', '2024-10-15'),
(47, 47, 'E', 'Bakırköy', b'0', '2024-11-01'),
(48, 8, 'K', 'Sancaktepe', b'0', '2024-11-10'),
(49, 71, 'E', 'Tuzla', b'1', '2024-12-01'),
(50, 42, 'K', 'Fatih', b'0', '2024-12-10');

-- --------------------------------------------------------

--
-- Tablo için tablo yapısı `randevular`
--

CREATE TABLE `randevular` (
  `randevu_id` int(11) NOT NULL,
  `hasta_id` int(11) DEFAULT NULL,
  `doktor_id` int(11) DEFAULT NULL,
  `randevualmatarihi` datetime NOT NULL,
  `randevutarihi` datetime NOT NULL,
  `geldi_mi` bit(1) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Tablo döküm verisi `randevular`
--

INSERT INTO `randevular` (`randevu_id`, `hasta_id`, `doktor_id`, `randevualmatarihi`, `randevutarihi`, `geldi_mi`) VALUES
(1, 1, 103, '2024-12-01 10:00:00', '2024-12-03 14:00:00', b'0'),
(2, 5, 101, '2024-11-05 09:00:00', '2024-12-15 11:00:00', b'1'),
(3, 11, 104, '2024-12-07 15:00:00', '2024-12-09 10:00:00', b'0'),
(4, 13, 102, '2024-11-28 12:00:00', '2024-12-02 16:00:00', b'0'),
(5, 7, 103, '2024-12-01 13:30:00', '2024-12-04 09:30:00', b'0'),
(6, 2, 101, '2024-11-01 11:00:00', '2024-12-25 09:00:00', b'1'),
(7, 3, 102, '2024-10-15 15:00:00', '2024-11-05 15:30:00', b'0'),
(8, 6, 103, '2024-11-10 10:00:00', '2024-12-01 10:30:00', b'1'),
(9, 8, 104, '2024-11-05 14:00:00', '2024-11-29 11:00:00', b'0'),
(10, 10, 101, '2024-11-15 09:00:00', '2024-12-10 14:00:00', b'0'),
(11, 4, 102, '2024-10-01 10:00:00', '2024-12-15 10:00:00', b'1'),
(12, 9, 103, '2024-09-05 11:00:00', '2024-11-05 12:00:00', b'1'),
(13, 12, 104, '2024-08-01 10:00:00', '2024-10-01 15:00:00', b'1'),
(14, 1, 109, '2024-11-01 10:00:00', '2024-12-05 15:00:00', b'1'),
(15, 6, 110, '2024-10-25 14:00:00', '2024-11-15 10:00:00', b'0'),
(16, 14, 111, '2024-11-05 10:00:00', '2024-11-28 11:00:00', b'0'),
(17, 14, 112, '2024-12-01 09:00:00', '2024-12-15 10:00:00', b'1'),
(18, 15, 104, '2024-11-20 10:00:00', '2024-11-25 10:00:00', b'0'),
(19, 17, 101, '2024-12-01 11:00:00', '2024-12-05 10:00:00', b'0'),
(20, 18, 102, '2024-11-25 10:00:00', '2024-12-15 10:00:00', b'0'),
(21, 19, 103, '2024-11-01 10:00:00', '2024-12-01 10:00:00', b'0'),
(22, 20, 104, '2024-10-15 10:00:00', '2024-11-10 10:00:00', b'1'),
(23, 21, 101, '2024-11-15 10:00:00', '2024-12-01 10:00:00', b'0'),
(24, 22, 102, '2024-11-20 10:00:00', '2024-12-10 10:00:00', b'1'),
(25, 23, 104, '2024-12-01 10:00:00', '2024-12-05 10:00:00', b'0'),
(26, 24, 105, '2024-11-01 08:30:00', '2024-11-03 16:00:00', b'0'),
(27, 25, 105, '2024-11-05 09:30:00', '2024-11-20 15:00:00', b'1'),
(28, 26, 106, '2024-11-20 11:00:00', '2024-12-01 10:00:00', b'0'),
(29, 27, 106, '2024-12-01 10:00:00', '2024-12-15 10:00:00', b'1'),
(30, 28, 107, '2024-10-01 14:00:00', '2024-11-01 10:00:00', b'1'),
(31, 29, 107, '2024-11-05 10:00:00', '2024-11-08 11:00:00', b'0'),
(32, 30, 108, '2024-11-01 10:00:00', '2024-11-03 16:00:00', b'0'),
(33, 31, 108, '2024-11-15 09:00:00', '2024-12-15 09:00:00', b'1'),
(34, 32, 103, '2024-10-10 10:00:00', '2024-11-10 10:30:00', b'1'),
(35, 33, 101, '2024-12-05 11:00:00', '2024-12-07 15:30:00', b'0'),
(36, 34, 102, '2024-11-05 10:00:00', '2024-11-25 10:30:00', b'0'),
(37, 35, 104, '2024-11-15 14:00:00', '2024-11-17 11:00:00', b'0'),
(38, 36, 109, '2024-11-20 09:00:00', '2024-12-05 10:00:00', b'0'),
(47, 45, 106, '2024-11-25 10:00:00', '2024-12-15 10:00:00', b'0'),
(48, 46, 107, '2024-11-01 10:00:00', '2024-12-01 10:00:00', b'0'),
(49, 47, 108, '2024-10-15 10:00:00', '2024-11-10 10:00:00', b'1'),
(50, 48, 109, '2024-11-15 10:00:00', '2024-12-01 10:00:00', b'0'),
(51, 49, 110, '2024-11-20 10:00:00', '2024-12-10 10:00:00', b'1'),
(52, 50, 111, '2024-12-01 10:00:00', '2024-12-05 10:00:00', b'0'),
(53, 18, 112, '2024-11-01 08:30:00', '2024-11-03 16:00:00', b'0'),
(54, 32, 101, '2024-11-05 09:30:00', '2024-11-20 15:00:00', b'1'),
(55, 34, 102, '2024-11-20 11:00:00', '2024-12-01 10:00:00', b'0'),
(56, 36, 103, '2024-12-01 10:00:00', '2024-12-15 10:00:00', b'1'),
(57, 38, 104, '2024-10-01 14:00:00', '2024-11-01 10:00:00', b'1'),
(58, 40, 105, '2024-11-05 10:00:00', '2024-11-08 11:00:00', b'0');

--
-- Dökümü yapılmış tablolar için indeksler
--

--
-- Tablo için indeksler `doktorlar`
--
ALTER TABLE `doktorlar`
  ADD PRIMARY KEY (`doktor_id`);

--
-- Tablo için indeksler `hastalar`
--
ALTER TABLE `hastalar`
  ADD PRIMARY KEY (`hasta_id`);

--
-- Tablo için indeksler `randevular`
--
ALTER TABLE `randevular`
  ADD PRIMARY KEY (`randevu_id`);

--
-- Dökümü yapılmış tablolar için AUTO_INCREMENT değeri
--

--
-- Tablo için AUTO_INCREMENT değeri `hastalar`
--
ALTER TABLE `hastalar`
  MODIFY `hasta_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=51;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
