/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.19  Distrib 10.11.16-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: perpustakaan1
-- ------------------------------------------------------
-- Server version	10.11.16-MariaDB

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
-- Table structure for table `buku`
--

DROP TABLE IF EXISTS `buku`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `buku` (
  `Id_buku` int(11) NOT NULL,
  `Judul` varchar(50) DEFAULT NULL,
  `Pengarang` varchar(50) DEFAULT NULL,
  `Penerbit` varchar(50) DEFAULT NULL,
  `Tahun_terbit` int(11) DEFAULT NULL,
  PRIMARY KEY (`Id_buku`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `buku`
--

LOCK TABLES `buku` WRITE;
/*!40000 ALTER TABLE `buku` DISABLE KEYS */;
INSERT INTO `buku` VALUES
(100,'AI untuk Pemula','Andi Gunawan','OpenAI Press',2024);
/*!40000 ALTER TABLE `buku` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `detail_peminjaman`
--

DROP TABLE IF EXISTS `detail_peminjaman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `detail_peminjaman` (
  `Id_detail_pinjam` int(11) NOT NULL,
  `Id_peminjaman` int(11) DEFAULT NULL,
  `Id_buku` int(11) DEFAULT NULL,
  `Tgl_realisasi_pengembalian` date DEFAULT NULL,
  `Status_pengembalian` varchar(20) DEFAULT NULL,
  `Jumlah_denda` int(11) DEFAULT NULL,
  `Tanggal_dikenakan_denda` date DEFAULT NULL,
  `Status_pembayaran` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`Id_detail_pinjam`),
  KEY `Id_peminjaman` (`Id_peminjaman`),
  KEY `Id_buku` (`Id_buku`),
  CONSTRAINT `detail_peminjaman_ibfk_1` FOREIGN KEY (`Id_peminjaman`) REFERENCES `peminjaman` (`Id_peminjaman`),
  CONSTRAINT `detail_peminjaman_ibfk_2` FOREIGN KEY (`Id_buku`) REFERENCES `buku` (`Id_buku`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `detail_peminjaman`
--

LOCK TABLES `detail_peminjaman` WRITE;
/*!40000 ALTER TABLE `detail_peminjaman` DISABLE KEYS */;
INSERT INTO `detail_peminjaman` VALUES
(1,1,100,'2025-10-05','Tepat Waktu',NULL,NULL,NULL),
(2,1,100,'2025-10-08','Terlambat',15000,'2025-10-08','Belum Lunas');
/*!40000 ALTER TABLE `detail_peminjaman` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_general_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'NO_ZERO_IN_DATE,NO_ZERO_DATE,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER trg_status_pengembalian
BEFORE INSERT ON Detail_peminjaman
FOR EACH ROW
BEGIN
    DECLARE rencana DATE;
    DECLARE hari_telat INT;

    
    SELECT Tanggal_rencana_pengembalian INTO rencana
    FROM Peminjaman
    WHERE Id_peminjaman = NEW.Id_peminjaman;

    IF NEW.Tgl_realisasi_pengembalian <= rencana THEN
        SET NEW.Status_pengembalian = 'Tepat Waktu';
        SET NEW.Jumlah_denda = NULL;
        SET NEW.Tanggal_dikenakan_denda = NULL;
        SET NEW.Status_pembayaran = NULL;
    ELSE
        SET NEW.Status_pengembalian = 'Terlambat';
        SET hari_telat = DATEDIFF(NEW.Tgl_realisasi_pengembalian, rencana);
        SET NEW.Jumlah_denda = hari_telat * 5000;
        SET NEW.Tanggal_dikenakan_denda = NEW.Tgl_realisasi_pengembalian;
        SET NEW.Status_pembayaran = 'Belum Lunas';
    END IF;
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `kartu_mahasiswa`
--

DROP TABLE IF EXISTS `kartu_mahasiswa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `kartu_mahasiswa` (
  `no_polis` int(11) NOT NULL,
  `NPM` int(11) DEFAULT NULL,
  `Alamat` varchar(50) DEFAULT NULL,
  `Prodi` varchar(15) DEFAULT NULL,
  `Tanggal_Lahir` date DEFAULT NULL,
  PRIMARY KEY (`no_polis`),
  KEY `NPM` (`NPM`),
  CONSTRAINT `kartu_mahasiswa_ibfk_1` FOREIGN KEY (`NPM`) REFERENCES `mahasiswa` (`NPM`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `kartu_mahasiswa`
--

LOCK TABLES `kartu_mahasiswa` WRITE;
/*!40000 ALTER TABLE `kartu_mahasiswa` DISABLE KEYS */;
/*!40000 ALTER TABLE `kartu_mahasiswa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mahasiswa`
--

DROP TABLE IF EXISTS `mahasiswa`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `mahasiswa` (
  `NPM` int(11) NOT NULL,
  `Nama` varchar(255) DEFAULT NULL,
  `Alamat` varchar(100) DEFAULT NULL,
  `Email` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`NPM`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mahasiswa`
--

LOCK TABLES `mahasiswa` WRITE;
/*!40000 ALTER TABLE `mahasiswa` DISABLE KEYS */;
INSERT INTO `mahasiswa` VALUES
(12345,'Budi Santoso','Jl. Merpati No.10','budi.ganteng@gmail.com'),
(67890,'Siti Rahma','Jl. Kenanga No. 5','siti@gmail.com');
/*!40000 ALTER TABLE `mahasiswa` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `peminjaman`
--

DROP TABLE IF EXISTS `peminjaman`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `peminjaman` (
  `Id_peminjaman` int(11) NOT NULL,
  `NPM` int(11) DEFAULT NULL,
  `Id_petugas` int(11) DEFAULT NULL,
  `Tanggal_peminjaman` date DEFAULT NULL,
  `Tanggal_rencana_pengembalian` date DEFAULT NULL,
  PRIMARY KEY (`Id_peminjaman`),
  KEY `NPM` (`NPM`),
  KEY `Id_petugas` (`Id_petugas`),
  CONSTRAINT `peminjaman_ibfk_1` FOREIGN KEY (`NPM`) REFERENCES `mahasiswa` (`NPM`),
  CONSTRAINT `peminjaman_ibfk_2` FOREIGN KEY (`Id_petugas`) REFERENCES `petugas` (`Id_petugas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `peminjaman`
--

LOCK TABLES `peminjaman` WRITE;
/*!40000 ALTER TABLE `peminjaman` DISABLE KEYS */;
INSERT INTO `peminjaman` VALUES
(1,12345,1,'2025-10-01','2025-10-05');
/*!40000 ALTER TABLE `peminjaman` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `petugas`
--

DROP TABLE IF EXISTS `petugas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `petugas` (
  `Id_petugas` int(11) NOT NULL,
  `Nama` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`Id_petugas`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petugas`
--

LOCK TABLES `petugas` WRITE;
/*!40000 ALTER TABLE `petugas` DISABLE KEYS */;
INSERT INTO `petugas` VALUES
(1,'Ani Kusuma');
/*!40000 ALTER TABLE `petugas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `petugas_kontrak`
--

DROP TABLE IF EXISTS `petugas_kontrak`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `petugas_kontrak` (
  `Id_petugas` int(11) NOT NULL,
  `Durasi_kontrak` int(11) NOT NULL,
  PRIMARY KEY (`Id_petugas`),
  CONSTRAINT `petugas_kontrak_ibfk_1` FOREIGN KEY (`Id_petugas`) REFERENCES `petugas` (`Id_petugas`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petugas_kontrak`
--

LOCK TABLES `petugas_kontrak` WRITE;
/*!40000 ALTER TABLE `petugas_kontrak` DISABLE KEYS */;
/*!40000 ALTER TABLE `petugas_kontrak` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `petugas_tetap`
--

DROP TABLE IF EXISTS `petugas_tetap`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `petugas_tetap` (
  `Id_petugas` int(11) NOT NULL,
  `Tunjangan` int(11) NOT NULL,
  PRIMARY KEY (`Id_petugas`),
  CONSTRAINT `petugas_tetap_ibfk_1` FOREIGN KEY (`Id_petugas`) REFERENCES `petugas` (`Id_petugas`) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `petugas_tetap`
--

LOCK TABLES `petugas_tetap` WRITE;
/*!40000 ALTER TABLE `petugas_tetap` DISABLE KEYS */;
/*!40000 ALTER TABLE `petugas_tetap` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Dumping routines for database 'perpustakaan1'
--
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-09 15:00:56
