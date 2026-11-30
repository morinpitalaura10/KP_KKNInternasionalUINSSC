-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: kkn_internasional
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
-- Table structure for table `dokumen_pendaftaran`
--

DROP TABLE IF EXISTS `dokumen_pendaftaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `dokumen_pendaftaran` (
  `id_dokumen` int(11) NOT NULL AUTO_INCREMENT,
  `id_pendaftaran` int(11) NOT NULL,
  `id_persyaratan` int(11) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `status` enum('Menunggu','Valid','Revisi','Ditolak') NOT NULL DEFAULT 'Menunggu',
  `uploaded_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_dokumen`),
  KEY `fk_dokumen_pendaftaran` (`id_pendaftaran`),
  KEY `fk_dokumen_persyaratan` (`id_persyaratan`),
  CONSTRAINT `fk_dokumen_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_dokumen_persyaratan` FOREIGN KEY (`id_persyaratan`) REFERENCES `persyaratan` (`id_persyaratan`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=151 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `dokumen_pendaftaran`
--

LOCK TABLES `dokumen_pendaftaran` WRITE;
/*!40000 ALTER TABLE `dokumen_pendaftaran` DISABLE KEYS */;
INSERT INTO `dokumen_pendaftaran` VALUES (1,13,1,'/uploads/dokumen/2108107001_1.pdf','Valid','2026-09-06 05:56:49'),(2,13,2,'/uploads/dokumen/2108107001_2.pdf','Valid','2026-09-06 05:56:49'),(3,13,3,'/uploads/dokumen/2108107001_3.pdf','Valid','2026-09-06 05:56:49'),(4,13,4,'/uploads/dokumen/2108107001_4.pdf','Valid','2026-09-06 05:56:49'),(5,13,5,'/uploads/dokumen/2108107001_5.pdf','Valid','2026-09-06 05:56:49'),(6,13,6,'/uploads/dokumen/2108107001_6.jpg','Valid','2026-09-06 05:56:49'),(7,2,1,'/uploads/dokumen/2108107002_1.pdf','Menunggu','2026-09-08 05:56:49'),(8,2,2,'/uploads/dokumen/2108107002_2.pdf','Revisi','2026-09-08 05:56:49'),(9,2,3,'/uploads/dokumen/2108107002_3.pdf','Menunggu','2026-09-08 05:56:49'),(10,2,4,'/uploads/dokumen/2108107002_4.pdf','Menunggu','2026-09-08 05:56:49'),(11,2,5,'/uploads/dokumen/2108107002_5.pdf','Menunggu','2026-09-08 05:56:49'),(12,2,6,'/uploads/dokumen/2108107002_6.jpg','Menunggu','2026-09-08 05:56:49'),(13,3,1,'/uploads/dokumen/2108201015_1.pdf','Valid','2026-09-10 05:56:49'),(14,3,2,'/uploads/dokumen/2108201015_2.pdf','Revisi','2026-09-10 05:56:49'),(15,3,3,'/uploads/dokumen/2108201015_3.pdf','Revisi','2026-09-10 05:56:49'),(16,3,4,'/uploads/dokumen/2108201015_4.pdf','Valid','2026-09-10 05:56:49'),(17,3,5,'/uploads/dokumen/2108201015_5.pdf','Valid','2026-09-10 05:56:49'),(18,3,6,'/uploads/dokumen/2108201015_6.jpg','Valid','2026-09-10 05:56:49'),(19,4,1,'/uploads/dokumen/2108302020_1.pdf','Valid','2026-09-12 05:56:49'),(20,4,2,'/uploads/dokumen/2108302020_2.pdf','Valid','2026-09-12 05:56:49'),(21,4,3,'/uploads/dokumen/2108302020_3.pdf','Valid','2026-09-12 05:56:49'),(22,4,4,'/uploads/dokumen/2108302020_4.pdf','Valid','2026-09-12 05:56:49'),(23,4,5,'/uploads/dokumen/2108302020_5.pdf','Valid','2026-09-12 05:56:49'),(24,4,6,'/uploads/dokumen/2108302020_6.jpg','Valid','2026-09-12 05:56:49'),(25,5,1,'/uploads/dokumen/2108403010_1.pdf','Menunggu','2026-09-14 05:56:49'),(26,5,2,'/uploads/dokumen/2108403010_2.pdf','Menunggu','2026-09-14 05:56:49'),(27,5,3,'/uploads/dokumen/2108403010_3.pdf','Menunggu','2026-09-14 05:56:49'),(28,5,4,'/uploads/dokumen/2108403010_4.pdf','Menunggu','2026-09-14 05:56:49'),(29,5,5,'/uploads/dokumen/2108403010_5.pdf','Menunggu','2026-09-14 05:56:49'),(30,5,6,'/uploads/dokumen/2108403010_6.jpg','Menunggu','2026-09-14 05:56:49'),(31,6,1,'/uploads/dokumen/2108504005_1.pdf','Valid','2026-09-16 05:56:49'),(32,6,2,'/uploads/dokumen/2108504005_2.pdf','Valid','2026-09-16 05:56:49'),(33,6,3,'/uploads/dokumen/2108504005_3.pdf','Valid','2026-09-16 05:56:49'),(34,6,4,'/uploads/dokumen/2108504005_4.pdf','Valid','2026-09-16 05:56:49'),(35,6,5,'/uploads/dokumen/2108504005_5.pdf','Valid','2026-09-16 05:56:49'),(36,6,6,'/uploads/dokumen/2108504005_6.jpg','Valid','2026-09-16 05:56:49'),(37,7,1,'/uploads/dokumen/2108107023_1.pdf','Valid','2026-09-18 05:56:49'),(38,7,2,'/uploads/dokumen/2108107023_2.pdf','Revisi','2026-09-18 05:56:49'),(39,7,3,'/uploads/dokumen/2108107023_3.pdf','Revisi','2026-09-18 05:56:49'),(40,7,4,'/uploads/dokumen/2108107023_4.pdf','Valid','2026-09-18 05:56:49'),(41,7,5,'/uploads/dokumen/2108107023_5.pdf','Valid','2026-09-18 05:56:49'),(42,7,6,'/uploads/dokumen/2108107023_6.jpg','Valid','2026-09-18 05:56:49'),(43,8,1,'/uploads/dokumen/2108201033_1.pdf','Menunggu','2026-09-20 05:56:49'),(44,8,2,'/uploads/dokumen/2108201033_2.pdf','Menunggu','2026-09-20 05:56:49'),(45,8,3,'/uploads/dokumen/2108201033_3.pdf','Menunggu','2026-09-20 05:56:49'),(46,8,4,'/uploads/dokumen/2108201033_4.pdf','Menunggu','2026-09-20 05:56:49'),(47,8,5,'/uploads/dokumen/2108201033_5.pdf','Menunggu','2026-09-20 05:56:49'),(48,8,6,'/uploads/dokumen/2108201033_6.jpg','Menunggu','2026-09-20 05:56:49'),(49,9,1,'/uploads/dokumen/2108302041_1.pdf','Valid','2026-09-22 05:56:49'),(50,9,2,'/uploads/dokumen/2108302041_2.pdf','Valid','2026-09-22 05:56:49'),(51,9,3,'/uploads/dokumen/2108302041_3.pdf','Valid','2026-09-22 05:56:49'),(52,9,4,'/uploads/dokumen/2108302041_4.pdf','Valid','2026-09-22 05:56:49'),(53,9,5,'/uploads/dokumen/2108302041_5.pdf','Valid','2026-09-22 05:56:49'),(54,9,6,'/uploads/dokumen/2108302041_6.jpg','Valid','2026-09-22 05:56:49'),(55,10,1,'/uploads/dokumen/2108403055_1.pdf','Menunggu','2026-09-24 05:56:50'),(56,10,2,'/uploads/dokumen/2108403055_2.pdf','Menunggu','2026-09-24 05:56:50'),(57,10,3,'/uploads/dokumen/2108403055_3.pdf','Menunggu','2026-09-24 05:56:50'),(58,10,4,'/uploads/dokumen/2108403055_4.pdf','Menunggu','2026-09-24 05:56:50'),(59,10,5,'/uploads/dokumen/2108403055_5.pdf','Menunggu','2026-09-24 05:56:50'),(60,10,6,'/uploads/dokumen/2108403055_6.jpg','Menunggu','2026-09-24 05:56:50'),(61,11,1,'/uploads/dokumen/2108504018_1.pdf','Valid','2026-09-26 05:56:50'),(62,11,2,'/uploads/dokumen/2108504018_2.pdf','Valid','2026-09-26 05:56:50'),(63,11,3,'/uploads/dokumen/2108504018_3.pdf','Valid','2026-09-26 05:56:50'),(64,11,4,'/uploads/dokumen/2108504018_4.pdf','Valid','2026-09-26 05:56:50'),(65,11,5,'/uploads/dokumen/2108504018_5.pdf','Valid','2026-09-26 05:56:50'),(66,11,6,'/uploads/dokumen/2108504018_6.jpg','Valid','2026-09-26 05:56:50'),(67,12,1,'/uploads/dokumen/2108107044_1.pdf','Menunggu','2026-09-28 05:56:50'),(68,12,2,'/uploads/dokumen/2108107044_2.pdf','Menunggu','2026-09-28 05:56:50'),(69,12,3,'/uploads/dokumen/2108107044_3.pdf','Menunggu','2026-09-28 05:56:50'),(70,12,4,'/uploads/dokumen/2108107044_4.pdf','Menunggu','2026-09-28 05:56:50'),(71,12,5,'/uploads/dokumen/2108107044_5.pdf','Menunggu','2026-09-28 05:56:50'),(72,12,6,'/uploads/dokumen/2108107044_6.jpg','Menunggu','2026-09-28 05:56:50'),(103,25,27,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:02'),(104,25,28,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:02'),(105,25,29,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:02'),(106,25,30,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:02'),(107,25,31,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:02'),(108,25,32,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:02'),(109,26,27,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(110,26,28,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(111,26,29,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(112,26,30,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(113,26,31,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(114,26,32,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(115,27,27,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(116,27,28,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(117,27,29,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(118,27,30,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(119,27,31,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(120,27,32,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(121,28,27,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(122,28,28,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(123,28,29,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(124,28,30,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(125,28,31,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(126,28,32,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(127,29,27,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(128,29,28,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(129,29,29,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(130,29,30,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(131,29,31,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(132,29,32,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(133,30,27,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(134,30,28,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(135,30,29,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(136,30,30,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(137,30,31,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(138,30,32,'/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952711906.pdf','Valid','2026-11-09 07:03:03'),(139,31,27,'/uploads/dokumen/2388010040_req27_1794207963709.pdf','Valid','2026-11-09 07:06:03'),(140,31,28,'/uploads/dokumen/2388010040_req28_1794207971246.pdf','Valid','2026-11-09 07:06:11'),(141,31,29,'/uploads/dokumen/2388010040_req29_1794207978484.pdf','Valid','2026-11-09 07:06:18'),(142,31,30,'/uploads/dokumen/2388010040_req30_1794207984603.pdf','Valid','2026-11-09 07:06:24'),(143,31,31,'/uploads/dokumen/2388010040_req31_1794207990158.pdf','Valid','2026-11-09 07:06:30'),(144,31,32,'/uploads/dokumen/2388010040_req32_1794207996881.pdf','Valid','2026-11-09 07:06:36'),(145,32,33,'/uploads/dokumen/2388010040_req33_1795991697798.pdf','Valid','2026-11-29 22:34:57'),(146,32,34,'/uploads/dokumen/2388010040_req34_1795991718205.pdf','Valid','2026-11-29 22:35:18'),(147,32,35,'/uploads/dokumen/2388010040_req35_1795997220443.pdf','Valid','2026-11-30 00:07:00'),(148,32,36,'/uploads/dokumen/2388010040_req36_1795991740231.pdf','Valid','2026-11-29 22:35:40'),(149,32,37,'/uploads/dokumen/2388010040_req37_1795991747433.pdf','Valid','2026-11-29 22:35:47'),(150,32,38,'/uploads/dokumen/2388010040_req38_1795992081097.jpeg','Valid','2026-11-29 22:41:21');
/*!40000 ALTER TABLE `dokumen_pendaftaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fakultas`
--

DROP TABLE IF EXISTS `fakultas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `fakultas` (
  `id_fakultas` int(11) NOT NULL AUTO_INCREMENT,
  `nama_fakultas` varchar(150) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_fakultas`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fakultas`
--

LOCK TABLES `fakultas` WRITE;
/*!40000 ALTER TABLE `fakultas` DISABLE KEYS */;
INSERT INTO `fakultas` VALUES (1,'FITK',1),(2,'FUA',1),(3,'FEBI',1),(4,'FASYA',1),(5,'FDKI',1);
/*!40000 ALTER TABLE `fakultas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `hasil_seleksi`
--

DROP TABLE IF EXISTS `hasil_seleksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `hasil_seleksi` (
  `id_hasil` int(11) NOT NULL AUTO_INCREMENT,
  `id_pendaftaran` int(11) NOT NULL,
  `nilai_substansi` decimal(5,2) NOT NULL,
  `nilai_wawancara` decimal(5,2) NOT NULL,
  `bobot_substansi` decimal(5,2) NOT NULL,
  `bobot_wawancara` decimal(5,2) NOT NULL,
  `nilai_akhir` decimal(5,2) NOT NULL,
  `ranking_awal` int(11) NOT NULL,
  `ranking_akhir` int(11) NOT NULL,
  `status` enum('Lolos','Tidak Lolos','Cadangan') NOT NULL,
  `catatan` text DEFAULT NULL,
  `ditetapkan_oleh` int(11) NOT NULL,
  `tanggal_penetapan` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_hasil`),
  UNIQUE KEY `id_pendaftaran` (`id_pendaftaran`),
  KEY `fk_hasil_seleksi_user` (`ditetapkan_oleh`),
  CONSTRAINT `fk_hasil_seleksi_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_hasil_seleksi_user` FOREIGN KEY (`ditetapkan_oleh`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `hasil_seleksi`
--

LOCK TABLES `hasil_seleksi` WRITE;
/*!40000 ALTER TABLE `hasil_seleksi` DISABLE KEYS */;
INSERT INTO `hasil_seleksi` VALUES (1,13,92.50,91.00,70.00,30.00,92.05,1,1,'Lolos','Catatan penetapan diverifikasi dan lolos seleksi utama.',3,'2026-10-21 14:13:26'),(2,2,89.00,88.15,70.00,30.00,88.75,3,3,'Lolos','Dinyatakan Lolos Seleksi Utama KKN Internasional.',3,'2026-10-21 14:13:27'),(3,3,87.50,86.45,70.00,30.00,87.18,6,6,'Cadangan','Dinyatakan Lolos Seleksi Utama KKN Internasional.',3,'2026-10-21 14:13:27'),(4,4,84.00,82.55,70.00,30.00,83.57,9,9,'Tidak Lolos','Dinyatakan sebagai Peserta Cadangan KKN Internasional.',3,'2026-10-21 14:13:27'),(5,5,82.00,79.90,70.00,30.00,81.37,10,10,'Tidak Lolos','Dinyatakan sebagai Peserta Cadangan KKN Internasional.',3,'2026-10-21 14:13:27'),(6,6,75.00,72.55,70.00,30.00,74.27,11,11,'Tidak Lolos','Belum memenuhi kualifikasi batas minimal penerimaan KKN Internasional.',3,'2026-10-21 14:13:27'),(7,7,72.50,71.05,70.00,30.00,72.07,12,12,'Tidak Lolos','Belum memenuhi kualifikasi batas minimal penerimaan KKN Internasional.',3,'2026-10-21 14:13:27'),(8,8,84.80,85.00,70.00,30.00,84.86,8,8,'Cadangan','Hasil kalkulasi SPK sistem seleksi otomatis LP2M.',3,'2026-10-21 14:13:27'),(9,9,91.80,85.00,70.00,30.00,89.76,2,2,'Lolos','Hasil kalkulasi SPK sistem seleksi otomatis LP2M.',3,'2026-10-21 14:13:27'),(10,10,88.20,85.00,70.00,30.00,87.24,5,5,'Lolos','Hasil kalkulasi SPK sistem seleksi otomatis LP2M.',3,'2026-10-21 14:13:27'),(11,11,90.10,85.00,70.00,30.00,88.57,4,4,'Lolos','Hasil kalkulasi SPK sistem seleksi otomatis LP2M.',3,'2026-10-21 14:13:27'),(12,12,86.90,85.00,70.00,30.00,86.33,7,7,'Cadangan','Hasil kalkulasi SPK sistem seleksi otomatis LP2M.',3,'2026-10-21 14:13:27'),(20,31,92.50,94.00,50.00,50.00,93.25,1,1,'Lolos','Sangat direkomendasikan sebagai Ketua Delegasi KKN Internasional Gelombang 3.',3,'2026-11-09 14:00:00'),(21,27,90.00,91.50,50.00,50.00,90.75,2,2,'Lolos','Kompetensi akademik dan bahasa asing sangat unggul.',3,'2026-11-09 14:00:00'),(22,26,88.50,89.00,50.00,50.00,88.75,3,3,'Lolos','Memenuhi seluruh kualifikasi delegasi KKN Internasional.',3,'2026-11-09 14:00:00'),(23,28,86.00,87.50,50.00,50.00,86.75,4,4,'Lolos','Aktif berorganisasi dan siap mengabdi di negara penempatan.',3,'2026-11-09 14:00:00'),(24,30,84.50,85.00,50.00,50.00,84.75,5,5,'Lolos','Memenuhi kriteria seleksi administrasi dan wawancara.',3,'2026-11-09 14:00:00'),(25,29,82.00,83.50,50.00,50.00,82.75,6,6,'Lolos','Lolos seleksi delegasi KKN Internasional Gelombang 3.',3,'2026-11-09 14:00:00'),(26,25,74.00,72.00,50.00,50.00,73.00,7,7,'Tidak Lolos','Nilai akhir belum memenuhi batas kuota tertinggi.',3,'2026-11-09 14:00:00');
/*!40000 ALTER TABLE `hasil_seleksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `informasi`
--

DROP TABLE IF EXISTS `informasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `informasi` (
  `id_informasi` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `isi` text NOT NULL,
  `gambar` varchar(255) DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_informasi`),
  KEY `fk_informasi_periode` (`id_periode`),
  KEY `fk_informasi_user` (`id_user`),
  CONSTRAINT `fk_informasi_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_informasi_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `informasi`
--

LOCK TABLES `informasi` WRITE;
/*!40000 ALTER TABLE `informasi` DISABLE KEYS */;
INSERT INTO `informasi` VALUES (2,2,1,'Apa itu KKN Internasional','KKN Internasional adalah program pengabdian kepada masyarakat yang dilaksanakan oleh mahasiswa UINSSC di luar negeri, dengan tujuan meningkatkan kompetensi, wawasan global, serta memberikan konstribusi nyata bagi masyarakat di lokasi penempatan.','/uploads/informasi/info_WhatsApp_Image_2026-11-08_at_8_10_18_PM_1794143657501.jpeg',0,'2026-10-04 13:31:26','2026-11-28 10:14:36'),(3,NULL,1,'Tentang KKN Internasional','KKN Internasional adalah program pengabdian kepada masyarakat yang dilaksanakan oleh mahasiswa UINSSC di luar negeri, dengan tujuan meningkatkan kompetensi, wawasan global, serta memberikan kontribusi nyata bagi masyarakat di lokasi penempatan.','/uploads/informasi/info_WhatsApp_Image_2026-11-08_at_8_13_37_PM_1794144677362.jpeg',1,'2026-11-08 13:31:22','2026-11-29 22:28:32'),(4,NULL,1,'KKN Internasional','Beda dengan regular','/uploads/informasi/info_WhatsApp_Image_2026-11-08_at_8_10_18_PM_1794145192479.jpeg',0,'2026-11-08 13:40:00','2026-11-08 13:40:00'),(6,4,3,'Tentang KKN Internasional Gelombang 3','Program Kuliah Kerja Nyata (KKN) Internasional UIN Siber Syekh Nurjati Cirebon Gelombang 3 Tahun 2026 merupakan program pengabdian masyarakat lintas negara di kawasan Asia Tenggara (Thailand dan Malaysia). Program ini dirancang untuk membekali mahasiswa dengan pengalaman kolaborasi internasional, diplomasi budaya Islam moderat, serta pengajaran dan pemberdayaan komunitas internasional.','/uinssc_delegates.jpg',0,'2026-11-09 07:03:02','2026-11-29 22:28:25');
/*!40000 ALTER TABLE `informasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kriteria_seleksi`
--

DROP TABLE IF EXISTS `kriteria_seleksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kriteria_seleksi` (
  `id_kriteria` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) NOT NULL,
  `nama_kriteria` varchar(150) NOT NULL,
  `bobot` decimal(5,2) NOT NULL,
  `nilai_maksimal` decimal(5,2) NOT NULL,
  `jenis` varchar(50) NOT NULL,
  `metode_nilai` varchar(100) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_kriteria`),
  KEY `fk_kriteria_seleksi_periode` (`id_periode`),
  CONSTRAINT `fk_kriteria_seleksi_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=29 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kriteria_seleksi`
--

LOCK TABLES `kriteria_seleksi` WRITE;
/*!40000 ALTER TABLE `kriteria_seleksi` DISABLE KEYS */;
INSERT INTO `kriteria_seleksi` VALUES (1,1,'Indeks Prestasi Kumulatif (IPK)',25.00,100.00,'Akademik','Konversi Skala 100',1),(2,1,'Kemampuan Bahasa Asing (TOEFL/IELTS)',20.00,100.00,'Kompetensi','Konversi Skor TOEFL',1),(3,1,'Pengalaman Organisasi & Kepemimpinan',15.00,100.00,'Non-Akademik','Penilaian Manual (Skala 1-100)',1),(4,1,'Motivasi & Esai Pribadi',20.00,100.00,'Substansi','Penilaian Manual (Skala 1-100)',1),(5,1,'Kelengkapan Dokumen Administratif',20.00,100.00,'Administratif','Checklist Verifikasi',1),(8,2,'Indeks Prestasi Kumulatif (IPK)',25.00,100.00,'Akademik','Konversi Skala 100',1),(9,2,'Kemampuan Bahasa Asing (TOEFL/IELTS)',20.00,100.00,'Kompetensi','Konversi Skor TOEFL',1),(10,2,'Pengalaman Organisasi & Kepemimpinan',15.00,100.00,'Non-Akademik','Penilaian Manual (Skala 1-100)',1),(11,2,'Motivasi & Esai Pribadi',20.00,100.00,'Substansi','Penilaian Manual (Skala 1-100)',1),(12,2,'Kelengkapan Dokumen Administratif',20.00,100.00,'Administratif','Checklist Verifikasi',1),(19,4,'Indeks Prestasi Kumulatif (IPK)',25.00,100.00,'Akademik','Konversi Skala 100',1),(20,4,'Kemampuan Bahasa Asing (TOEFL/IELTS)',20.00,100.00,'Kompetensi','Konversi Skor TOEFL',1),(21,4,'Pengalaman Organisasi & Kepemimpinan',15.00,100.00,'Non-Akademik','Penilaian Manual (Skala 1-100)',1),(22,4,'Motivasi & Esai Pribadi',20.00,100.00,'Substansi','Penilaian Manual (Skala 1-100)',1),(23,4,'Kelengkapan Dokumen Administratif',20.00,100.00,'Administratif','Checklist Verifikasi',1),(24,5,'Indeks Prestasi Kumulatif (IPK)',25.00,100.00,'Akademik','Konversi Skala 100',1),(25,5,'Kemampuan Bahasa Asing (TOEFL/IELTS)',20.00,100.00,'Kompetensi','Konversi Skor TOEFL',1),(26,5,'Pengalaman Organisasi & Kepemimpinan',15.00,100.00,'Non-Akademik','Penilaian Manual (Skala 1-100)',1),(27,5,'Motivasi & Esai Pribadi',20.00,100.00,'Substansi','Penilaian Manual (Skala 1-100)',1),(28,5,'Kelengkapan Dokumen Administratif',20.00,100.00,'Administratif','Checklist Verifikasi',1);
/*!40000 ALTER TABLE `kriteria_seleksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `kriteria_wawancara`
--

DROP TABLE IF EXISTS `kriteria_wawancara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `kriteria_wawancara` (
  `id_kriteria_wawancara` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) NOT NULL,
  `nama_kriteria` varchar(150) NOT NULL,
  `bobot` decimal(5,2) NOT NULL,
  `nilai_maksimal` decimal(5,2) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_kriteria_wawancara`),
  KEY `fk_kriteria_wawancara_periode` (`id_periode`),
  CONSTRAINT `fk_kriteria_wawancara_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=25 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kriteria_wawancara`
--

LOCK TABLES `kriteria_wawancara` WRITE;
/*!40000 ALTER TABLE `kriteria_wawancara` DISABLE KEYS */;
INSERT INTO `kriteria_wawancara` VALUES (1,1,'Kemampuan Bahasa Asing (English/Arabic)',30.00,100.00,1),(2,1,'Wawasan Keislaman & Moderasi Beragama',25.00,100.00,1),(3,1,'Komitmen & Kesiapan Program Internasional',20.00,100.00,1),(4,1,'Kepribadian, Etika & Kemampuan Kerjasama',25.00,100.00,1),(8,2,'Kemampuan Bahasa Asing (English & Arabic)',30.00,100.00,1),(9,2,'Pengalaman Organisasi & Kepemimpinan',25.00,100.00,1),(10,2,'Motivasi & Esai KKN Internasional',25.00,100.00,1),(11,2,'Wawasan Keislaman, Moderasi & Komitmen Program',20.00,100.00,1),(17,4,'Kemampuan Bahasa Asing (English & Arabic)',30.00,100.00,1),(18,4,'Pengalaman Organisasi & Kepemimpinan',25.00,100.00,1),(19,4,'Motivasi & Esai KKN Internasional',25.00,100.00,1),(20,4,'Wawasan Keislaman, Moderasi & Komitmen Program',20.00,100.00,1),(21,5,'Kemampuan Bahasa Asing (English & Arabic)',30.00,100.00,1),(22,5,'Pengalaman Organisasi & Kepemimpinan',25.00,100.00,1),(23,5,'Motivasi & Esai KKN Internasional',25.00,100.00,1),(24,5,'Wawasan Keislaman, Moderasi & Komitmen Program',20.00,100.00,1);
/*!40000 ALTER TABLE `kriteria_wawancara` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `log_publikasi`
--

DROP TABLE IF EXISTS `log_publikasi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `log_publikasi` (
  `id_log` int(11) NOT NULL AUTO_INCREMENT,
  `id_user` int(11) NOT NULL,
  `id_periode` int(11) DEFAULT NULL,
  `jenis` varchar(30) NOT NULL,
  `id_referensi` int(11) DEFAULT NULL,
  `aksi` varchar(20) NOT NULL,
  `keterangan` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_log`),
  KEY `fk_log_publikasi_user` (`id_user`),
  KEY `idx_log_publikasi_periode` (`id_periode`),
  CONSTRAINT `fk_log_publikasi_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `log_publikasi`
--

LOCK TABLES `log_publikasi` WRITE;
/*!40000 ALTER TABLE `log_publikasi` DISABLE KEYS */;
INSERT INTO `log_publikasi` VALUES (1,3,1,'timeline',1,'Publish','Tahapan jadwal timeline \"Pendaftaran & Unggah Berkas Persyaratan\" dipublikasikan.','2026-11-03 15:27:26'),(2,25,2,'timeline',17,'Private','Tahapan jadwal timeline \"Pelaporan Akhir, Seminar Hasil & Evaluasi\" diubah menjadi Private.','2026-11-08 17:24:58'),(3,25,2,'timeline',17,'Publish','Tahapan jadwal timeline \"Pelaporan Akhir, Seminar Hasil & Evaluasi\" diubah menjadi Publish.','2026-11-08 17:35:54'),(4,25,2,'timeline',15,'Private','Tahapan jadwal timeline \"Pembekalan, Orientasi & Pengurusan Paspor/Visa\" diubah menjadi Private.','2026-11-08 17:36:18'),(5,25,2,'timeline',15,'Publish','Tahapan jadwal timeline \"Pembekalan, Orientasi & Pengurusan Paspor/Visa\" diubah menjadi Publish.','2026-11-08 17:36:32'),(6,25,2,'timeline',18,'Publish','Tahapan baru \"Pelaporan\" dibuat dengan status Publish.','2026-11-08 17:39:18'),(7,25,2,'timeline',19,'Publish','Tahapan baru \"Seleksi Wanita\" dibuat dengan status Publish.','2026-11-08 17:51:02'),(8,3,2,'timeline',20,'Publish','Tahapan baru \"Tahapan Tambahan Masa Depan\" dibuat dengan status Publish.','2026-11-08 18:00:36'),(9,25,4,'pengumuman',5,'Publish','Pengumuman baru \"Pengumuman tentang pekerjaan KKN Internasional\" dibuat dengan status Publish.','2026-11-09 00:53:23'),(10,3,1,'hasil_seleksi',1,'Publish','Publikasi resmi hasil seleksi \"KKN Internasional Gelombang 1\" (12 peserta) berhasil dibuka ke mahasiswa.','2026-11-09 01:05:58'),(11,3,1,'hasil_seleksi',1,'Private','Publikasi hasil seleksi \"KKN Internasional Gelombang 1\" ditarik kembali ke status Draft/Private.','2026-11-09 01:05:58'),(12,3,4,'hasil_seleksi',4,'Publish','Publikasi resmi hasil akhir dan SK Kelulusan KKN Internasional Gelombang 3 (2026)','2026-11-09 07:41:17'),(13,25,4,'hasil_seleksi',4,'Private','Publikasi hasil seleksi \"KKN Internasional Gelombang 3\" ditarik kembali ke status Draft/Private.','2026-11-09 07:52:54'),(14,25,4,'hasil_seleksi',4,'Publish','Publikasi resmi hasil seleksi \"KKN Internasional Gelombang 3\" (7 peserta) berhasil dibuka ke mahasiswa.','2026-11-09 07:53:06'),(15,25,4,'hasil_seleksi',4,'Private','Publikasi hasil seleksi \"KKN Internasional Gelombang 3\" ditarik kembali ke status Draft/Private.','2026-11-10 04:55:09'),(16,25,4,'hasil_seleksi',4,'Publish','Publikasi resmi hasil seleksi \"KKN Internasional Gelombang 3\" (7 peserta) berhasil dibuka ke mahasiswa.','2026-11-10 04:56:11');
/*!40000 ALTER TABLE `log_publikasi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mahasiswa`
--

DROP TABLE IF EXISTS `mahasiswa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `mahasiswa` (
  `id_mahasiswa` int(11) NOT NULL AUTO_INCREMENT,
  `id_user` int(11) NOT NULL,
  `id_fakultas` int(11) NOT NULL,
  `id_prodi` int(11) NOT NULL,
  `ipk` decimal(3,2) NOT NULL,
  `semester` tinyint(2) NOT NULL,
  `kelas` varchar(30) NOT NULL,
  `last_sync` datetime DEFAULT NULL,
  PRIMARY KEY (`id_mahasiswa`),
  UNIQUE KEY `id_user` (`id_user`),
  KEY `fk_mahasiswa_fakultas` (`id_fakultas`),
  KEY `fk_mahasiswa_prodi` (`id_prodi`),
  CONSTRAINT `fk_mahasiswa_fakultas` FOREIGN KEY (`id_fakultas`) REFERENCES `fakultas` (`id_fakultas`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_mahasiswa_prodi` FOREIGN KEY (`id_prodi`) REFERENCES `prodi` (`id_prodi`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_mahasiswa_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mahasiswa`
--

LOCK TABLES `mahasiswa` WRITE;
/*!40000 ALTER TABLE `mahasiswa` DISABLE KEYS */;
INSERT INTO `mahasiswa` VALUES (2,4,1,2,3.65,7,'A',NULL),(3,5,3,3,3.88,7,'A',NULL),(4,6,4,5,3.58,7,'A',NULL),(5,7,2,6,3.92,7,'A',NULL),(6,8,5,7,3.60,7,'A',NULL),(7,9,1,1,3.74,7,'A',NULL),(8,10,3,4,3.52,7,'A',NULL),(9,11,4,5,3.85,7,'A',NULL),(10,12,2,6,3.68,7,'A',NULL),(11,13,5,7,3.77,7,'A',NULL),(12,14,1,1,3.62,7,'A',NULL),(13,19,1,8,3.72,7,'B','2026-10-11 08:13:09'),(14,20,1,8,3.68,7,'Reguler','2026-10-11 08:16:54'),(15,21,1,9,3.68,7,'B','2026-10-11 09:10:45'),(16,22,1,8,3.60,7,'B','2026-10-12 03:29:00'),(17,23,1,8,3.59,7,'B','2026-10-12 06:00:33'),(18,24,1,8,3.63,7,'B','2026-10-19 08:15:24');
/*!40000 ALTER TABLE `mahasiswa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `negara`
--

DROP TABLE IF EXISTS `negara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `negara` (
  `id_negara` int(11) NOT NULL AUTO_INCREMENT,
  `nama_negara` varchar(100) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `foto` varchar(255) DEFAULT NULL,
  `deskripsi` text DEFAULT NULL,
  PRIMARY KEY (`id_negara`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `negara`
--

LOCK TABLES `negara` WRITE;
/*!40000 ALTER TABLE `negara` DISABLE KEYS */;
INSERT INTO `negara` VALUES (1,'Malaysia',0,'/uploads/negara/negara_WhatsApp_Image_2025-09-12_at_14_31_09_44c107e4_1791769412134.jpg','KKN Internasional Malaysia berfokus pada kolaborasi komunitas, pendidikan Islam global, dan pemberdayaan masyarakat serumpun.'),(2,'Thailand',1,'/thailand_kkn.jpg','Program KKN Thailand'),(3,'Filipina',1,'/filipina_kkn.jpg','KKN Internasional Filipina menjalin kemitraan strategis dengan komunitas muslim minoritas di kawasan Asia Tenggara.'),(5,'Brunei Darussalam',0,'/uploads/negara/negara_WIN_20251201_08_10_15_Pro_1794163662631.jpg','KKN Internasional Brunei');
/*!40000 ALTER TABLE `negara` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nilai_seleksi`
--

DROP TABLE IF EXISTS `nilai_seleksi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nilai_seleksi` (
  `id_nilai` int(11) NOT NULL AUTO_INCREMENT,
  `id_pendaftaran` int(11) NOT NULL,
  `id_kriteria` int(11) NOT NULL,
  `nilai` decimal(5,2) NOT NULL,
  `nilai_bobot` decimal(5,2) NOT NULL,
  PRIMARY KEY (`id_nilai`),
  KEY `fk_nilai_seleksi_pendaftaran` (`id_pendaftaran`),
  KEY `fk_nilai_seleksi_kriteria` (`id_kriteria`),
  CONSTRAINT `fk_nilai_seleksi_kriteria` FOREIGN KEY (`id_kriteria`) REFERENCES `kriteria_seleksi` (`id_kriteria`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_nilai_seleksi_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=76 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nilai_seleksi`
--

LOCK TABLES `nilai_seleksi` WRITE;
/*!40000 ALTER TABLE `nilai_seleksi` DISABLE KEYS */;
INSERT INTO `nilai_seleksi` VALUES (41,31,19,92.50,23.13),(42,31,20,92.50,18.50),(43,31,21,92.50,13.88),(44,31,22,92.50,18.50),(45,31,23,92.50,18.50),(46,27,19,90.00,22.50),(47,27,20,90.00,18.00),(48,27,21,90.00,13.50),(49,27,22,90.00,18.00),(50,27,23,90.00,18.00),(51,26,19,88.50,22.13),(52,26,20,88.50,17.70),(53,26,21,88.50,13.28),(54,26,22,88.50,17.70),(55,26,23,88.50,17.70),(56,28,19,86.00,21.50),(57,28,20,86.00,17.20),(58,28,21,86.00,12.90),(59,28,22,86.00,17.20),(60,28,23,86.00,17.20),(61,30,19,84.50,21.13),(62,30,20,84.50,16.90),(63,30,21,84.50,12.68),(64,30,22,84.50,16.90),(65,30,23,84.50,16.90),(66,29,19,82.00,20.50),(67,29,20,82.00,16.40),(68,29,21,82.00,12.30),(69,29,22,82.00,16.40),(70,29,23,82.00,16.40),(71,25,19,74.00,18.50),(72,25,20,74.00,14.80),(73,25,21,74.00,11.10),(74,25,22,74.00,14.80),(75,25,23,74.00,14.80);
/*!40000 ALTER TABLE `nilai_seleksi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `nilai_wawancara`
--

DROP TABLE IF EXISTS `nilai_wawancara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `nilai_wawancara` (
  `id_nilai_wawancara` int(11) NOT NULL AUTO_INCREMENT,
  `id_wawancara` int(11) NOT NULL,
  `id_kriteria_wawancara` int(11) NOT NULL,
  `nilai` decimal(5,2) NOT NULL,
  `catatan` text DEFAULT NULL,
  PRIMARY KEY (`id_nilai_wawancara`),
  KEY `fk_nilai_wawancara` (`id_wawancara`),
  KEY `fk_nilai_wawancara_kriteria` (`id_kriteria_wawancara`),
  CONSTRAINT `fk_nilai_wawancara` FOREIGN KEY (`id_wawancara`) REFERENCES `wawancara` (`id_wawancara`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_nilai_wawancara_kriteria` FOREIGN KEY (`id_kriteria_wawancara`) REFERENCES `kriteria_wawancara` (`id_kriteria_wawancara`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=93 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `nilai_wawancara`
--

LOCK TABLES `nilai_wawancara` WRITE;
/*!40000 ALTER TABLE `nilai_wawancara` DISABLE KEYS */;
INSERT INTO `nilai_wawancara` VALUES (1,1,1,90.00,'Penilaian aspek Kemampuan Bahasa Asing (English/Arabic): Skor 90/100'),(2,1,2,88.00,'Penilaian aspek Wawasan Keislaman & Moderasi Beragama: Skor 88/100'),(3,1,3,92.00,'Penilaian aspek Komitmen & Kesiapan Program Internasional: Skor 92/100'),(4,1,4,95.00,'Penilaian aspek Kepribadian, Etika & Kemampuan Kerjasama: Skor 95/100'),(5,2,1,88.00,'Penilaian aspek Kemampuan Bahasa Asing (English/Arabic): Skor 88/100'),(6,2,2,90.00,'Penilaian aspek Wawasan Keislaman & Moderasi Beragama: Skor 90/100'),(7,2,3,85.00,'Penilaian aspek Komitmen & Kesiapan Program Internasional: Skor 85/100'),(8,2,4,90.00,'Penilaian aspek Kepribadian, Etika & Kemampuan Kerjasama: Skor 90/100'),(9,3,1,85.00,'Penilaian aspek Kemampuan Bahasa Asing (English/Arabic): Skor 85/100'),(10,3,2,87.00,'Penilaian aspek Wawasan Keislaman & Moderasi Beragama: Skor 87/100'),(11,3,3,88.00,'Penilaian aspek Komitmen & Kesiapan Program Internasional: Skor 88/100'),(12,3,4,86.00,'Penilaian aspek Kepribadian, Etika & Kemampuan Kerjasama: Skor 86/100'),(13,4,1,80.00,'Penilaian aspek Kemampuan Bahasa Asing (English/Arabic): Skor 80/100'),(14,4,2,82.00,'Penilaian aspek Wawasan Keislaman & Moderasi Beragama: Skor 82/100'),(15,4,3,85.00,'Penilaian aspek Komitmen & Kesiapan Program Internasional: Skor 85/100'),(16,4,4,84.00,'Penilaian aspek Kepribadian, Etika & Kemampuan Kerjasama: Skor 84/100'),(17,5,1,78.00,'Penilaian aspek Kemampuan Bahasa Asing (English/Arabic): Skor 78/100'),(18,5,2,80.00,'Penilaian aspek Wawasan Keislaman & Moderasi Beragama: Skor 80/100'),(19,5,3,82.00,'Penilaian aspek Komitmen & Kesiapan Program Internasional: Skor 82/100'),(20,5,4,80.00,'Penilaian aspek Kepribadian, Etika & Kemampuan Kerjasama: Skor 80/100'),(21,6,1,70.00,'Penilaian aspek Kemampuan Bahasa Asing (English/Arabic): Skor 70/100'),(22,6,2,75.00,'Penilaian aspek Wawasan Keislaman & Moderasi Beragama: Skor 75/100'),(23,6,3,72.00,'Penilaian aspek Komitmen & Kesiapan Program Internasional: Skor 72/100'),(24,6,4,74.00,'Penilaian aspek Kepribadian, Etika & Kemampuan Kerjasama: Skor 74/100'),(25,7,1,68.00,'Penilaian aspek Kemampuan Bahasa Asing (English/Arabic): Skor 68/100'),(26,7,2,70.00,'Penilaian aspek Wawasan Keislaman & Moderasi Beragama: Skor 70/100'),(27,7,3,75.00,'Penilaian aspek Komitmen & Kesiapan Program Internasional: Skor 75/100'),(28,7,4,72.00,'Penilaian aspek Kepribadian, Etika & Kemampuan Kerjasama: Skor 72/100'),(29,10,1,30.00,'Nilai kriteria Kemampuan Bahasa Asing (English/Arabic)'),(30,10,2,15.00,'Nilai kriteria Wawasan Keislaman & Moderasi Beragama'),(31,10,3,15.00,'Nilai kriteria Komitmen & Kesiapan Program Internasional'),(32,10,4,7.00,'Nilai kriteria Kepribadian, Etika & Kemampuan Kerjasama'),(33,10,8,20.00,'Nilai kriteria Kemampuan Bahasa Asing (English & Arabic)'),(34,10,9,30.00,'Nilai kriteria Pengalaman Organisasi & Kepemimpinan'),(35,10,10,24.00,'Nilai kriteria Motivasi & Esai KKN Internasional'),(36,10,11,20.00,'Nilai kriteria Wawasan Keislaman, Moderasi & Komitmen Program'),(65,20,17,94.00,'Sangat Baik'),(66,20,18,94.00,'Sangat Baik'),(67,20,19,94.00,'Sangat Baik'),(68,20,20,94.00,'Sangat Baik'),(69,21,17,91.50,'Sangat Baik'),(70,21,18,91.50,'Sangat Baik'),(71,21,19,91.50,'Sangat Baik'),(72,21,20,91.50,'Sangat Baik'),(73,22,17,89.00,'Sangat Baik'),(74,22,18,89.00,'Sangat Baik'),(75,22,19,89.00,'Sangat Baik'),(76,22,20,89.00,'Sangat Baik'),(77,23,17,87.50,'Sangat Baik'),(78,23,18,87.50,'Sangat Baik'),(79,23,19,87.50,'Sangat Baik'),(80,23,20,87.50,'Sangat Baik'),(81,24,17,85.00,'Sangat Baik'),(82,24,18,85.00,'Sangat Baik'),(83,24,19,85.00,'Sangat Baik'),(84,24,20,85.00,'Sangat Baik'),(85,25,17,83.50,'Sangat Baik'),(86,25,18,83.50,'Sangat Baik'),(87,25,19,83.50,'Sangat Baik'),(88,25,20,83.50,'Sangat Baik'),(89,26,17,72.00,'Sangat Baik'),(90,26,18,72.00,'Sangat Baik'),(91,26,19,72.00,'Sangat Baik'),(92,26,20,72.00,'Sangat Baik');
/*!40000 ALTER TABLE `nilai_wawancara` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `orang_tua`
--

DROP TABLE IF EXISTS `orang_tua`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `orang_tua` (
  `id_orang_tua` int(11) NOT NULL AUTO_INCREMENT,
  `id_pendaftaran` int(11) NOT NULL,
  `nama_ayah` varchar(150) NOT NULL,
  `pekerjaan_ayah` varchar(100) NOT NULL,
  `nama_ibu` varchar(150) NOT NULL,
  `pekerjaan_ibu` varchar(100) NOT NULL,
  `alamat_orang_tua` text NOT NULL,
  `no_hp_orang_tua` varchar(20) NOT NULL,
  PRIMARY KEY (`id_orang_tua`),
  UNIQUE KEY `id_pendaftaran` (`id_pendaftaran`),
  CONSTRAINT `fk_orang_tua_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `orang_tua`
--

LOCK TABLES `orang_tua` WRITE;
/*!40000 ALTER TABLE `orang_tua` DISABLE KEYS */;
INSERT INTO `orang_tua` VALUES (2,2,'H. Muhammad Sudrajat','Wiraswasta','Hj. Maryati Muhammad','Ibu Rumah Tangga','Jl. Perjuangan No. 13, Kuningan, Jawa Barat',''),(3,3,'H. Aisyah Sudrajat','PNS / Guru','Hj. Maryati Aisyah','Ibu Rumah Tangga','Jl. Perjuangan No. 14, Majalengka, Jawa Barat',''),(4,4,'H. Farhan Sudrajat','Wiraswasta','Hj. Maryati Farhan','Ibu Rumah Tangga','Jl. Perjuangan No. 15, Indramayu, Jawa Barat',''),(5,5,'H. Nadia Sudrajat','PNS / Guru','Hj. Maryati Nadia','Ibu Rumah Tangga','Jl. Perjuangan No. 16, Cirebon, Jawa Barat',''),(6,6,'H. Ahmad Sudrajat','Wiraswasta','Hj. Maryati Ahmad','Ibu Rumah Tangga','Jl. Perjuangan No. 17, Brebes, Jawa Barat',''),(7,7,'H. Siti Sudrajat','PNS / Guru','Hj. Maryati Siti','Ibu Rumah Tangga','Jl. Perjuangan No. 18, Cirebon, Jawa Barat',''),(8,8,'H. Ilham Sudrajat','Wiraswasta','Hj. Maryati Ilham','Ibu Rumah Tangga','Jl. Perjuangan No. 19, Tegal, Jawa Barat',''),(9,9,'H. Fathimah Sudrajat','PNS / Guru','Hj. Maryati Fathimah','Ibu Rumah Tangga','Jl. Perjuangan No. 20, Cirebon, Jawa Barat',''),(10,10,'H. Dimas Sudrajat','Wiraswasta','Hj. Maryati Dimas','Ibu Rumah Tangga','Jl. Perjuangan No. 21, Majalengka, Jawa Barat',''),(11,11,'H. Zahra Sudrajat','PNS / Guru','Hj. Maryati Zahra','Ibu Rumah Tangga','Jl. Perjuangan No. 22, Kuningan, Jawa Barat',''),(12,12,'H. Rendy Sudrajat','Wiraswasta','Hj. Maryati Rendy','Ibu Rumah Tangga','Jl. Perjuangan No. 23, Cirebon, Jawa Barat',''),(13,13,'ANTO NOVIANTO','-','Evie Triana Rahayu','-','Jalan Lapangan Udara no.24 Kalijaga Kec. Harjamukti Kota Cirebon','-'),(14,14,'SAID','-','Sulastri','-','Jl. Pilang Raya Kp. Pura II No. 27 Sukapura Kec. Kejaksan Kota Cirebon',''),(15,15,'NURYAMAN','-','Rakina Apriana','-','Blok Siglodogan Danawinangun Kec. Klangenan Kab. Cirebon',''),(16,16,'ISKANDAR SJAHROMULHADI','','Tri Kusumaningrum','','jl. pramuka perumahan palm regency no b3 Sutawinangun Kec. Kedawung Kab. Cirebon',''),(17,17,'ABDUS SYUKUR','-','RUBA\'AH','-','Desa Astana Astana Kec. Gunung Jati Kab. Cirebon','-'),(18,18,'BAMBANG SAPUTRA','','DARINI','','JL SILIWANGI GG RADIMIN NO 07 KEBON BARU Kec. Kejaksan Kota Cirebon',''),(25,25,'H. Sudirman','Wiraswasta','Hj. Aminah','Ibu Rumah Tangga','Jl. Perjuangan No. 12, Kesambi, Kota Cirebon','081398765432'),(26,26,'H. Sudirman','Wiraswasta','Hj. Aminah','Ibu Rumah Tangga','Jl. Tuparev No. 45, Kedawung, Kabupaten Cirebon','081398765432'),(27,27,'H. Sudirman','Wiraswasta','Hj. Aminah','Ibu Rumah Tangga','Jl. Evakuasi No. 8, Harjamukti, Kota Cirebon','081398765432'),(28,28,'H. Sudirman','Wiraswasta','Hj. Aminah','Ibu Rumah Tangga','Jl. Pemuda No. 30, Sunyaragi, Kota Cirebon','081398765432'),(29,29,'H. Sudirman','Wiraswasta','Hj. Aminah','Ibu Rumah Tangga','Jl. Kanggraksan No. 19, Harjamukti, Kota Cirebon','081398765432'),(30,30,'H. Sudirman','Wiraswasta','Hj. Aminah','Ibu Rumah Tangga','Jl. Cipto Mangunkusumo No. 72, Pekalipan, Kota Cirebon','081398765432'),(31,31,'ANTO NOVIANTO','Wiraswasta','Evie Triana Rahayu','Ibu Rumah Tangga','Jalan Lapangan Udara no.24 Kalijaga Kec. Harjamukti Kota Cirebon','08123456789'),(32,32,'ANTO NOVIANTO','Wiraswasta','Evie Triana Rahayu','Ibu Rumah Tangga','Jalan Lapangan Udara no.24 Kalijaga Kec. Harjamukti Kota Cirebon','08123456789');
/*!40000 ALTER TABLE `orang_tua` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pendaftaran`
--

DROP TABLE IF EXISTS `pendaftaran`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pendaftaran` (
  `id_pendaftaran` int(11) NOT NULL AUTO_INCREMENT,
  `id_mahasiswa` int(11) NOT NULL,
  `id_periode` int(11) NOT NULL,
  `id_periode_negara` int(11) NOT NULL,
  `jenis_kelamin` enum('L','P') NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `alamat` text NOT NULL,
  `tempat_lahir` varchar(100) NOT NULL,
  `tanggal_lahir` date NOT NULL,
  `asal_sekolah` varchar(150) NOT NULL,
  `total_sks` int(3) NOT NULL,
  `ipk` decimal(3,2) NOT NULL,
  `deskripsi_diri` text NOT NULL,
  `golongan_darah` varchar(3) NOT NULL,
  `riwayat_penyakit` text DEFAULT NULL,
  `alergi` text DEFAULT NULL,
  `ukuran_kaos` varchar(10) NOT NULL,
  `tanggal_daftar` datetime NOT NULL DEFAULT current_timestamp(),
  `status_pendaftaran` enum('Draft','Menunggu Verifikasi','Perbaikan Dokumen','Verifikasi Dokumen','Wawancara','Lolos','Tidak Lolos') NOT NULL DEFAULT 'Draft',
  `catatan` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_pendaftaran`),
  KEY `fk_pendaftaran_mahasiswa` (`id_mahasiswa`),
  KEY `fk_pendaftaran_periode` (`id_periode`),
  KEY `fk_pendaftaran_periode_negara` (`id_periode_negara`),
  CONSTRAINT `fk_pendaftaran_mahasiswa` FOREIGN KEY (`id_mahasiswa`) REFERENCES `mahasiswa` (`id_mahasiswa`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_pendaftaran_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_pendaftaran_periode_negara` FOREIGN KEY (`id_periode_negara`) REFERENCES `periode_negara` (`id_periode_negara`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=33 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pendaftaran`
--

LOCK TABLES `pendaftaran` WRITE;
/*!40000 ALTER TABLE `pendaftaran` DISABLE KEYS */;
INSERT INTO `pendaftaran` VALUES (2,2,1,2,'L','081345678901','Jl. Perjuangan No. 13, Kesambi, Kota Cirebon, Jawa Barat','Kuningan','2003-04-12','SMAN 1 Kuningan',112,3.65,'[Pengalaman Organisasi]: Ketua Divisi Pengabdian Himpunan Mahasiswa 2024-2025, Anggota Relawan Mengajar Pelosok Negeri, Koordinator Logistik Seminar Internasional LP2M\n[Kemampuan Bahasa Asing]: Bahasa Inggris TOEFL 530, Bahasa Arab TOAFL 420 aktif\n[Motivasi]: **Visi Utama Saya:**\nBerkontribusi nyata dalam pendampingan literasi dan transformasi digital di komunitas muslim lokal.\n\n• Membawa modul pelatihan teknologi tepat guna\n• Menguatkan *diplomasi budaya santri* dan moderasi beragama di kancah internasional\n• Membangun kemitraan berkelanjutan antar perguruan tinggi','A',NULL,NULL,'M','2026-09-08 05:56:49','Lolos',NULL,'2026-09-30 05:56:49','2026-11-03 22:53:14'),(3,3,1,2,'P','081234567890','Jl. Perjuangan No. 14, Kesambi, Kota Cirebon, Jawa Barat','Majalengka','2003-04-12','SMAN 1 Majalengka',118,3.88,'[Pengalaman Organisasi]: Anggota BEM Fakultas Sains & Teknologi, Sekretaris Forum Komunikasi Mahasiswa Internasional, Panitia Program Lingkungan Hijau 2025\n[Kemampuan Bahasa Asing]: Bahasa Inggris IELTS 6.5, Bahasa Arab Lisan Aktif\n[Motivasi]: **Motivasi Pengabdian:**\nMeningkatkan kualitas hidup masyarakat sasaran melalui program pemberdayaan sanitasi dan lingkungan sehat.\n\n• Mempelajari *best practice* pengelolaan komunitas lokal\n• Berkolaborasi dengan pemuda setempat untuk program daur ulang ramah lingkungan','B',NULL,NULL,'L','2026-09-10 05:56:49','Wawancara','Scan transkrip nilai belum dilegalisir oleh pihak Dekanat FEBI. Mohon unggah ulang transkrip berstempel basah.','2026-09-30 05:56:49','2026-11-03 22:53:14'),(4,4,1,2,'L','085712345678','Jl. Perjuangan No. 15, Kesambi, Kota Cirebon, Jawa Barat','Indramayu','2003-04-12','SMAN 1 Indramayu',110,3.58,'Saya Farhan Dwi Cahyo, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Thailand guna mengembangkan riset masyarakat dan memperluas relasi global.','O',NULL,NULL,'M','2026-09-12 05:56:49','Tidak Lolos','Dokumen lengkap. Menunggu penjadwalan sesi wawancara tim seleksi.','2026-09-30 05:56:49','2026-10-12 07:20:38'),(5,5,1,2,'P','082198761234','Jl. Perjuangan No. 16, Kesambi, Kota Cirebon, Jawa Barat','Cirebon','2003-04-12','SMAN 1 Cirebon',116,3.92,'Saya Nadia Putri Rahmadani, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Malaysia guna mengembangkan riset masyarakat dan memperluas relasi global.','A','Maag',NULL,'L','2026-09-14 05:56:49','Tidak Lolos',NULL,'2026-09-30 05:56:49','2026-11-01 23:45:20'),(6,6,1,2,'L','087812349876','Jl. Perjuangan No. 17, Kesambi, Kota Cirebon, Jawa Barat','Brebes','2003-04-12','SMAN 1 Brebes',110,3.60,'Saya Ahmad Zaki Al-Faruq, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Thailand guna mengembangkan riset masyarakat dan memperluas relasi global.','B',NULL,'Seafood','M','2026-09-16 05:56:49','Tidak Lolos','Berkas valid dan terkonfirmasi.','2026-09-30 05:56:49','2026-10-12 07:20:38'),(7,7,1,2,'P','081987654321','Jl. Perjuangan No. 18, Kesambi, Kota Cirebon, Jawa Barat','Cirebon','2003-04-12','SMAN 1 Cirebon',114,3.74,'Saya Siti Sarah Wardani, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Malaysia guna mengembangkan riset masyarakat dan memperluas relasi global.','O',NULL,NULL,'L','2026-09-18 05:56:49','Tidak Lolos','Sertifikat TOEFL expired (berlaku maksimal 2 tahun). Mohon unggah sertifikat yang masih berlaku.','2026-09-30 05:56:49','2026-11-01 23:45:20'),(8,8,1,2,'L','085612347890','Jl. Perjuangan No. 19, Kesambi, Kota Cirebon, Jawa Barat','Tegal','2003-04-12','SMAN 1 Tegal',108,3.52,'Saya Ilham Maulana Yusuf, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Thailand guna mengembangkan riset masyarakat dan memperluas relasi global.','A',NULL,NULL,'M','2026-09-20 05:56:49','Wawancara',NULL,'2026-09-30 05:56:49','2026-10-12 08:58:44'),(9,9,1,2,'P','083812345678','Jl. Perjuangan No. 20, Kesambi, Kota Cirebon, Jawa Barat','Cirebon','2003-04-12','SMAN 1 Cirebon',120,3.85,'Saya Fathimah Azzahra, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Malaysia guna mengembangkan riset masyarakat dan memperluas relasi global.','B','Maag',NULL,'L','2026-09-22 05:56:49','Lolos','Lolos verifikasi administrasi. Jadwal wawancara pada tanggal 20 Oktober 2026.','2026-09-30 05:56:49','2026-11-01 23:45:20'),(10,10,1,2,'L','081298712345','Jl. Perjuangan No. 21, Kesambi, Kota Cirebon, Jawa Barat','Majalengka','2003-04-12','SMAN 1 Majalengka',112,3.68,'Saya Dimas Aditya Nugraha, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Thailand guna mengembangkan riset masyarakat dan memperluas relasi global.','O',NULL,NULL,'M','2026-09-24 05:56:50','Lolos','','2026-09-30 05:56:50','2026-10-15 15:28:23'),(11,11,1,2,'P','081376543210','Jl. Perjuangan No. 22, Kesambi, Kota Cirebon, Jawa Barat','Kuningan','2003-04-12','SMAN 1 Kuningan',116,3.77,'Saya Zahra Anindya Putri, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Malaysia guna mengembangkan riset masyarakat dan memperluas relasi global.','A',NULL,'Seafood','L','2026-09-26 05:56:50','Lolos','Selamat! Dinyatakan lolos seleksi KKN Internasional Negara Malaysia.','2026-09-30 05:56:50','2026-11-01 23:45:20'),(12,12,1,2,'L','081211223344','Jl. Perjuangan No. 23, Kesambi, Kota Cirebon, Jawa Barat','Cirebon','2003-04-12','SMAN 1 Cirebon',110,3.62,'Saya Rendy Kurniawan, mahasiswa semester 7 berdedikasi tinggi dengan motivasi kuat untuk berpartisipasi dalam program KKN Internasional di Thailand guna mengembangkan riset masyarakat dan memperluas relasi global.','B',NULL,NULL,'M','2026-09-28 05:56:50','Wawancara','Tidak memenuhi kualifikasi nilai minimum tes wawancara dan bahasa.','2026-09-30 05:56:50','2026-10-12 07:20:38'),(13,13,1,2,'P','081313545340','Jalan Lapangan Udara no.24 Kalijaga Kec. Harjamukti Kota Cirebon','Bandung','2005-05-10','SMK Negeri 1 Kota Cirebon',134,3.72,'-','O','','','L','2026-10-11 09:14:31','Lolos','Seluruh berkas persyaratan lengkap dan telah divalidasi keabsahannya.','2026-10-11 09:14:31','2026-11-02 08:22:28'),(14,14,1,2,'L','089505404960','Jl. Pilang Raya Kp. Pura II No. 27 Sukapura Kec. Kejaksan Kota Cirebon','Cirebon','2005-01-13','SMAN 2 Kota Cirebon',100,3.68,'-','O',NULL,NULL,'L','2026-10-11 09:14:31','Draft',NULL,'2026-10-11 09:14:31','2026-11-01 23:45:20'),(15,15,1,2,'L','083808133449','Blok Siglodogan Danawinangun Kec. Klangenan Kab. Cirebon','Cirebon','2004-03-07','MAN 2 Kota Cirebon',100,3.68,'-','O',NULL,NULL,'L','2026-10-11 09:14:31','Draft',NULL,'2026-10-11 09:14:31','2026-11-01 23:45:20'),(16,16,1,2,'P','089531546071','jl. pramuka perumahan palm regency no b3 Sutawinangun Kec. Kedawung Kab. Cirebon','Cirebon','2005-01-19','',132,3.60,'-','O',NULL,NULL,'L','2026-10-12 03:29:01','Draft',NULL,'2026-10-12 03:29:01','2026-11-01 23:45:20'),(17,17,1,2,'P','088802079899','Desa Astana Astana Kec. Gunung Jati Kab. Cirebon','Cirebon','2004-11-11','SMAN 1 Cirebon',132,3.59,'-','O','','','L','2026-10-12 06:00:33','Draft',NULL,'2026-10-12 06:00:33','2026-11-01 23:45:20'),(18,18,1,2,'L','082211141520','JL SILIWANGI GG RADIMIN NO 07 KEBON BARU Kec. Kejaksan Kota Cirebon','KOTA CIREBON','2005-11-20','',132,3.63,'-','O',NULL,NULL,'L','2026-10-19 08:15:24','Draft',NULL,'2026-10-19 08:15:24','2026-11-01 23:45:20'),(25,2,4,9,'L','081223344551','Jl. Perjuangan No. 12, Kesambi, Kota Cirebon','Cirebon','2003-04-12','SMA Negeri 1 Kota Cirebon',128,3.65,'[Pengalaman Organisasi]: Ketua Departemen Pendidikan HMJ PAI (2024-2025)\n[Kemampuan Bahasa Asing]: Bahasa Inggris: TOEFL 485 (Skor Standar: 40 - Upper-Intermediate), Bahasa Arab: TOAFL 450 (Poin 3 - Mutaqaddim)\n[Motivasi]: Berkomitmen mengembangkan metode pembelajaran agama Islam berbasis digital di komunitas muslim Thailand Selatan.','O','Tidak Ada','Tidak Ada','L','2026-11-06 09:00:00','Tidak Lolos',NULL,'2026-11-09 07:03:02','2026-11-09 14:41:17'),(26,3,4,10,'P','081223344552','Jl. Tuparev No. 45, Kedawung, Kabupaten Cirebon','Kuningan','2003-08-21','MAN 1 Kota Cirebon',132,3.88,'[Pengalaman Organisasi]: Sekretaris Umum DEMA Fakultas (2024-2025)\n[Kemampuan Bahasa Asing]: Bahasa Inggris: IELTS 6.5 (Skor Standar: 50 - Advanced / Fluent)\n[Motivasi]: Ingin mengimplementasikan program literasi keuangan syariah dan pemberdayaan UMKM komunitas Indonesia di Malaysia.','A','Tidak Ada','Tidak Ada','M','2026-11-06 09:00:00','Lolos',NULL,'2026-11-09 07:03:02','2026-11-09 14:41:17'),(27,5,4,9,'P','081223344554','Jl. Evakuasi No. 8, Harjamukti, Kota Cirebon','Majalengka','2003-11-05','SMA Negeri 2 Kota Cirebon',130,3.92,'[Pengalaman Organisasi]: Koordinator Divisi Humas UKM Bahasa (2024-2025)\n[Kemampuan Bahasa Asing]: Bahasa Inggris: TOEFL 530 (Skor Standar: 50 - Advanced / Fluent), Bahasa Arab: TOAFL 475 (Poin 3 - Mutaqaddim)\n[Motivasi]: Siap berkontribusi aktif dalam pengajaran Al-Quran dan Bahasa Inggris bagi pelajar di lembaga pendidikan mitra Thailand.','B','Tidak Ada','Tidak Ada','M','2026-11-06 09:00:00','Lolos',NULL,'2026-11-09 07:03:03','2026-11-09 14:41:17'),(28,9,4,10,'P','081223344558','Jl. Pemuda No. 30, Sunyaragi, Kota Cirebon','Indramayu','2003-02-17','MAN 2 Kota Cirebon',126,3.85,'[Pengalaman Organisasi]: Bendahara Umum LDK UINSSC (2024-2025)\n[Kemampuan Bahasa Asing]: Bahasa Inggris: TOEFL 505 (Skor Standar: 40 - Upper-Intermediate), Bahasa Arab: Muhadatsah / Kemampuan Lisan Aktif\n[Motivasi]: Mengabdi melalui edukasi keluarga sakinah dan pendampingan pendidikan anak-anak pekerja migran di Malaysia.','O','Tidak Ada','Tidak Ada','L','2026-11-06 09:00:00','Lolos',NULL,'2026-11-09 07:03:03','2026-11-09 14:41:17'),(29,10,4,9,'L','081223344559','Jl. Kanggraksan No. 19, Harjamukti, Kota Cirebon','Cirebon','2003-06-29','SMK Negeri 1 Kota Cirebon',124,3.68,'[Pengalaman Organisasi]: Ketua Bidang Sosial Masyarakat Pramuka UINSSC (2024-2025)\n[Kemampuan Bahasa Asing]: Bahasa Inggris: TOEIC 680 (Skor Standar: 40 - Upper-Intermediate)\n[Motivasi]: Mendorong digitalisasi media pembelajaran dan dakwah kreatif di sekolah-sekolah mitra KKN Internasional.','AB','Tidak Ada','Tidak Ada','XL','2026-11-06 09:00:00','Lolos',NULL,'2026-11-09 07:03:03','2026-11-09 14:41:17'),(30,11,4,10,'P','081223344560','Jl. Cipto Mangunkusumo No. 72, Pekalipan, Kota Cirebon','Cirebon','2003-09-14','SMA Negeri 6 Kota Cirebon',128,3.77,'[Pengalaman Organisasi]: Pemimpin Redaksi LPM Kampus (2024-2025)\n[Kemampuan Bahasa Asing]: Bahasa Inggris: IELTS 6.0 (Skor Standar: 40 - Upper-Intermediate)\n[Motivasi]: Mendokumentasikan dan mempublikasikan kolaborasi lintas budaya antara mahasiswa UINSSC dan masyarakat lokal.','A','Tidak Ada','Tidak Ada','M','2026-11-06 09:00:00','Lolos',NULL,'2026-11-09 07:03:03','2026-11-09 14:41:17'),(31,13,4,9,'P','081313545340','Jalan Lapangan Udara no.24 Kalijaga Kec. Harjamukti Kota Cirebon','Bandung','2005-05-10','SMK Negeri 1 Kota Cirebon',134,3.72,'[Pengalaman Organisasi]: Himpunan Mahasiswa Informatika\n[Kemampuan Bahasa Asing]: Bahasa Inggris: TOEFL 500 (Skor Standar: 40 - Upper-Intermediate)\n[Motivasi]: Karena saya mau travelling ke luar negeri hahahaha','B','','','S','2026-11-09 07:06:03','Lolos',NULL,'2026-11-09 07:06:03','2026-11-09 14:41:16'),(32,13,5,13,'P','081313545340','Jalan Lapangan Udara no.24 Kalijaga Kec. Harjamukti Kota Cirebon','Bandung','2005-05-10','SMK Negeri 1 Kota Cirebon',134,3.72,'[Pengalaman Organisasi]: Himpunan Mahasiswa Informatika (Himafor)\n[Kemampuan Bahasa Asing]: Bahasa Inggris: TOEIC 336\n[Motivasi]: Motivasi saya mengikuti KKN Internasional adalah untuk **membuat diri saya menjadi lebih berani dan percaya diri**','O','','','S','2026-11-29 22:34:57','Verifikasi Dokumen',NULL,'2026-11-29 22:34:57','2026-11-30 07:08:32');
/*!40000 ALTER TABLE `pendaftaran` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengumuman`
--

DROP TABLE IF EXISTS `pengumuman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `pengumuman` (
  `id_pengumuman` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) NOT NULL,
  `id_user` int(11) NOT NULL,
  `judul` varchar(200) NOT NULL,
  `isi` text NOT NULL,
  `tanggal_publish` datetime NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_pengumuman`),
  KEY `fk_pengumuman_periode` (`id_periode`),
  KEY `fk_pengumuman_user` (`id_user`),
  CONSTRAINT `fk_pengumuman_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_pengumuman_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=12 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengumuman`
--

LOCK TABLES `pengumuman` WRITE;
/*!40000 ALTER TABLE `pengumuman` DISABLE KEYS */;
INSERT INTO `pengumuman` VALUES (2,1,3,'Petunjuk Teknis Format Unggah Berkas & Portofolio Seleksi','Seluruh peserta wajib mengunggah dokumen persyaratan dalam format PDF dengan ukuran maksimal 2MB per dokumen. Surat rekomendasi dan izin orang tua harus bermeterai 10.000.','2026-02-20 09:30:00',1,'2026-09-30 06:32:47'),(3,1,3,'Jadwal dan Tata Tertib Wawancara Calon Peserta KKN Internasional','Pelaksanaan wawancara seleksi KKN Internasional akan diselenggarakan secara hybrid. Peserta wajib hadir 15 menit sebelum sesi dimulai dengan berpakaian rapi dan mempersiapkan identitas diri.','2026-03-20 10:00:00',1,'2026-09-30 06:32:47'),(4,1,3,'Draf Ketentuan Hak & Kewajiban Kontrak Peserta KKN Luar Negeri','Dokumen ini berisi draf perjanjian pelaksanaan pengabdian masyarakat internasional, asuransi perjalanan, serta akomodasi selama berada di negara tujuan (Malaysia & Thailand).','2026-03-28 14:00:00',0,'2026-09-30 06:32:47'),(9,4,3,'Pembukaan Pendaftaran KKN Internasional Gelombang 3 Tahun 2026','LP2M UIN Siber Syekh Nurjati Cirebon resmi membuka pendaftaran peserta KKN Internasional Gelombang 3 Tahun 2026 untuk penempatan Thailand dan Malaysia. Mahasiswa yang memenuhi kriteria akademik dapat mengisi formulir pendaftaran dan mengunggah berkas persyaratan hingga 25 November 2026.','2026-11-01 08:00:00',1,'2026-11-09 07:03:02'),(10,4,3,'Ketentuan Format Berkas & Template Dokumen Persyaratan Gelombang 3','Seluruh calon pendaftar KKN Internasional Gelombang 3 wajib mengunduh template resmi Surat Izin Orang Tua, Surat Rekomendasi Dekan, dan Pakta Integritas pada menu Dashboard Mahasiswa serta mengunggahnya kembali dalam format PDF (maksimal 2MB).','2026-11-05 09:30:00',1,'2026-11-09 07:03:02'),(11,4,3,'Panduan Standarisasi Sertifikat Bahasa Asing (TOEFL/IELTS/TOEIC/TOAFL)','Panitia Seleksi LP2M menerapkan konversi otomatis skor sertifikat Bahasa Inggris (TOEFL ITP, IELTS, TOEIC) dan Bahasa Arab (TOAFL). Pastikan skor sertifikat yang diinput pada formulir pendaftaran sesuai dengan bukti fisik sertifikat yang diunggah.','2026-11-08 10:00:00',1,'2026-11-09 07:03:02');
/*!40000 ALTER TABLE `pengumuman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `periode`
--

DROP TABLE IF EXISTS `periode`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `periode` (
  `id_periode` int(11) NOT NULL AUTO_INCREMENT,
  `nama_periode` varchar(150) NOT NULL,
  `tahun` year(4) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `kuota` int(11) NOT NULL,
  `status` enum('Aktif','Belum Aktif','Selesai') NOT NULL DEFAULT 'Aktif',
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `dipublikasi_oleh` int(11) DEFAULT NULL,
  `hasil_dipublikasi` tinyint(1) NOT NULL DEFAULT 0,
  `tanggal_publikasi_hasil` datetime DEFAULT NULL,
  `ketua_lp2m` varchar(150) DEFAULT 'Dr. Faqiuddin Abdul Kodir, MA',
  PRIMARY KEY (`id_periode`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `periode`
--

LOCK TABLES `periode` WRITE;
/*!40000 ALTER TABLE `periode` DISABLE KEYS */;
INSERT INTO `periode` VALUES (1,'KKN Internasional Gelombang 1',2026,'2026-10-01','2026-10-30',5,'Selesai','2026-09-30 00:44:29',3,0,NULL,'Dr. Faqiuddin Abdul Kodir, MA'),(2,'KKN Internasional Gelombang 2',2026,'2027-01-01','2027-02-15',6,'Selesai','2026-09-30 00:45:20',NULL,0,NULL,'Dr. Faqiuddin Abdul Kodir, MA'),(4,'KKN Internasional Gelombang 3',2026,'2026-11-01','2026-12-30',10,'Selesai','2026-11-08 18:37:07',25,1,'2026-11-10 04:56:11','Dr. Faqiuddin Abdul Kodir, MA'),(5,'KKN Internasional Gelombang 4 (2026/2027)',2026,'2026-11-30','2027-02-28',10,'Aktif','2026-11-29 21:19:12',NULL,0,NULL,'Dr. Faqiuddin Abdul Kodir, MA');
/*!40000 ALTER TABLE `periode` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `periode_negara`
--

DROP TABLE IF EXISTS `periode_negara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `periode_negara` (
  `id_periode_negara` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) NOT NULL,
  `id_negara` int(11) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_periode_negara`),
  KEY `fk_periode_negara_periode` (`id_periode`),
  KEY `fk_periode_negara_negara` (`id_negara`),
  CONSTRAINT `fk_periode_negara_negara` FOREIGN KEY (`id_negara`) REFERENCES `negara` (`id_negara`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_periode_negara_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `periode_negara`
--

LOCK TABLES `periode_negara` WRITE;
/*!40000 ALTER TABLE `periode_negara` DISABLE KEYS */;
INSERT INTO `periode_negara` VALUES (1,1,1,1),(2,1,2,1),(3,1,3,1),(4,2,2,1),(5,2,5,1),(9,4,2,1),(10,4,1,1),(11,4,3,0),(12,5,1,0),(13,5,2,1),(14,5,3,1);
/*!40000 ALTER TABLE `periode_negara` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `persyaratan`
--

DROP TABLE IF EXISTS `persyaratan`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `persyaratan` (
  `id_persyaratan` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) NOT NULL,
  `nama_persyaratan` varchar(150) NOT NULL,
  `deskripsi` text NOT NULL,
  `format_file` varchar(100) NOT NULL,
  `ukuran_maksimal` int(11) NOT NULL,
  `wajib` tinyint(1) NOT NULL DEFAULT 1,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_persyaratan`),
  KEY `fk_persyaratan_periode` (`id_periode`),
  CONSTRAINT `fk_persyaratan_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=39 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persyaratan`
--

LOCK TABLES `persyaratan` WRITE;
/*!40000 ALTER TABLE `persyaratan` DISABLE KEYS */;
INSERT INTO `persyaratan` VALUES (1,1,'Curriculum Vitae (CV) & Portfolio','Persyaratan wajib dokumen Curriculum Vitae (CV) & Portfolio','pdf',2048,1,1),(2,1,'Transkrip Nilai Sementara (IPK >= 3.30)','Persyaratan wajib dokumen Transkrip Nilai Sementara (IPK >= 3.30)','pdf',2048,1,1),(3,1,'Sertifikat Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','Persyaratan wajib dokumen Sertifikat Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','pdf',2048,1,1),(4,1,'Surat Rekomendasi Ketua Jurusan / Dekan','Persyaratan wajib dokumen Surat Rekomendasi Ketua Jurusan / Dekan','pdf',2048,1,1),(5,1,'Surat Persetujuan / Izin Orang Tua / Wali','Persyaratan wajib dokumen Surat Persetujuan / Izin Orang Tua / Wali','pdf',2048,1,1),(6,1,'Pas Foto Formal Background Merah 4x6','Persyaratan wajib dokumen Pas Foto Formal Background Merah 4x6','jpg,png',1024,1,1),(8,2,'Curriculum Vitae (CV) & Portfolio','Persyaratan wajib dokumen Curriculum Vitae (CV) & Portfolio','pdf',2048,1,1),(9,2,'Transkrip Nilai Sementara (IPK >= 3.50)','Persyaratan wajib dokumen Transkrip Nilai Sementara (IPK >= 3.50)','pdf',2048,1,1),(10,2,'Sertifikat Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','Persyaratan wajib dokumen Sertifikat Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','pdf',2048,1,1),(11,2,'Surat Rekomendasi Ketua Jurusan / Dekan','Persyaratan wajib dokumen Surat Rekomendasi Ketua Jurusan / Dekan','pdf',2048,1,1),(12,2,'Surat Persetujuan / Izin Orang Tua / Wali','Persyaratan wajib dokumen Surat Persetujuan / Izin Orang Tua / Wali','pdf',2048,1,1),(13,2,'Pas Foto Formal Background Merah 3x4','Persyaratan wajib dokumen Pas Foto Formal Background Merah 4x6','jpg,png',1024,1,0),(27,4,'Curriculum Vitae (CV) & Portfolio','Dokumen CV terbaru beserta daftar pengalaman organisasi, prestasi, dan kemampuan bahasa asing.','pdf',2048,1,1),(28,4,'Transkrip Nilai Sementara (IPK >= 3.50)','Transkrip nilai akademik resmi terbaru yang disahkan oleh Fakultas / SIAKAD.','pdf',2048,1,1),(29,4,'Sertifikat Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','Sertifikat kemampuan Bahasa Inggris (TOEFL/IELTS/TOEIC) atau Bahasa Arab (TOAFL).','pdf',2048,1,1),(30,4,'Surat Rekomendasi Ketua Jurusan / Dekan','Surat rekomendasi resmi dari Pimpinan Fakultas atau Ketua Program Studi.','pdf',2048,1,1),(31,4,'Surat Persetujuan / Izin Orang Tua / Wali','Surat izin tertulis dari orang tua/wali bermeterai Rp10.000 untuk mengikuti KKN Internasional.','pdf',2048,1,1),(32,4,'Pas Foto Formal Background Merah 4x6','Pas foto resmi terbaru mengenakan jas almamater UINSSC dengan latar belakang merah.','jpg,png,pdf',2048,1,1),(33,5,'Curriculum Vitae (CV) & Portfolio','Dokumen CV terbaru beserta daftar pengalaman organisasi, prestasi, dan kemampuan bahasa asing.','pdf',2048,1,1),(34,5,'Transkrip Nilai Sementara (IPK >= 3.50)','Transkrip nilai akademik resmi terbaru yang disahkan oleh Fakultas / SIAKAD.','pdf',2048,1,1),(35,5,'Sertifikat Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','Sertifikat kemampuan Bahasa Inggris (TOEFL/IELTS/TOEIC) atau Bahasa Arab (TOAFL).','pdf',2048,1,1),(36,5,'Surat Rekomendasi Ketua Jurusan / Dekan','Surat rekomendasi resmi dari Pimpinan Fakultas atau Ketua Program Studi.','pdf',2048,1,1),(37,5,'Surat Persetujuan / Izin Orang Tua / Wali','Surat izin tertulis dari orang tua/wali bermeterai Rp10.000 untuk mengikuti KKN Internasional.','pdf',2048,1,1),(38,5,'Pas Foto Formal Background Merah 4x6','Pas foto resmi terbaru mengenakan jas almamater UINSSC dengan latar belakang merah.','jpg,png,pdf',2048,1,1);
/*!40000 ALTER TABLE `persyaratan` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `persyaratan_akademik`
--

DROP TABLE IF EXISTS `persyaratan_akademik`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `persyaratan_akademik` (
  `id_akademik` int(11) NOT NULL AUTO_INCREMENT,
  `min_ipk` decimal(3,2) NOT NULL DEFAULT 3.50,
  `min_semester` int(11) NOT NULL DEFAULT 6,
  `max_semester` int(11) NOT NULL DEFAULT 8,
  `min_sks` int(11) NOT NULL DEFAULT 100,
  `all_prodi` tinyint(1) NOT NULL DEFAULT 1,
  `allowed_prodi_ids` text DEFAULT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `catatan` text DEFAULT NULL,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_akademik`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `persyaratan_akademik`
--

LOCK TABLES `persyaratan_akademik` WRITE;
/*!40000 ALTER TABLE `persyaratan_akademik` DISABLE KEYS */;
INSERT INTO `persyaratan_akademik` VALUES (1,3.50,6,7,120,1,'[9,8]',1,'Wajib berstatus Mahasiswa Aktif, minimal semester 6, IPK minimal 3.50, dan terdaftar pada program studi yang dibuka untuk periode KKN Internasional saat ini.','2026-10-22 10:41:00','2026-11-28 17:22:39');
/*!40000 ALTER TABLE `persyaratan_akademik` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `prodi`
--

DROP TABLE IF EXISTS `prodi`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `prodi` (
  `id_prodi` int(11) NOT NULL AUTO_INCREMENT,
  `id_fakultas` int(11) NOT NULL,
  `nama_prodi` varchar(150) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_prodi`),
  KEY `fk_prodi_fakultas` (`id_fakultas`),
  CONSTRAINT `fk_prodi_fakultas` FOREIGN KEY (`id_fakultas`) REFERENCES `fakultas` (`id_fakultas`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `prodi`
--

LOCK TABLES `prodi` WRITE;
/*!40000 ALTER TABLE `prodi` DISABLE KEYS */;
INSERT INTO `prodi` VALUES (1,1,'Tadris Bahasa Inggris',1),(2,1,'Pendidikan Agama Islam (S1)',1),(3,3,'Ekonomi Syariah',1),(4,3,'Perbankan Syariah',1),(5,4,'Hukum Keluarga Islam (Ahwal Syakhshiyyah)',1),(6,2,'Ilmu Al-Qur\'an dan Tafsir (IAT)',1),(7,5,'Komunikasi dan Penyiaran Islam (KPI)',1),(8,1,'Informatika',1),(9,1,'Pendidikan Bahasa Arab',1),(10,1,'Tadris Ilmu Pengetahuan Sosial (IPS)',1),(11,1,'Tadris Matematika',1),(12,1,'Tadris Biologi',1),(13,1,'Pendidikan Guru Madrasah Ibtidaiyah (PGMI)',1),(14,1,'Pendidikan Islam Anak Usia Dini (PIAUD)',1),(15,1,'Manajemen Pendidikan Islam (MPI)',1),(16,1,'Tadris Bahasa Indonesia',1),(17,1,'Tadris Kimia',1),(18,3,'Akuntansi Syariah',1),(19,3,'Pariwisata Syariah',1),(20,2,'Sejarah Peradaban Islam (SPI)',1),(21,2,'Aqidah dan Filsafat Islam (AFI)',1),(22,2,'Ilmu Hadis (ILHA)',1),(23,2,'Bahasa dan Sastra Arab (BSA)',1),(24,2,'Tasawuf dan Psikoterapi (TAPSI)',1),(25,5,'Pengembangan Masyarakat Islam (PMI)',1),(26,5,'Bimbingan dan Konseling Islam (BKI)',1),(27,4,'Hukum Ekonomi Syariah (Muamalah)',1),(28,4,'Hukum Tata Negara Islam (Siyasah Syar\'iyyah)',1),(29,4,'Ilmu Falak',1),(30,5,'Sosiologi Agama (SA)',1);
/*!40000 ALTER TABLE `prodi` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `staff`
--

DROP TABLE IF EXISTS `staff`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `staff` (
  `id_staff` int(11) NOT NULL AUTO_INCREMENT,
  `id_user` int(11) NOT NULL,
  `nip` varchar(30) NOT NULL,
  `no_hp` varchar(20) NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_staff`),
  UNIQUE KEY `id_user` (`id_user`),
  UNIQUE KEY `nip` (`nip`),
  CONSTRAINT `fk_staff_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `staff`
--

LOCK TABLES `staff` WRITE;
/*!40000 ALTER TABLE `staff` DISABLE KEYS */;
INSERT INTO `staff` VALUES (1,2,'198503152010121002','081234567890',1),(2,15,'198807122015042001','081398765432',1),(4,17,'199211052019032005','085712345678',1),(5,18,'197903182005011002','081287654321',0),(6,26,'199505102022032001','081313545340',1);
/*!40000 ALTER TABLE `staff` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `surat`
--

DROP TABLE IF EXISTS `surat`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `surat` (
  `id_surat` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) DEFAULT NULL,
  `id_pendaftaran` int(11) DEFAULT NULL,
  `id_user` int(11) NOT NULL,
  `nama_surat` varchar(150) NOT NULL,
  `file_path` varchar(255) NOT NULL,
  `tanggal_upload` datetime NOT NULL DEFAULT current_timestamp(),
  `status` tinyint(1) NOT NULL DEFAULT 1,
  PRIMARY KEY (`id_surat`),
  KEY `fk_surat_periode` (`id_periode`),
  KEY `fk_surat_pendaftaran` (`id_pendaftaran`),
  KEY `fk_surat_user` (`id_user`),
  CONSTRAINT `fk_surat_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE SET NULL ON UPDATE CASCADE,
  CONSTRAINT `fk_surat_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE NO ACTION ON UPDATE CASCADE,
  CONSTRAINT `fk_surat_user` FOREIGN KEY (`id_user`) REFERENCES `users` (`id_user`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `surat`
--

LOCK TABLES `surat` WRITE;
/*!40000 ALTER TABLE `surat` DISABLE KEYS */;
INSERT INTO `surat` VALUES (1,NULL,NULL,3,'Template Surat Rekomendasi Dekan / Fakultas','/uploads/templates/template_Surat_Keterangan_Aktif_Morin_Pita_Laura_1792952678161.pdf','2026-02-10 08:00:00',1),(2,NULL,NULL,3,'Formulir Surat Izin & Persetujuan Orang Tua / Wali','/documents/form_izin_orang_tua_wali.pdf','2026-02-12 09:15:00',1),(4,NULL,NULL,3,'Pakta Integritas & Komitmen Peserta KKN Internasional','/documents/draf_pakta_integritas_kkn_internasional.pdf','2026-03-01 13:45:00',1),(6,2,NULL,3,'Rekomendasi Peserta KKN Internasional','/uploads/templates/template_Contoh_Jurnal_Perancangan_Website_E-commerce_Menggunakan_Metode_Waterfall_1794191345706.pdf','2026-11-09 09:29:07',1);
/*!40000 ALTER TABLE `surat` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `timeline`
--

DROP TABLE IF EXISTS `timeline`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `timeline` (
  `id_timeline` int(11) NOT NULL AUTO_INCREMENT,
  `id_periode` int(11) NOT NULL,
  `nama_tahapan` varchar(150) NOT NULL,
  `tanggal_mulai` date NOT NULL,
  `tanggal_selesai` date NOT NULL,
  `urutan` int(11) NOT NULL,
  `deskripsi` text NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `is_pelaksanaan` tinyint(1) NOT NULL DEFAULT 0,
  `is_pengumuman` tinyint(1) NOT NULL DEFAULT 0,
  PRIMARY KEY (`id_timeline`),
  KEY `fk_timeline_periode` (`id_periode`),
  CONSTRAINT `fk_timeline_periode` FOREIGN KEY (`id_periode`) REFERENCES `periode` (`id_periode`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=45 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `timeline`
--

LOCK TABLES `timeline` WRITE;
/*!40000 ALTER TABLE `timeline` DISABLE KEYS */;
INSERT INTO `timeline` VALUES (1,1,'Pendaftaran & Unggah Berkas Persyaratan','2026-10-01','2026-10-05',1,'Pendaftaran online melalui portal mahasiswa dan mengunggah seluruh berkas administrasi yang dipersyaratkan.',1,0,0),(2,1,'Seleksi Administrasi & Verifikasi Dokumen','2026-10-06','2026-10-08',2,'Pemeriksaan keabsahan berkas pendaftaran dan validasi dokumen oleh panitia seleksi KKN Internasional.',1,0,0),(3,1,'Tes Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','2026-10-09','2026-10-10',3,'Uji kompetensi kecakapan bahasa asing (Inggris/Arab) sebagai persiapan komunikasi di negara tujuan.',1,0,0),(4,1,'Seleksi Wawancara & Pendalaman Program Kerja','2026-10-11','2026-10-13',4,'Wawancara langsung oleh tim penguji mengenai motivasi, kesiapan mental, wawasan global, dan proposal program kerja.',1,0,0),(5,1,'Pengumuman Hasil Akhir Kelulusan Peserta','2026-10-15','2026-10-15',5,'Pengumuman resmi daftar nama mahasiswa yang lolos sebagai delegasi KKN Internasional UINSSC.',1,0,1),(6,1,'Pembekalan, Orientasi & Pengurusan Paspor/Visa','2026-10-18','2026-10-25',6,'Pemberian materi kultural, persiapan teknis, administrasi imigrasi, dan etika pengabdian di luar negeri.',1,0,0),(7,1,'Pemberangkatan & Pelaksanaan KKN Internasional','2026-11-01','2026-11-15',7,'Pelepasan resmi dan pelaksanaan program pengabdian kepada masyarakat di negara penempatan.',1,1,0),(8,1,'Pelaporan Akhir, Seminar Hasil & Evaluasi','2026-11-20','2026-11-25',8,'Penyusunan laporan akhir kegiatan, desiminasi hasil pengabdian, serta penilaian akhir.',1,0,0),(10,2,'Pendaftaran & Unggah Berkas Persyaratan','2026-10-01','2026-10-05',1,'Pendaftaran online melalui portal mahasiswa dan mengunggah seluruh berkas administrasi yang dipersyaratkan.',1,0,0),(11,2,'Seleksi Administrasi & Verifikasi Dokumen','2026-10-06','2026-10-08',2,'Pemeriksaan keabsahan berkas pendaftaran dan validasi dokumen oleh panitia seleksi KKN Internasional.',1,0,0),(12,2,'Tes Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','2026-10-09','2026-10-10',3,'Uji kompetensi kecakapan bahasa asing (Inggris/Arab) sebagai persiapan komunikasi di negara tujuan.',1,0,0),(13,2,'Seleksi Wawancara & Pendalaman Program Kerja','2026-10-11','2026-10-13',4,'Wawancara langsung oleh tim penguji mengenai motivasi, kesiapan mental, wawasan global, dan proposal program kerja.',1,0,0),(14,2,'Pengumuman Hasil Akhir Kelulusan Peserta','2026-10-15','2026-10-15',5,'Pengumuman resmi daftar nama mahasiswa yang lolos sebagai delegasi KKN Internasional UINSSC.',1,0,1),(15,2,'Pembekalan, Orientasi & Pengurusan Paspor/Visa','2026-10-18','2026-10-25',6,'Pemberian materi kultural, persiapan teknis, administrasi imigrasi, dan etika pengabdian di luar negeri.',1,0,0),(16,2,'Pemberangkatan & Pelaksanaan KKN Internasional','2026-11-01','2026-11-18',7,'Pelepasan resmi dan pelaksanaan program pengabdian kepada masyarakat di negara penempatan.',1,1,0),(19,2,'Pelaporan Akhir, Seminar Hasil & Evaluasi','2026-11-20','2026-11-25',8,'Penyusunan laporan akhir kegiatan, desiminasi hasil pengabdian, serta penilaian akhir.',1,0,0),(29,4,'Pendaftaran & Unggah Berkas Persyaratan','2026-11-01','2026-11-15',1,'Pendaftaran online melalui portal mahasiswa dan mengunggah seluruh berkas administrasi yang dipersyaratkan.',1,0,0),(30,4,'Seleksi Administrasi & Verifikasi Dokumen','2026-11-16','2026-11-20',2,'Pemeriksaan keabsahan berkas pendaftaran dan validasi dokumen oleh panitia seleksi KKN Internasional.',1,0,0),(31,4,'Tes Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','2026-11-21','2026-11-24',3,'Uji kompetensi kecakapan bahasa asing (Inggris/Arab) sebagai persiapan komunikasi di negara tujuan.',1,0,0),(32,4,'Seleksi Wawancara & Pendalaman Program Kerja','2026-11-25','2026-11-27',4,'Wawancara langsung oleh tim penguji mengenai motivasi, kesiapan mental, wawasan global, dan proposal program kerja.',1,0,0),(33,4,'Pengumuman Hasil Akhir Kelulusan Peserta','2026-11-28','2026-11-30',5,'Pengumuman resmi daftar nama mahasiswa yang lolos sebagai delegasi KKN Internasional UINSSC Gelombang 3.',1,0,1),(34,4,'Pembekalan, Orientasi & Pengurusan Paspor/Visa','2026-12-05','2026-12-15',6,'Pemberian materi kultural, persiapan teknis, administrasi imigrasi, dan etika pengabdian di luar negeri.',1,0,0),(35,4,'Pemberangkatan & Pelaksanaan KKN Internasional','2026-12-20','2027-01-10',7,'Pelepasan resmi dan pelaksanaan program pengabdian kepada masyarakat di negara penempatan.',1,1,0),(36,4,'Pelaporan Akhir, Seminar Hasil & Evaluasi','2027-01-15','2027-01-25',8,'Penyusunan laporan akhir kegiatan, diseminasi hasil pengabdian, serta penilaian akhir.',1,0,0),(37,5,'Pendaftaran & Unggah Berkas Persyaratan','2026-11-30','2026-12-15',1,'Pendaftaran online melalui portal mahasiswa dan mengunggah seluruh berkas administrasi yang dipersyaratkan.',1,0,0),(38,5,'Seleksi Administrasi & Verifikasi Dokumen','2026-11-30','2026-12-20',2,'Pemeriksaan keabsahan berkas pendaftaran dan validasi dokumen oleh panitia seleksi KKN Internasional.',1,0,0),(39,5,'Tes Kemampuan Bahasa Asing (TOEFL/IELTS/TOAFL)','2026-12-21','2026-12-24',3,'Uji kompetensi kecakapan bahasa asing (Inggris/Arab) sebagai persiapan komunikasi di negara tujuan.',1,0,0),(40,5,'Seleksi Wawancara & Pendalaman Program Kerja','2026-12-25','2026-12-28',4,'Sesi wawancara mendalam mencakup motivasi, wawasan keislaman, moderasi beragama, dan kesiapan program kerja.',1,0,0),(41,5,'Pengumuman Hasil Akhir Kelulusan Peserta','2026-12-30','2026-12-30',5,'Pengumuman resmi delegasi mahasiswa yang lolos seleksi KKN Internasional berdasarkan perankingan SPK SAW.',1,0,1),(42,5,'Pembekalan, Orientasi & Pengurusan Paspor/Visa','2027-01-05','2027-01-15',6,'Pembekalan budaya, orientasi teknis pemberangkatan, serta pendampingan administrasi paspor dan visa delegasi.',1,0,0),(43,5,'Pemberangkatan & Pelaksanaan KKN Internasional','2027-01-20','2027-02-10',7,'Pelepasan resmi dan pelaksanaan program pengabdian kepada masyarakat di negara penempatan.',1,1,0),(44,5,'Pelaporan Akhir, Seminar Hasil & Evaluasi','2027-02-15','2027-02-25',8,'Penyusunan laporan akhir kegiatan, desiminasi hasil pengabdian, serta penilaian akhir.',1,0,0);
/*!40000 ALTER TABLE `timeline` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `users` (
  `id_user` int(11) NOT NULL AUTO_INCREMENT,
  `api_id` varchar(100) DEFAULT NULL,
  `nim` varchar(30) DEFAULT NULL,
  `nama` varchar(150) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password` varchar(255) DEFAULT NULL,
  `role` enum('mahasiswa','staff','admin') NOT NULL,
  `status` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime NOT NULL DEFAULT current_timestamp(),
  `updated_at` datetime NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  PRIMARY KEY (`id_user`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `nim` (`nim`)
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,NULL,'2108107001','Morin Pita Laura','morin.laura@syekhnurjati.ac.id','$2b$10$sgsxJijZLBxwYjqXD455W.EySvl0yWSOOlwMhASwVJqk/w9ojvo2O','mahasiswa',1,'2026-09-30 00:44:29','2026-10-26 23:10:05'),(2,NULL,NULL,'Dr. H. Ahmad Fauzi, M.Pd.','ahmad.fauzi@syekhnurjati.ac.id','$2b$10$XwlrGpwT5cNJS1xJpTgAI.zebn2a.2usr.x2Br482t89W2NBTCH5S','staff',1,'2026-09-30 00:44:29','2026-11-09 08:30:20'),(3,NULL,NULL,'Super Administrator LP2M','admin.kkn@syekhnurjati.ac.id','$2b$10$qRuoDQ2fUzk.4HPVEAqty.27uEjThOBwOlLnOydbHKVbx08PLd8UG','admin',1,'2026-09-30 00:44:29','2026-10-26 23:10:06'),(4,NULL,'2108107002','Muhammad Rizki Pratama','rizki.pratama@syekhnurjati.ac.id','$2b$10$Gkwpof5Q8PWfsBicl5xE3eALRlrAlqB3Yo341pV.PfiyU0JRIE3m6','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:06'),(5,NULL,'2108201015','Aisyah Nur Salsabila','aisyah.salsabila@syekhnurjati.ac.id','$2b$10$8fWNmIp8YSs0ITusB0lsF.XD.6y0zzFWE9tjOxBdl8R2mvSgXBUuC','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:06'),(6,NULL,'2108302020','Farhan Dwi Cahyo','farhan.cahyo@syekhnurjati.ac.id','$2b$10$D8yrnnvodZjirRouMSwisesLqXs5RrG3HonHTnFPXoo7wYmBhirve','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:06'),(7,NULL,'2108403010','Nadia Putri Rahmadani','nadia.putri@syekhnurjati.ac.id','$2b$10$mykesOjSKk623Nyv9nR06uoEDS.5h4ERYSEn0QNLntmRucoMVrCSC','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:06'),(8,NULL,'2108504005','Ahmad Zaki Al-Faruq','ahmad.zaki@syekhnurjati.ac.id','$2b$10$3f1Zxme8aGms7.OokLkuaegrg5EtG0nRy3nZNPS5ByoYK5s/12DAC','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:06'),(9,NULL,'2108107023','Siti Sarah Wardani','siti.sarah@syekhnurjati.ac.id','$2b$10$c3NzkQ5NRdHe6duNZhyKjuvI.WW0./tjDMcLFx/WdOS/sbAIErI7a','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:06'),(10,NULL,'2108201033','Ilham Maulana Yusuf','ilham.maulana@syekhnurjati.ac.id','$2b$10$774qoPzfshyyTVJgnCaAp..G9bSdsxoMWzPW5.jJE6eNBstrjBkw2','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:06'),(11,NULL,'2108302041','Fathimah Azzahra','fathimah.azzahra@syekhnurjati.ac.id','$2b$10$loWorbSFP0by6TUu9RNgAerPRalAmxUFUAze9lSBtyuQxj4iAyo0a','mahasiswa',1,'2026-09-30 05:56:49','2026-10-26 23:10:07'),(12,NULL,'2108403055','Dimas Aditya Nugraha','dimas.aditya@syekhnurjati.ac.id','$2b$10$fo3SwRXUllPACmwohetMuOQBoIIMvXX5UMOCzgwXWCSpKTLGeZOKe','mahasiswa',1,'2026-09-30 05:56:50','2026-10-26 23:10:07'),(13,NULL,'2108504018','Zahra Anindya Putri','zahra.anindya@syekhnurjati.ac.id','$2b$10$g2PGbuMtjJs.y6A53wldYeUZ2/Rrvi2d8rXwVZ2WkwOa9qbFfNFQa','mahasiswa',1,'2026-09-30 05:56:50','2026-10-26 23:10:07'),(14,NULL,'2108107044','Rendy Kurniawan','rendy.kurniawan@syekhnurjati.ac.id','$2b$10$qFB4YbJ4NNUBcv.QLL9FMukFJTGf9w3mhvx6J2CnpWlaGJeV1dg1.','mahasiswa',1,'2026-09-30 05:56:50','2026-10-26 23:10:07'),(15,NULL,NULL,'Siti Nurhaliza, M.Hum.','siti.nurhaliza@syekhnurjati.ac.id','$2b$10$V5CwnW3Iw5Rx7L9PkEtryutBJN6eSDLS12YLrecex77695zCPBVAK','staff',1,'2026-09-30 06:32:47','2026-10-26 23:10:07'),(17,NULL,NULL,'Fitri Handayani, S.Kom.','fitri.handayani@syekhnurjati.ac.id','$2b$10$7ou4hmCwzNfqwJ97vh/6NOU420GUxf1QbxTUD.hAtnNk6r8vH7cti','staff',1,'2026-09-30 06:32:47','2026-10-26 23:10:07'),(18,NULL,NULL,'Budi Santoso, M.T.','budi.santoso@syekhnurjati.ac.id','$2b$10$/.JeiT.z7CdlSPbZZYE6jOdtKyayKTM0Jd7cUui4R1jxzeAzr7Kaq','staff',0,'2026-09-30 06:32:47','2026-11-09 08:40:28'),(19,'83356|nolOShcrj4b3CujJXdf2fM2ltgilIuMfwB3kS2Iz5a6b2f0a','2388010040','MORIN PITA LAURA','morin10@mail.syekhnurjati.ac.id','$2b$10$SUKr8JAiR3YDpW.rOTr3pOb9U0sMWcTPOo6lRGcb39NaOT3gLd7iG','mahasiswa',1,'2026-10-11 08:07:10','2026-10-26 23:10:08'),(20,'83358|jj3npPE7QDkofkBa0PWcH59K8rJIMm3EPFjmKrQN5f6a91ec','2388010047','MOHAMMAD RAIHAN AKBAR','raihan13akbar@gmail.com','$2b$10$8AKAIlApAqh1IDMD1ONtfuZwQsQGyB0uh8dgjt9e9dGX0pfBS0mvW','mahasiswa',1,'2026-10-11 08:16:54','2026-10-26 23:10:08'),(21,'83365|9820srTYkWSBHSKsPuyXuKIFtrmeWmL4p6F8yAG3236532fe','2381020073','MUHAMAD ILHAM','m.ilham@mail.syekhnurjati.ac.id','$2b$10$yQq3X2GGXJIHL5y.BA6hBOPNlTwW6STeg7SYExW/i.WOU8jvR6yAG','mahasiswa',1,'2026-10-11 09:10:45','2026-10-26 23:10:08'),(22,'83487|RmTluWRbiW1es9OdBcUZyp6yNlOBAq3REGKKWBi78e8580d7','2388010046','ALIYYAH AZZAHRA TAQI KUSUMA','aliyyahazzahra@mail.syekhnurjati.ac.id','$2b$10$8y1PLVL//x47JbbvPajxXeaWnGUJFfRGn18U6.9EjC5RBfqW6uvKa','mahasiswa',1,'2026-10-12 03:29:00','2026-10-26 23:10:08'),(23,'83535|QfdDmZj5ZyqNDs0FaR8SJHttTkFgwQ7O5GcY9YA4d12e4474','2388010036','KHOSYYATILLAH','khosyatillah@mail.syekhnurjati.ac.id','$2b$10$nMLoCBDqRjclrqa6fkazku6zy4b2Cr.VpNHY.eDtlkNWCBsD0u/2q','mahasiswa',1,'2026-10-12 06:00:33','2026-10-26 23:10:08'),(24,'84840|KPMENwuTqWXbNaJxZgQjrcJzy33KmF8VA8r7vCLUe213ce11','2388010028','MUHAMMAD RAFLY SAPUTRA','-','$2b$10$wW4b2zU/M6dCX59NI004De1KZOV8HoTfNsfQTXz7wN2cybPJhWo9W','mahasiswa',1,'2026-10-19 08:15:24','2026-10-26 23:10:08'),(25,NULL,NULL,'Morin Pita Laura (Admin LP2M)','admin.morin10@mail.syekhnurjati.ac.id','$2b$10$heFh0HAUVeLy9wc/5gPDpeiI18SOuGSn0WFvwr6HibVYwnlh.opA2','admin',1,'2026-10-26 16:10:09','2026-10-26 16:10:09'),(26,NULL,NULL,'Morin Pita Laura (Staff LP2M)','staff.morin10@mail.syekhnurjati.ac.id','$2b$10$mmhNhmQ3BWu/YQXKtJMt8e2.iWe8NEpTi7vxAGU7YzDS3gCbVeNmu','staff',1,'2026-10-26 16:10:09','2026-10-26 16:10:09');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `verifikasi_dokumen`
--

DROP TABLE IF EXISTS `verifikasi_dokumen`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `verifikasi_dokumen` (
  `id_verifikasi` int(11) NOT NULL AUTO_INCREMENT,
  `id_dokumen` int(11) NOT NULL,
  `id_staff` int(11) NOT NULL,
  `status` enum('Valid','Revisi','Ditolak') NOT NULL,
  `catatan` text DEFAULT NULL,
  `tanggal_verifikasi` datetime NOT NULL DEFAULT current_timestamp(),
  PRIMARY KEY (`id_verifikasi`),
  KEY `fk_verifikasi_dokumen` (`id_dokumen`),
  KEY `fk_verifikasi_staff` (`id_staff`),
  CONSTRAINT `fk_verifikasi_dokumen` FOREIGN KEY (`id_dokumen`) REFERENCES `dokumen_pendaftaran` (`id_dokumen`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_verifikasi_staff` FOREIGN KEY (`id_staff`) REFERENCES `staff` (`id_staff`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `verifikasi_dokumen`
--

LOCK TABLES `verifikasi_dokumen` WRITE;
/*!40000 ALTER TABLE `verifikasi_dokumen` DISABLE KEYS */;
INSERT INTO `verifikasi_dokumen` VALUES (1,8,1,'Revisi','kurang sesuai','2026-09-30 14:59:17'),(2,145,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:05:05'),(3,146,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:05:05'),(4,147,1,'Revisi','Salah kirim','2026-11-30 00:05:05'),(5,148,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:05:05'),(6,149,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:05:05'),(7,150,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:05:05'),(8,145,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:08:32'),(9,146,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:08:32'),(10,147,1,'Valid','Salah kirim','2026-11-30 00:08:32'),(11,148,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:08:32'),(12,149,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:08:32'),(13,150,1,'Valid','Dokumen telah diverifikasi dan memenuhi persyaratan.','2026-11-30 00:08:32');
/*!40000 ALTER TABLE `verifikasi_dokumen` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `wawancara`
--

DROP TABLE IF EXISTS `wawancara`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `wawancara` (
  `id_wawancara` int(11) NOT NULL AUTO_INCREMENT,
  `id_pendaftaran` int(11) NOT NULL,
  `id_staff` int(11) NOT NULL,
  `tanggal_wawancara` datetime NOT NULL,
  `catatan` text DEFAULT NULL,
  `status` enum('Terjadwal','Selesai','Batal') NOT NULL DEFAULT 'Terjadwal',
  PRIMARY KEY (`id_wawancara`),
  KEY `fk_wawancara_pendaftaran` (`id_pendaftaran`),
  KEY `fk_wawancara_staff` (`id_staff`),
  CONSTRAINT `fk_wawancara_pendaftaran` FOREIGN KEY (`id_pendaftaran`) REFERENCES `pendaftaran` (`id_pendaftaran`) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT `fk_wawancara_staff` FOREIGN KEY (`id_staff`) REFERENCES `staff` (`id_staff`) ON DELETE NO ACTION ON UPDATE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=27 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `wawancara`
--

LOCK TABLES `wawancara` WRITE;
/*!40000 ALTER TABLE `wawancara` DISABLE KEYS */;
INSERT INTO `wawancara` VALUES (1,13,1,'2026-03-24 02:00:00','Wawancara berjalan kondusif. Mahasiswa menguasai materi dan mampu berkomunikasi dengan baik.','Selesai'),(2,2,1,'2026-03-25 03:00:00','Wawancara berjalan kondusif. Mahasiswa menguasai materi dan mampu berkomunikasi dengan baik.','Selesai'),(3,3,1,'2026-03-26 04:00:00','Wawancara berjalan kondusif. Mahasiswa menguasai materi dan mampu berkomunikasi dengan baik.','Selesai'),(4,4,1,'2026-03-27 05:00:00','Wawancara berjalan kondusif. Mahasiswa menguasai materi dan mampu berkomunikasi dengan baik.','Selesai'),(5,5,1,'2026-03-28 06:00:00','Wawancara berjalan kondusif. Mahasiswa menguasai materi dan mampu berkomunikasi dengan baik.','Selesai'),(6,6,1,'2026-03-24 07:00:00','Wawancara berjalan kondusif. Mahasiswa menguasai materi dan mampu berkomunikasi dengan baik.','Selesai'),(7,7,1,'2026-03-25 02:00:00','Wawancara berjalan kondusif. Mahasiswa menguasai materi dan mampu berkomunikasi dengan baik.','Selesai'),(8,8,1,'2026-03-26 03:00:00','Wawancara terjadwal melalui Zoom Room 02.','Terjadwal'),(9,9,1,'2026-03-27 04:00:00','Wawancara terjadwal melalui Zoom Room 03.','Terjadwal'),(10,10,4,'2026-11-09 00:00:00','Wawancara terjadwal melalui Zoom Room 01.','Selesai'),(11,11,1,'2026-03-24 06:00:00','Wawancara terjadwal melalui Zoom Room 02.','Terjadwal'),(12,12,1,'2026-03-25 07:00:00','Wawancara terjadwal melalui Zoom Room 03.','Terjadwal'),(20,31,1,'2026-11-09 09:00:00','Sangat direkomendasikan sebagai Ketua Delegasi KKN Internasional Gelombang 3.','Selesai'),(21,27,1,'2026-11-09 09:00:00','Kompetensi akademik dan bahasa asing sangat unggul.','Selesai'),(22,26,1,'2026-11-09 09:00:00','Memenuhi seluruh kualifikasi delegasi KKN Internasional.','Selesai'),(23,28,1,'2026-11-09 09:00:00','Aktif berorganisasi dan siap mengabdi di negara penempatan.','Selesai'),(24,30,1,'2026-11-09 09:00:00','Memenuhi kriteria seleksi administrasi dan wawancara.','Selesai'),(25,29,1,'2026-11-09 09:00:00','Lolos seleksi delegasi KKN Internasional Gelombang 3.','Selesai'),(26,25,1,'2026-11-09 09:00:00','Nilai akhir belum memenuhi batas kuota tertinggi.','Selesai');
/*!40000 ALTER TABLE `wawancara` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-11-30 14:10:18
