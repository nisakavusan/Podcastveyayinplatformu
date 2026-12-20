-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: podcast_platformu
-- ------------------------------------------------------
-- Server version	10.4.32-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Current Database: `podcast_platformu`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `podcast_platformu` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `podcast_platformu`;

--
-- Table structure for table `abonelikler`
--

DROP TABLE IF EXISTS `abonelikler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `abonelikler` (
  `abonelik_id` int(11) NOT NULL AUTO_INCREMENT,
  `dinleyici_id` int(11) NOT NULL,
  `program_id` int(11) NOT NULL,
  `baslangic_tarihi` date NOT NULL,
  PRIMARY KEY (`abonelik_id`),
  UNIQUE KEY `dinleyici_id` (`dinleyici_id`,`program_id`),
  KEY `fk_abone_program` (`program_id`),
  CONSTRAINT `fk_abone_dinleyici` FOREIGN KEY (`dinleyici_id`) REFERENCES `dinleyiciler` (`dinleyici_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_abone_program` FOREIGN KEY (`program_id`) REFERENCES `programlar` (`program_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `abonelikler`
--

LOCK TABLES `abonelikler` WRITE;
/*!40000 ALTER TABLE `abonelikler` DISABLE KEYS */;
INSERT INTO `abonelikler` VALUES (1,1,1,'2026-10-01'),(2,2,1,'2026-10-02'),(3,3,1,'2026-10-03'),(4,4,2,'2026-10-04'),(5,5,3,'2026-10-05'),(6,6,4,'2026-10-06'),(7,7,5,'2026-10-07'),(8,8,6,'2026-10-08'),(9,9,8,'2026-10-09'),(10,10,10,'2026-10-10'),(11,4,1,'2026-12-20');
/*!40000 ALTER TABLE `abonelikler` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_abonelik_eklendi_ai
AFTER INSERT ON abonelikler
FOR EACH ROW
BEGIN
    UPDATE programlar
       SET abone_sayisi = abone_sayisi + 1
     WHERE program_id = NEW.program_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_abonelik_guncellendi_au
AFTER UPDATE ON abonelikler
FOR EACH ROW
BEGIN
    IF OLD.program_id <> NEW.program_id THEN
        UPDATE programlar
           SET abone_sayisi = GREATEST(abone_sayisi - 1, 0)
         WHERE program_id = OLD.program_id;

        UPDATE programlar
           SET abone_sayisi = abone_sayisi + 1
         WHERE program_id = NEW.program_id;
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_abonelik_silindi_ad
AFTER DELETE ON abonelikler
FOR EACH ROW
BEGIN
    UPDATE programlar
       SET abone_sayisi = GREATEST(abone_sayisi - 1, 0)
     WHERE program_id = OLD.program_id;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `bolum_konuklari`
--

DROP TABLE IF EXISTS `bolum_konuklari`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bolum_konuklari` (
  `bolum_id` int(11) NOT NULL,
  `konuk_id` int(11) NOT NULL,
  `rol_aciklama` varchar(100) NOT NULL DEFAULT 'Sohbet Konugu',
  PRIMARY KEY (`bolum_id`,`konuk_id`),
  KEY `fk_bk_konuk` (`konuk_id`),
  CONSTRAINT `fk_bk_bolum` FOREIGN KEY (`bolum_id`) REFERENCES `bolumler` (`bolum_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_bk_konuk` FOREIGN KEY (`konuk_id`) REFERENCES `konuklar` (`konuk_id`) ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bolum_konuklari`
--

LOCK TABLES `bolum_konuklari` WRITE;
/*!40000 ALTER TABLE `bolum_konuklari` DISABLE KEYS */;
INSERT INTO `bolum_konuklari` VALUES (1,1,'Ana Konuk'),(2,1,'Teknik Konuk'),(3,2,'Ana Konuk'),(4,3,'Uzman Konuk'),(5,4,'Ana Konuk'),(6,5,'Danisman'),(7,6,'Uzman Konuk'),(8,7,'Ana Konuk'),(9,8,'Ana Konuk'),(10,10,'Editor Konuk');
/*!40000 ALTER TABLE `bolum_konuklari` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `bolumler`
--

DROP TABLE IF EXISTS `bolumler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `bolumler` (
  `bolum_id` int(11) NOT NULL AUTO_INCREMENT,
  `program_id` int(11) NOT NULL,
  `bolum_basligi` varchar(150) NOT NULL,
  `sure_dakika` int(11) NOT NULL,
  `yayin_tarihi` date NOT NULL,
  PRIMARY KEY (`bolum_id`),
  KEY `fk_bolum_program` (`program_id`),
  KEY `idx_bolumler_yayin_tarihi` (`yayin_tarihi`),
  CONSTRAINT `fk_bolum_program` FOREIGN KEY (`program_id`) REFERENCES `programlar` (`program_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `bolumler`
--

LOCK TABLES `bolumler` WRITE;
/*!40000 ALTER TABLE `bolumler` DISABLE KEYS */;
INSERT INTO `bolumler` VALUES (1,1,'Yapay Zeka Temelleri',45,'2026-10-01'),(2,1,'Veri Tabani Tasarimi',50,'2026-10-08'),(3,2,'Yeni Dalga Sinema',40,'2026-10-03'),(4,3,'Kara Delikler',55,'2026-10-05'),(5,4,'Ilk Yatirim Turu',38,'2026-10-07'),(6,5,'Anadolu Uygarliklari',60,'2026-10-09'),(7,6,'Uyku ve Odaklanma',35,'2026-10-11'),(8,7,'Film Muzikleri',42,'2026-10-13'),(9,8,'Bagimsiz Oyunlar',48,'2026-10-15'),(10,10,'Klasik Romanlar',44,'2026-10-17');
/*!40000 ALTER TABLE `bolumler` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_bolum_sure_kontrol_bi
BEFORE INSERT ON bolumler
FOR EACH ROW
BEGIN
    IF NEW.sure_dakika <= 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Bolum suresi 0 dakikadan buyuk olmalidir.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `dinleme_arsivi`
--

DROP TABLE IF EXISTS `dinleme_arsivi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dinleme_arsivi` (
  `arsiv_id` int(11) NOT NULL AUTO_INCREMENT,
  `eski_istatistik_id` int(11) NOT NULL,
  `bolum_id` int(11) NOT NULL,
  `dinleyici_id` int(11) NOT NULL,
  `dinlenen_dakika` int(11) NOT NULL,
  `tamamlandi_mi` tinyint(1) NOT NULL,
  `arsivlenme_tarihi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`arsiv_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dinleme_arsivi`
--

LOCK TABLES `dinleme_arsivi` WRITE;
/*!40000 ALTER TABLE `dinleme_arsivi` DISABLE KEYS */;
/*!40000 ALTER TABLE `dinleme_arsivi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `dinleme_istatistikleri`
--

DROP TABLE IF EXISTS `dinleme_istatistikleri`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dinleme_istatistikleri` (
  `istatistik_id` int(11) NOT NULL AUTO_INCREMENT,
  `bolum_id` int(11) NOT NULL,
  `dinleyici_id` int(11) NOT NULL,
  `dinlenen_dakika` int(11) NOT NULL DEFAULT 0,
  `tamamlandi_mi` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`istatistik_id`),
  KEY `fk_ist_bolum` (`bolum_id`),
  KEY `fk_ist_dinleyici` (`dinleyici_id`),
  CONSTRAINT `fk_ist_bolum` FOREIGN KEY (`bolum_id`) REFERENCES `bolumler` (`bolum_id`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_ist_dinleyici` FOREIGN KEY (`dinleyici_id`) REFERENCES `dinleyiciler` (`dinleyici_id`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dinleme_istatistikleri`
--

LOCK TABLES `dinleme_istatistikleri` WRITE;
/*!40000 ALTER TABLE `dinleme_istatistikleri` DISABLE KEYS */;
INSERT INTO `dinleme_istatistikleri` VALUES (1,1,1,45,1),(2,1,2,45,1),(3,1,3,30,0),(4,2,1,50,1),(5,2,2,25,0),(6,3,4,40,1),(7,4,5,55,1),(8,5,6,38,1),(9,6,7,40,0),(10,7,8,35,1);
/*!40000 ALTER TABLE `dinleme_istatistikleri` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_dinleme_sure_kontrol_bu
BEFORE UPDATE ON dinleme_istatistikleri
FOR EACH ROW
BEGIN
    DECLARE v_bolum_sure INT;

    SELECT sure_dakika
      INTO v_bolum_sure
      FROM bolumler
     WHERE bolum_id = NEW.bolum_id;

    IF NEW.dinlenen_dakika < 0 THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Dinlenen dakika negatif olamaz.';
    END IF;

    IF v_bolum_sure IS NOT NULL AND NEW.dinlenen_dakika > v_bolum_sure THEN
        SIGNAL SQLSTATE '45000'
        SET MESSAGE_TEXT = 'Dinlenen dakika bolum suresinden fazla olamaz.';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_dinleme_arsivle_bd
BEFORE DELETE ON dinleme_istatistikleri
FOR EACH ROW
BEGIN
    INSERT INTO dinleme_arsivi (
        eski_istatistik_id,
        bolum_id,
        dinleyici_id,
        dinlenen_dakika,
        tamamlandi_mi
    )
    VALUES (
        OLD.istatistik_id,
        OLD.bolum_id,
        OLD.dinleyici_id,
        OLD.dinlenen_dakika,
        OLD.tamamlandi_mi
    );
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `dinleyiciler`
--

DROP TABLE IF EXISTS `dinleyiciler`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dinleyiciler` (
  `dinleyici_id` int(11) NOT NULL AUTO_INCREMENT,
  `kullanici_adi` varchar(60) NOT NULL,
  `ulke` varchar(60) NOT NULL DEFAULT 'Turkiye',
  PRIMARY KEY (`dinleyici_id`),
  UNIQUE KEY `kullanici_adi` (`kullanici_adi`),
  KEY `idx_dinleyiciler_ulke` (`ulke`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dinleyiciler`
--

LOCK TABLES `dinleyiciler` WRITE;
/*!40000 ALTER TABLE `dinleyiciler` DISABLE KEYS */;
INSERT INTO `dinleyiciler` VALUES (1,'ayse_y','Turkiye'),(2,'mert_k','Turkiye'),(3,'deniz_b','Almanya'),(4,'zeynep_t','Turkiye'),(5,'kagan_a','Hollanda'),(6,'selin_m','Turkiye'),(7,'burak_d','Ingiltere'),(8,'ece_s','Turkiye'),(9,'emre_c','Kanada'),(10,'irem_n','Turkiye');
/*!40000 ALTER TABLE `dinleyiciler` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `konuklar`
--

DROP TABLE IF EXISTS `konuklar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `konuklar` (
  `konuk_id` int(11) NOT NULL AUTO_INCREMENT,
  `ad_soyad` varchar(100) NOT NULL,
  `uzmanlik` varchar(100) NOT NULL DEFAULT 'Konuk',
  PRIMARY KEY (`konuk_id`),
  KEY `idx_konuk_ad_soyad` (`ad_soyad`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `konuklar`
--

LOCK TABLES `konuklar` WRITE;
/*!40000 ALTER TABLE `konuklar` DISABLE KEYS */;
INSERT INTO `konuklar` VALUES (1,'Efe Deniz Kizilhan','Bilgisayar Muhendisi'),(2,'Nisa Nur Kavusan','Bilgisayar Muhendisi'),(3,'Dr. Deniz Acar','Astrofizikci'),(4,'Zeynep Arslan','Girisimci'),(5,'Prof. Kerem Yilmaz','Yakin Cag Tarihi'),(6,'Dyt. Ece Aydin','Beslenme Uzmani'),(7,'Burak Sahin','Ses Tasarimcisi'),(8,'Canan Koc','Oyun Gelistirici'),(9,'Emre Ozdemir','Ekonomist'),(10,'Irem Kurt','Editor');
/*!40000 ALTER TABLE `konuklar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `programlar`
--

DROP TABLE IF EXISTS `programlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `programlar` (
  `program_id` int(11) NOT NULL AUTO_INCREMENT,
  `baslik` varchar(120) NOT NULL,
  `kategori` varchar(60) NOT NULL DEFAULT 'Genel',
  `abone_sayisi` int(11) NOT NULL DEFAULT 0,
  `aktif_mi` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`program_id`),
  UNIQUE KEY `baslik` (`baslik`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `programlar`
--

LOCK TABLES `programlar` WRITE;
/*!40000 ALTER TABLE `programlar` DISABLE KEYS */;
INSERT INTO `programlar` VALUES (1,'Teknoloji Sohbetleri','Teknoloji',4,1),(2,'Sinema Masasi','Kultur',1,1),(3,'Bilim Guncel','Bilim',1,1),(4,'Girisim Hikayeleri','Is Dunyasi',1,1),(5,'Tarih Notlari','Tarih',1,1),(6,'Saglikli Yasam','Saglik',1,1),(7,'Muzik Odasi','Muzik',0,1),(8,'Oyun Dunyasi','Oyun',1,1),(9,'Ekonomi Gundemi','Ekonomi',0,1),(10,'Kitap Kulubu','Edebiyat',1,1);
/*!40000 ALTER TABLE `programlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sponsorlar`
--

DROP TABLE IF EXISTS `sponsorlar`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `sponsorlar` (
  `sponsor_id` int(11) NOT NULL AUTO_INCREMENT,
  `marka_adi` varchar(100) NOT NULL,
  `program_id` int(11) DEFAULT NULL,
  `butce_tl` decimal(10,2) NOT NULL DEFAULT 0.00,
  PRIMARY KEY (`sponsor_id`),
  UNIQUE KEY `marka_adi` (`marka_adi`),
  KEY `fk_sponsor_program` (`program_id`),
  CONSTRAINT `fk_sponsor_program` FOREIGN KEY (`program_id`) REFERENCES `programlar` (`program_id`) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sponsorlar`
--

LOCK TABLES `sponsorlar` WRITE;
/*!40000 ALTER TABLE `sponsorlar` DISABLE KEYS */;
INSERT INTO `sponsorlar` VALUES (1,'SesMarka',1,15000.00),(2,'KahveMolasi',2,8000.00),(3,'KodAkademi',1,20000.00),(4,'KitapciDostu',10,6000.00),(5,'FitKutu',6,9500.00),(6,'BulutDepo',4,18000.00),(7,'ZamanSaat',5,7000.00),(8,'KulaklikPro',7,12000.00),(9,'OyunKutusu',8,11000.00),(10,'FinansRehber',9,14000.00);
/*!40000 ALTER TABLE `sponsorlar` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary table structure for view `vw_program_ozet`
--

DROP TABLE IF EXISTS `vw_program_ozet`;
/*!50001 DROP VIEW IF EXISTS `vw_program_ozet`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_program_ozet` AS SELECT
 1 AS `program_id`,
  1 AS `baslik`,
  1 AS `kategori`,
  1 AS `bolum_sayisi`,
  1 AS `toplam_sure_dakika` */;
SET character_set_client = @saved_cs_client;

--
-- Temporary table structure for view `vw_sponsor_program`
--

DROP TABLE IF EXISTS `vw_sponsor_program`;
/*!50001 DROP VIEW IF EXISTS `vw_sponsor_program`*/;
SET @saved_cs_client     = @@character_set_client;
SET character_set_client = utf8;
/*!50001 CREATE VIEW `vw_sponsor_program` AS SELECT
 1 AS `marka_adi`,
  1 AS `butce_tl`,
  1 AS `baslik`,
  1 AS `kategori` */;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'podcast_platformu'
--
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_abonelik_ekle_guvenli` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_abonelik_ekle_guvenli`(
    IN p_dinleyici_id INT,
    IN p_program_id INT,
    IN p_tarih DATE
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
    END;

    START TRANSACTION;
    INSERT INTO abonelikler (dinleyici_id, program_id, baslangic_tarihi)
    VALUES (p_dinleyici_id, p_program_id, p_tarih);
    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_arsiv_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_arsiv_listele`()
BEGIN
    SELECT arsiv_id, eski_istatistik_id, bolum_id, dinleyici_id, dinlenen_dakika, arsivlenme_tarihi
    FROM dinleme_arsivi
    ORDER BY arsiv_id DESC;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_bolumleri_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_bolumleri_listele`()
BEGIN
    SELECT b.bolum_id, p.baslik AS program_adi, b.bolum_basligi, b.sure_dakika, b.yayin_tarihi
    FROM bolumler b
    INNER JOIN programlar p ON b.program_id = p.program_id
    ORDER BY b.bolum_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_bolum_ekle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_bolum_ekle`(
    IN p_program_id INT,
    IN p_bolum_basligi VARCHAR(150),
    IN p_sure_dakika INT,
    IN p_yayin_tarihi DATE
)
BEGIN
    INSERT INTO bolumler (program_id, bolum_basligi, sure_dakika, yayin_tarihi)
    VALUES (p_program_id, p_bolum_basligi, p_sure_dakika, p_yayin_tarihi);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_bolum_sil` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_bolum_sil`(
    IN p_bolum_id INT
)
BEGIN
    DELETE FROM bolumler
    WHERE bolum_id = p_bolum_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_bolum_sure_guncelle` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_bolum_sure_guncelle`(
    IN p_bolum_id INT,
    IN p_yeni_sure INT
)
BEGIN
    UPDATE bolumler
    SET sure_dakika = p_yeni_sure
    WHERE bolum_id = p_bolum_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_cok_dinlenen_bolumler` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_cok_dinlenen_bolumler`()
BEGIN
    SELECT b.bolum_id, b.bolum_basligi, COUNT(d.istatistik_id) AS dinlenme_sayisi, SUM(d.dinlenen_dakika) AS toplam_dakika
    FROM bolumler b
    INNER JOIN dinleme_istatistikleri d ON b.bolum_id = d.bolum_id
    GROUP BY b.bolum_id, b.bolum_basligi
    HAVING COUNT(d.istatistik_id) >= 2;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_dinleme_kaydet` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_dinleme_kaydet`(
    IN p_bolum_id INT,
    IN p_dinleyici_id INT,
    IN p_dinlenen_dakika INT,
    IN p_tamamlandi_mi TINYINT(1)
)
BEGIN
    INSERT INTO dinleme_istatistikleri (bolum_id, dinleyici_id, dinlenen_dakika, tamamlandi_mi)
    VALUES (p_bolum_id, p_dinleyici_id, p_dinlenen_dakika, p_tamamlandi_mi);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_program_sponsor_listele` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_program_sponsor_listele`()
BEGIN
    SELECT p.program_id, p.baslik AS program_adi, s.marka_adi, s.butce_tl
    FROM programlar p
    LEFT JOIN sponsorlar s ON p.program_id = s.program_id
    ORDER BY p.program_id;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_uzun_bolumler` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_unicode_ci */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_uzun_bolumler`()
BEGIN
    SELECT bolum_id, bolum_basligi, sure_dakika
    FROM bolumler
    WHERE sure_dakika > (SELECT AVG(sure_dakika) FROM bolumler);
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Current Database: `podcast_platformu`
--

USE `podcast_platformu`;

--
-- Final view structure for view `vw_program_ozet`
--

/*!50001 DROP VIEW IF EXISTS `vw_program_ozet`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_program_ozet` AS select `p`.`program_id` AS `program_id`,`p`.`baslik` AS `baslik`,`p`.`kategori` AS `kategori`,count(`b`.`bolum_id`) AS `bolum_sayisi`,sum(`b`.`sure_dakika`) AS `toplam_sure_dakika` from (`programlar` `p` left join `bolumler` `b` on(`b`.`program_id` = `p`.`program_id`)) group by `p`.`program_id`,`p`.`baslik`,`p`.`kategori` */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_sponsor_program`
--

/*!50001 DROP VIEW IF EXISTS `vw_sponsor_program`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_unicode_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_sponsor_program` AS select `s`.`marka_adi` AS `marka_adi`,`s`.`butce_tl` AS `butce_tl`,`p`.`baslik` AS `baslik`,`p`.`kategori` AS `kategori` from (`sponsorlar` `s` join `programlar` `p` on(`s`.`program_id` = `p`.`program_id`)) */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-20 15:21:09
