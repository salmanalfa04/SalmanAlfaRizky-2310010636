-- MySQL dump 10.13  Distrib 8.0.44, for Linux (x86_64)
--
-- Host: localhost    Database: db_wisata
-- ------------------------------------------------------
-- Server version	8.0.44-0ubuntu0.24.04.1

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `object_wisata`
--

DROP TABLE IF EXISTS `object_wisata`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `object_wisata` (
  `id_wisata` int NOT NULL AUTO_INCREMENT,
  `nama_wisata` varchar(100) DEFAULT NULL,
  `lokasi` varchar(100) DEFAULT NULL,
  `harga_tiket` int DEFAULT NULL,
  PRIMARY KEY (`id_wisata`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `object_wisata`
--

LOCK TABLES `object_wisata` WRITE;
/*!40000 ALTER TABLE `object_wisata` DISABLE KEYS */;
INSERT INTO `object_wisata` VALUES (2,'Air Terjun Bajuin','Banjuin',10000),(3,'Bukit Matang Kaladan','Aranio, Banjar Regency, South Kalimantan 70671',10000),(4,'Air Terjun Haratai Loksado','Haratai, Loksado, South Hulu Sungai Regency, South Kalimantan 71282',10000);
/*!40000 ALTER TABLE `object_wisata` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pengunjung`
--

DROP TABLE IF EXISTS `pengunjung`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pengunjung` (
  `id_pengunjung` int NOT NULL AUTO_INCREMENT,
  `nama_pengunjung` varchar(100) DEFAULT NULL,
  `no_hp` varchar(20) DEFAULT NULL,
  PRIMARY KEY (`id_pengunjung`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pengunjung`
--

LOCK TABLES `pengunjung` WRITE;
/*!40000 ALTER TABLE `pengunjung` DISABLE KEYS */;
INSERT INTO `pengunjung` VALUES (1,'Maulana','089087654532'),(2,'Khafi','081234543212'),(3,'Ahmad','089767564321'),(4,'Iqbal','081234567898'),(5,'Maulana','089087654521');
/*!40000 ALTER TABLE `pengunjung` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `transaksi_tiket`
--

DROP TABLE IF EXISTS `transaksi_tiket`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `transaksi_tiket` (
  `id_transaksi` int NOT NULL AUTO_INCREMENT,
  `tanggal` date DEFAULT NULL,
  `id_wisata` int DEFAULT NULL,
  `id_pengunjung` int DEFAULT NULL,
  `jumlah_tiket` int DEFAULT NULL,
  `total_harga` int DEFAULT NULL,
  PRIMARY KEY (`id_transaksi`),
  KEY `id_wisata` (`id_wisata`),
  KEY `id_pengunjung` (`id_pengunjung`),
  CONSTRAINT `transaksi_tiket_ibfk_1` FOREIGN KEY (`id_wisata`) REFERENCES `object_wisata` (`id_wisata`),
  CONSTRAINT `transaksi_tiket_ibfk_2` FOREIGN KEY (`id_pengunjung`) REFERENCES `pengunjung` (`id_pengunjung`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `transaksi_tiket`
--

LOCK TABLES `transaksi_tiket` WRITE;
/*!40000 ALTER TABLE `transaksi_tiket` DISABLE KEYS */;
INSERT INTO `transaksi_tiket` VALUES (1,'2026-01-03',3,3,2,20000),(2,'2026-01-03',3,1,2,20000),(3,'2026-01-03',3,5,1,10000),(4,'2026-01-03',3,3,3,30000);
/*!40000 ALTER TABLE `transaksi_tiket` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-01-04  2:49:06
