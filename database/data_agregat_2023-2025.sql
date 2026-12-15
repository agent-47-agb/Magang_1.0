/*M!999999\- enable the sandbox mode */ 
-- MariaDB dump 10.20-13.0.2-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: data_agregat_2023-2025
-- ------------------------------------------------------
-- Server version	13.0.2-MariaDB

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*M!100616 SET @OLD_NOTE_VERBOSITY=@@NOTE_VERBOSITY, NOTE_VERBOSITY=0 */;

--
-- Table structure for table `agama_2023`
--

DROP TABLE IF EXISTS `agama_2023`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `agama_2023` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `islam` int(11) NOT NULL,
  `kristen` int(11) NOT NULL,
  `katolik` int(11) NOT NULL,
  `hindu` int(11) NOT NULL,
  `budha` int(11) NOT NULL,
  `konghuchu` int(11) NOT NULL,
  `kepercayaan` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agama_2023`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `agama_2023` WRITE;
/*!40000 ALTER TABLE `agama_2023` DISABLE KEYS */;
INSERT INTO `agama_2023` VALUES
('1571',12,'KOTA JAMBI',557775,39811,10333,185,28849,553,4),
('157101',1,'Telanaipura',51839,3328,498,12,203,3,0),
('157102',2,'Jambi Selatan',50510,3158,1006,39,3450,54,0),
('157103',3,'Jambi Timur',53270,2858,1501,3,8737,141,1),
('157104',4,'Pasar Jambi',8325,496,274,2,2052,20,0),
('157105',5,'Pelayangan',13589,26,0,0,0,0,0),
('157106',6,'Danau Teluk',13467,1,0,0,0,0,0),
('157107',7,'Kota Baru',80211,5968,1283,26,2121,29,3),
('157108',8,'Jelutung',49503,2889,859,14,6761,211,0),
('157109',9,'Alam Barajo',98329,11506,2209,19,1053,23,0),
('157110',10,'Danau Sipin',41130,885,334,0,425,4,0),
('157111',11,'Paal Merah',97602,8696,2369,70,4047,68,0);
/*!40000 ALTER TABLE `agama_2023` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `agama_2024`
--

DROP TABLE IF EXISTS `agama_2024`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `agama_2024` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `islam` int(11) NOT NULL,
  `kristen` int(11) NOT NULL,
  `katolik` int(11) NOT NULL,
  `hindu` int(11) NOT NULL,
  `budha` int(11) NOT NULL,
  `konghuchu` int(11) NOT NULL,
  `kepercayaan` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agama_2024`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `agama_2024` WRITE;
/*!40000 ALTER TABLE `agama_2024` DISABLE KEYS */;
INSERT INTO `agama_2024` VALUES
('1571',12,'KOTA JAMBI',569139,40573,10464,183,28698,595,4),
('157101',1,'Telanaipura',52873,3345,509,11,208,3,0),
('157102',2,'Jambi Selatan',50877,3206,1031,38,3422,59,0),
('157103',3,'Jambi Timur',53488,2813,1482,3,8759,145,1),
('157104',4,'Pasar Jambi',8198,485,263,7,1981,20,0),
('157105',5,'Pelayangan',13788,26,0,0,0,0,0),
('157106',6,'Danau Teluk',13639,1,0,0,0,0,0),
('157107',7,'Kota Baru',82763,6115,1298,26,2100,41,3),
('157108',8,'Jelutung',50058,2844,871,14,6622,223,0),
('157109',9,'Alam Barajo',102361,11988,2279,16,1040,23,0),
('157110',10,'Danau Sipin',41320,894,341,0,419,4,0),
('157111',11,'Paal Merah',99774,8856,2390,68,4147,77,0);
/*!40000 ALTER TABLE `agama_2024` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `agama_2025`
--

DROP TABLE IF EXISTS `agama_2025`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `agama_2025` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `islam` int(11) NOT NULL,
  `kristen` int(11) NOT NULL,
  `katolik` int(11) NOT NULL,
  `hindu` int(11) NOT NULL,
  `budha` int(11) NOT NULL,
  `konghuchu` int(11) NOT NULL,
  `kepercayaan` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `agama_2025`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `agama_2025` WRITE;
/*!40000 ALTER TABLE `agama_2025` DISABLE KEYS */;
INSERT INTO `agama_2025` VALUES
('1571',12,'KOTA JAMBI',578564,41194,10502,184,28670,597,9),
('157101',1,'Telanaipura',53435,3296,510,11,202,3,0),
('157102',2,'Jambi Selatan',51210,3212,1038,39,3442,54,0),
('157103',3,'Jambi Timur',53935,2784,1460,3,8642,153,1),
('157104',4,'Pasar Jambi',8115,452,275,7,1939,19,0),
('157105',5,'Pelayangan',13890,25,0,0,1,0,0),
('157106',6,'Danau Teluk',13839,1,0,0,0,0,0),
('157107',7,'Kota Baru',84776,6280,1299,27,2112,44,3),
('157108',8,'Jelutung',50315,2864,847,13,6628,227,0),
('157109',9,'Alam Barajo',105660,12358,2315,16,1040,23,5),
('157110',10,'Danau Sipin',41619,882,348,0,409,4,0),
('157111',11,'Paal Merah',101770,9040,2410,68,4255,70,0);
/*!40000 ALTER TABLE `agama_2025` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jenis_kelamin_2023`
--

DROP TABLE IF EXISTS `jenis_kelamin_2023`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis_kelamin_2023` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `laki_laki` int(11) NOT NULL,
  `perempuan` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jenis_kelamin_2023`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jenis_kelamin_2023` WRITE;
/*!40000 ALTER TABLE `jenis_kelamin_2023` DISABLE KEYS */;
INSERT INTO `jenis_kelamin_2023` VALUES
('1571',12,'KOTA JAMBI',320196,317314,637510),
('157101',1,'Telanaipura',27937,27946,55883),
('157102',2,'Jambi Selatan',29116,29101,58217),
('157103',3,'Jambi Timur',33545,32966,66511),
('157104',4,'Pasar Jambi',5493,5676,11169),
('157105',5,'Pelayangan',6932,6683,13615),
('157106',6,'Danau Teluk',6808,6660,13468),
('157107',7,'Kota Baru',45043,44598,89641),
('157108',8,'Jelutung',30081,30156,60237),
('157109',9,'Alam Barajo',56699,56440,113139),
('157110',10,'Danau Sipin',21429,21349,42778),
('157111',11,'Paal Merah',57113,55739,112852);
/*!40000 ALTER TABLE `jenis_kelamin_2023` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jenis_kelamin_2024`
--

DROP TABLE IF EXISTS `jenis_kelamin_2024`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis_kelamin_2024` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `laki_laki` int(11) NOT NULL,
  `perempuan` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jenis_kelamin_2024`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jenis_kelamin_2024` WRITE;
/*!40000 ALTER TABLE `jenis_kelamin_2024` DISABLE KEYS */;
INSERT INTO `jenis_kelamin_2024` VALUES
('1571',12,'KOTA JAMBI',326268,323388,649656),
('157101',1,'Telanaipura',28418,28531,56949),
('157102',2,'Jambi Selatan',29268,29365,58633),
('157103',3,'Jambi Timur',33602,33089,66691),
('157104',4,'Pasar Jambi',5381,5573,10954),
('157105',5,'Pelayangan',7018,6796,13814),
('157106',6,'Danau Teluk',6923,6717,13640),
('157107',7,'Kota Baru',46474,45872,92346),
('157108',8,'Jelutung',30273,30359,60632),
('157109',9,'Alam Barajo',59032,58675,117707),
('157110',10,'Danau Sipin',21556,21422,42978),
('157111',11,'Paal Merah',58323,56989,115312);
/*!40000 ALTER TABLE `jenis_kelamin_2024` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `jenis_kelamin_2025`
--

DROP TABLE IF EXISTS `jenis_kelamin_2025`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `jenis_kelamin_2025` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `laki_laki` int(11) NOT NULL,
  `perempuan` int(11) NOT NULL,
  `jumlah` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `jenis_kelamin_2025`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `jenis_kelamin_2025` WRITE;
/*!40000 ALTER TABLE `jenis_kelamin_2025` DISABLE KEYS */;
INSERT INTO `jenis_kelamin_2025` VALUES
('1571',12,'KOTA JAMBI',331115,328605,659720),
('157101',1,'Telanaipura',28649,28808,57457),
('157102',2,'Jambi Selatan',29410,29585,58995),
('157103',3,'Jambi Timur',33746,33232,66978),
('157104',4,'Pasar Jambi',5304,5503,10807),
('157105',5,'Pelayangan',7065,6851,13916),
('157106',6,'Danau Teluk',7025,6815,13840),
('157107',7,'Kota Baru',47531,47010,94541),
('157108',8,'Jelutung',30396,30498,60894),
('157109',9,'Alam Barajo',60867,60550,121417),
('157110',10,'Danau Sipin',21716,21546,43262),
('157111',11,'Paal Merah',59406,58207,117613);
/*!40000 ALTER TABLE `jenis_kelamin_2025` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pekerjaan_2023`
--

DROP TABLE IF EXISTS `pekerjaan_2023`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pekerjaan_2023` (
  `kode` varchar(6) NOT NULL,
  `No` int(4) DEFAULT NULL,
  `Wilayah` varchar(24) DEFAULT NULL,
  `Tidak/Belum_Bekerja` int(11) DEFAULT 0,
  `Pengurus_Rumah_Tangga` int(11) DEFAULT 0,
  `Pelajar/Mahasiswa` int(11) DEFAULT 0,
  `Pensiunan` int(11) DEFAULT 0,
  `Tentara_Nasional_Indonesia` int(11) DEFAULT 0,
  `Kepolisian_RI_(POLRI)` int(11) DEFAULT 0,
  `Perdagangan` int(11) DEFAULT 0,
  `Petani/Perkebunan` int(11) DEFAULT 0,
  `Peternak` int(11) DEFAULT 0,
  `Nelayan/Perikanan` int(11) DEFAULT 0,
  `Industri` int(11) DEFAULT 0,
  `Konstruksi` int(11) DEFAULT 0,
  `Transportasi` int(11) DEFAULT 0,
  `Karyawan_Swasta` int(11) DEFAULT 0,
  `Karyawan_BUMN` int(11) DEFAULT 0,
  `Karyawan_Honorer` int(11) DEFAULT 0,
  `Buruh_Harian_Lepas` int(11) DEFAULT 0,
  `Buruh_Tani/Perkebunan` int(11) DEFAULT 0,
  `Buruh_Nelayan/Perikanan` int(11) DEFAULT 0,
  `Buruh_Peternakan` int(11) DEFAULT 0,
  `Pembantu_Rumah_Tangga` int(11) DEFAULT 0,
  `Tukang_Cukur` int(11) DEFAULT 0,
  `Tukang_Listrik` int(11) DEFAULT 0,
  `Tukang_Batu` int(11) DEFAULT 0,
  `Tukang_Kayu` int(11) DEFAULT 0,
  `Tukang_Sol_Sepatu` int(11) DEFAULT 0,
  `Tukang_Las/Pandai_Besi` int(11) DEFAULT 0,
  `Tukang_Jahit` int(11) DEFAULT 0,
  `Tukang_Gigi` int(11) DEFAULT 0,
  `Penata_Rias` int(11) DEFAULT 0,
  `Penata_Busana` int(11) DEFAULT 0,
  `Penata_Rambut` int(11) DEFAULT 0,
  `Mekanik` int(11) DEFAULT 0,
  `Seniman` int(11) DEFAULT 0,
  `Tabib` int(11) DEFAULT 0,
  `Paraji` int(11) DEFAULT 0,
  `Perancang_Busana` int(11) DEFAULT 0,
  `Penterjemah` int(11) DEFAULT 0,
  `Imam_Masjid` int(11) DEFAULT 0,
  `Pendeta` int(11) DEFAULT 0,
  `Pastor` int(11) DEFAULT 0,
  `Wartawan` int(11) DEFAULT 0,
  `Ustad/Mubalig` int(11) DEFAULT 0,
  `Juru_Masak` int(11) DEFAULT 0,
  `Anggota_DPR_RI` int(11) DEFAULT 0,
  `Anggota_DPD_RI` int(11) DEFAULT 0,
  `Anggota_BPK` int(11) DEFAULT 0,
  `Presiden` int(11) DEFAULT 0,
  `Wakil_Presiden` int(11) DEFAULT 0,
  `Anggota_Mahkamah_Konstitusi` int(11) DEFAULT 0,
  `Anggota_Kabinet_Kementerian` int(11) DEFAULT 0,
  `Duta_Besar` int(11) DEFAULT 0,
  `Gubernur` int(11) DEFAULT 0,
  `Wakil_Gubernur` int(11) DEFAULT 0,
  `Bupati` int(11) DEFAULT 0,
  `Wakil_Bupati` int(11) DEFAULT 0,
  `Walikota` int(11) DEFAULT 0,
  `Anggota_DPRD_Prop` int(11) DEFAULT 0,
  `Anggota_DPRD_Kota/Kab` int(11) DEFAULT 0,
  `Dosen` int(11) DEFAULT 0,
  `Guru` int(11) DEFAULT 0,
  `Pilot` int(11) DEFAULT 0,
  `Pengacara` int(11) DEFAULT 0,
  `Notaris` int(11) DEFAULT 0,
  `Arsitek` int(11) DEFAULT 0,
  `Akuntan` int(11) DEFAULT 0,
  `Konsultan` int(11) DEFAULT 0,
  `Dokter` int(11) DEFAULT 0,
  `Bidan` int(11) DEFAULT 0,
  `Perawat` int(11) DEFAULT 0,
  `Apoteker` int(11) DEFAULT 0,
  `Psikiater/Psikolog` int(11) DEFAULT 0,
  `Penyiar_Televisi` int(11) DEFAULT 0,
  `Penyiar_Radio` int(11) DEFAULT 0,
  `Pelaut` int(11) DEFAULT 0,
  `Peneliti` int(11) DEFAULT 0,
  `Sopir` int(11) DEFAULT 0,
  `Pialang` int(11) DEFAULT 0,
  `Paranormal` int(11) DEFAULT 0,
  `Pedagang` int(11) DEFAULT 0,
  `Perangkat_Desa` int(11) DEFAULT 0,
  `Kepala_Desa` int(11) DEFAULT 0,
  `Biarawan/Biarawati` int(11) DEFAULT 0,
  `Wiraswasta` int(11) DEFAULT 0,
  `Anggota_Lembaga_Tinggi_Lain` int(11) DEFAULT 0,
  `Artis` int(11) DEFAULT 0,
  `Cheff` int(11) DEFAULT 0,
  `Manager` int(11) DEFAULT 0,
  `Tenaga_Tata_Usaha` int(11) DEFAULT 0,
  `Operator` int(11) DEFAULT 0,
  `Pekerjaan_Pengelolah_Kerajinan` int(11) DEFAULT 0,
  `Teknisi` int(11) DEFAULT 0,
  `Asisten_Ahli` int(11) DEFAULT 0,
  `Pekerjaan_Lainnya` int(11) DEFAULT 0,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pekerjaan_2023`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pekerjaan_2023` WRITE;
/*!40000 ALTER TABLE `pekerjaan_2023` DISABLE KEYS */;
INSERT INTO `pekerjaan_2023` VALUES
('1571',12,'KOTA JAMBI',124637,128151,154198,7643,1509,3660,2139,4512,67,200,49,142,370,68055,2586,8030,41181,1439,89,31,383,84,112,605,455,17,244,576,18,94,15,101,822,99,9,4,9,1,30,80,9,141,76,28,1,1,0,0,0,0,0,0,0,0,0,0,0,12,15,1395,5557,2,182,80,40,17,168,1054,800,1390,169,16,4,8,377,18,4323,6,0,8399,1,1,9,39785,8,0,0,0,0,1,0,2,0,1),
('157101',1,'Telanaipura',10870,9799,14054,1048,195,261,149,391,12,27,6,19,32,4959,296,991,2739,155,20,1,31,8,4,51,42,0,27,43,0,9,2,9,60,7,2,1,0,0,4,5,0,22,12,1,0,0,0,0,0,0,0,0,0,0,0,0,0,4,3,283,652,0,22,16,2,3,25,197,72,163,20,2,0,2,22,2,266,0,0,672,0,0,0,3508,0,0,0,0,0,0,0,0,0,0),
('157102',2,'Jambi Selatan',11345,11840,13680,807,67,517,235,179,3,5,2,11,21,7240,249,672,2924,50,2,2,35,6,8,44,30,4,16,60,2,9,0,12,54,12,2,0,0,0,3,4,4,14,6,2,0,0,0,0,0,0,0,0,0,0,0,0,0,1,4,92,512,0,17,8,6,5,19,94,74,107,22,2,1,0,25,1,324,0,0,694,0,0,0,4277,1,0,0,0,0,0,0,0,0,0),
('157103',3,'Jambi Timur',12677,15192,15344,417,201,252,233,244,4,13,4,9,34,8586,110,480,5622,80,4,5,71,9,13,56,38,0,29,45,5,6,0,12,69,8,1,0,0,0,3,10,5,6,6,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,34,291,0,14,8,3,2,7,56,56,126,7,0,0,0,62,1,317,0,0,1157,0,0,0,3680,2,0,0,0,0,0,0,0,0,0),
('157104',4,'Pasar Jambi',2057,2528,2518,52,46,34,122,19,0,1,0,1,4,1241,10,78,716,8,1,0,7,1,0,2,1,0,0,14,1,3,0,3,13,4,0,1,1,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,16,35,0,1,2,0,0,4,15,11,11,2,1,1,0,3,0,40,2,0,414,0,0,6,957,0,0,0,0,0,0,0,0,0,0),
('157105',5,'Pelayangan',3005,3181,3230,44,4,10,58,245,2,19,1,1,9,842,6,208,1368,90,13,0,1,2,1,10,19,1,0,11,0,5,0,2,8,2,0,0,0,0,1,0,0,4,14,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,9,175,0,1,0,0,0,1,3,7,18,0,0,0,0,78,0,23,0,0,170,0,0,0,502,0,0,0,0,0,0,0,0,0,0),
('157106',6,'Danau Teluk',2817,3028,3200,119,4,13,14,349,10,50,1,1,21,978,13,362,837,86,17,1,2,2,1,3,40,0,2,10,1,6,1,2,11,1,0,0,0,0,0,0,0,0,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,19,175,0,2,0,0,0,1,8,9,20,1,0,0,0,6,0,50,0,0,181,0,0,0,573,0,0,0,0,0,0,0,0,0,0),
('157107',7,'Kota Baru',18338,17367,21123,1210,193,557,317,563,9,12,13,30,56,9219,522,1197,5844,190,4,7,39,7,25,113,61,0,55,68,0,14,2,16,172,14,1,1,1,0,5,22,0,21,9,4,0,0,0,0,0,0,0,0,0,0,0,0,0,1,2,163,824,0,23,5,4,4,27,150,144,214,27,2,0,0,35,5,831,0,0,844,0,0,0,5601,1,0,0,0,0,0,0,1,0,0),
('157108',8,'Jelutung',11439,12924,14189,742,119,240,131,210,9,8,4,9,35,7126,189,585,3999,61,1,3,52,10,12,53,52,1,23,80,2,9,3,10,97,9,0,1,2,0,1,8,0,15,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,0,94,417,0,11,11,2,1,9,102,56,90,15,2,0,1,26,2,361,0,0,1036,0,0,3,4037,1,0,0,0,0,0,0,0,0,0),
('157109',9,'Alam Barajo',22296,20026,28734,1609,300,687,395,975,6,20,7,42,87,11000,679,1785,5399,324,4,3,42,18,26,144,93,7,51,110,1,10,2,7,164,19,1,0,2,1,6,15,0,32,10,6,1,0,0,0,0,0,0,0,0,0,0,0,0,3,2,470,1184,0,53,18,15,0,52,258,176,313,45,4,2,3,44,2,883,1,0,1302,1,1,0,7620,2,0,0,0,0,0,0,1,0,1),
('157110',10,'Danau Sipin',8283,8839,10332,556,157,123,186,188,2,30,2,7,21,3752,145,553,3941,42,19,4,48,5,11,58,25,4,6,47,0,10,1,10,43,7,1,0,1,0,3,1,0,11,5,5,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,109,279,2,13,6,5,0,12,79,51,74,6,1,0,1,22,0,212,0,0,847,0,0,0,2317,0,0,0,0,0,1,0,0,0,0),
('157111',11,'Paal Merah',21510,23427,27794,1039,223,966,299,1149,10,15,9,12,50,13112,367,1119,7792,353,4,5,55,16,11,71,54,0,35,88,6,13,4,18,131,16,1,0,2,0,4,15,0,15,7,5,0,1,0,0,0,0,0,0,0,0,0,0,0,1,2,106,1013,0,25,6,3,2,11,92,144,254,24,2,0,1,54,5,1016,3,0,1082,0,0,0,6713,1,0,0,0,0,0,0,0,0,0);
/*!40000 ALTER TABLE `pekerjaan_2023` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pekerjaan_2024`
--

DROP TABLE IF EXISTS `pekerjaan_2024`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pekerjaan_2024` (
  `kode` varchar(6) NOT NULL,
  `No` int(4) DEFAULT NULL,
  `Wilayah` varchar(24) DEFAULT NULL,
  `Tidak/Belum_Bekerja` int(11) DEFAULT 0,
  `Pengurus_Rumah_Tangga` int(11) DEFAULT 0,
  `Pelajar/Mahasiswa` int(11) DEFAULT 0,
  `Pensiunan` int(11) DEFAULT 0,
  `Tentara_Nasional_Indonesia` int(11) DEFAULT 0,
  `Kepolisian_RI_(POLRI)` int(11) DEFAULT 0,
  `Perdagangan` int(11) DEFAULT 0,
  `Petani/Perkebunan` int(11) DEFAULT 0,
  `Peternak` int(11) DEFAULT 0,
  `Nelayan/Perikanan` int(11) DEFAULT 0,
  `Industri` int(11) DEFAULT 0,
  `Konstruksi` int(11) DEFAULT 0,
  `Transportasi` int(11) DEFAULT 0,
  `Karyawan_Swasta` int(11) DEFAULT 0,
  `Karyawan_BUMN` int(11) DEFAULT 0,
  `Karyawan_Honorer` int(11) DEFAULT 0,
  `Buruh_Harian_Lepas` int(11) DEFAULT 0,
  `Buruh_Tani/Perkebunan` int(11) DEFAULT 0,
  `Buruh_Nelayan/Perikanan` int(11) DEFAULT 0,
  `Buruh_Peternakan` int(11) DEFAULT 0,
  `Pembantu_Rumah_Tangga` int(11) DEFAULT 0,
  `Tukang_Cukur` int(11) DEFAULT 0,
  `Tukang_Listrik` int(11) DEFAULT 0,
  `Tukang_Batu` int(11) DEFAULT 0,
  `Tukang_Kayu` int(11) DEFAULT 0,
  `Tukang_Sol_Sepatu` int(11) DEFAULT 0,
  `Tukang_Las/Pandai_Besi` int(11) DEFAULT 0,
  `Tukang_Jahit` int(11) DEFAULT 0,
  `Tukang_Gigi` int(11) DEFAULT 0,
  `Penata_Rias` int(11) DEFAULT 0,
  `Penata_Busana` int(11) DEFAULT 0,
  `Penata_Rambut` int(11) DEFAULT 0,
  `Mekanik` int(11) DEFAULT 0,
  `Seniman` int(11) DEFAULT 0,
  `Tabib` int(11) DEFAULT 0,
  `Paraji` int(11) DEFAULT 0,
  `Perancang_Busana` int(11) DEFAULT 0,
  `Penterjemah` int(11) DEFAULT 0,
  `Imam_Masjid` int(11) DEFAULT 0,
  `Pendeta` int(11) DEFAULT 0,
  `Pastor` int(11) DEFAULT 0,
  `Wartawan` int(11) DEFAULT 0,
  `Ustad/Mubalig` int(11) DEFAULT 0,
  `Juru_Masak` int(11) DEFAULT 0,
  `Anggota_DPR_RI` int(11) DEFAULT 0,
  `Anggota_DPD_RI` int(11) DEFAULT 0,
  `Anggota_BPK` int(11) DEFAULT 0,
  `Presiden` int(11) DEFAULT 0,
  `Wakil_Presiden` int(11) DEFAULT 0,
  `Anggota_Mahkamah_Konstitusi` int(11) DEFAULT 0,
  `Anggota_Kabinet_Kementerian` int(11) DEFAULT 0,
  `Duta_Besar` int(11) DEFAULT 0,
  `Gubernur` int(11) DEFAULT 0,
  `Wakil_Gubernur` int(11) DEFAULT 0,
  `Bupati` int(11) DEFAULT 0,
  `Wakil_Bupati` int(11) DEFAULT 0,
  `Walikota` int(11) DEFAULT 0,
  `Anggota_DPRD_Prop` int(11) DEFAULT 0,
  `Anggota_DPRD_Kota/Kab` int(11) DEFAULT 0,
  `Dosen` int(11) DEFAULT 0,
  `Guru` int(11) DEFAULT 0,
  `Pilot` int(11) DEFAULT 0,
  `Pengacara` int(11) DEFAULT 0,
  `Notaris` int(11) DEFAULT 0,
  `Arsitek` int(11) DEFAULT 0,
  `Akuntan` int(11) DEFAULT 0,
  `Konsultan` int(11) DEFAULT 0,
  `Dokter` int(11) DEFAULT 0,
  `Bidan` int(11) DEFAULT 0,
  `Perawat` int(11) DEFAULT 0,
  `Apoteker` int(11) DEFAULT 0,
  `Psikiater/Psikolog` int(11) DEFAULT 0,
  `Penyiar_Televisi` int(11) DEFAULT 0,
  `Penyiar_Radio` int(11) DEFAULT 0,
  `Pelaut` int(11) DEFAULT 0,
  `Peneliti` int(11) DEFAULT 0,
  `Sopir` int(11) DEFAULT 0,
  `Pialang` int(11) DEFAULT 0,
  `Paranormal` int(11) DEFAULT 0,
  `Pedagang` int(11) DEFAULT 0,
  `Perangkat_Desa` int(11) DEFAULT 0,
  `Kepala_Desa` int(11) DEFAULT 0,
  `Biarawan/Biarawati` int(11) DEFAULT 0,
  `Wiraswasta` int(11) DEFAULT 0,
  `Anggota_Lembaga_Tinggi_Lain` int(11) DEFAULT 0,
  `Artis` int(11) DEFAULT 0,
  `Cheff` int(11) DEFAULT 0,
  `Manager` int(11) DEFAULT 0,
  `Tenaga_Tata_Usaha` int(11) DEFAULT 0,
  `Operator` int(11) DEFAULT 0,
  `Pekerjaan_Pengelolah_Kerajinan` int(11) DEFAULT 0,
  `Teknisi` int(11) DEFAULT 0,
  `Asisten_Ahli` int(11) DEFAULT 0,
  `Pekerjaan_Lainnya` int(11) DEFAULT 0,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pekerjaan_2024`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pekerjaan_2024` WRITE;
/*!40000 ALTER TABLE `pekerjaan_2024` DISABLE KEYS */;
INSERT INTO `pekerjaan_2024` VALUES
('1571',12,'KOTA JAMBI',124712,131022,158809,8220,1507,3737,1985,4688,62,213,46,136,336,66307,2597,8673,46605,1459,83,27,373,79,103,577,430,17,219,552,18,93,14,97,788,97,8,4,10,2,28,82,9,140,72,25,1,1,0,0,0,0,0,0,1,0,0,0,0,9,16,1423,5720,0,181,84,40,16,166,1112,809,1421,178,17,4,7,358,13,4255,6,0,8117,3,0,9,40191,10,0,0,1,0,0,0,4,0,17),
('157101',1,'Telanaipura',10855,10038,14488,1139,192,267,142,408,11,30,5,17,33,4849,299,1075,3101,155,19,1,30,8,4,51,40,0,25,41,0,9,2,9,55,7,2,1,0,1,4,4,0,20,12,1,0,0,0,0,0,0,0,0,0,0,0,0,0,3,3,281,661,0,21,16,2,2,23,208,77,162,20,3,0,2,25,1,253,0,0,646,0,0,0,3597,2,0,0,0,0,0,0,0,0,3),
('157102',2,'Jambi Selatan',11032,11978,14085,843,67,525,211,196,3,5,2,9,19,6965,253,689,3460,51,2,2,34,4,6,41,26,4,16,57,2,9,0,9,50,13,2,0,0,0,3,5,4,12,7,2,0,0,0,0,0,0,0,0,0,0,0,0,0,1,4,95,506,0,19,11,5,5,20,90,76,107,23,1,1,0,26,1,310,0,0,660,1,0,0,4271,1,0,0,0,0,0,0,0,0,0),
('157103',3,'Jambi Timur',12468,15353,15591,426,198,245,219,247,4,17,4,8,30,8189,105,512,6197,85,4,5,67,9,12,58,35,0,25,42,5,6,0,12,68,8,1,0,0,0,3,10,5,6,6,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,32,302,0,12,8,2,2,7,55,57,123,8,0,0,0,57,1,309,0,0,1103,0,0,0,3584,1,0,0,1,0,0,0,0,0,0),
('157104',4,'Pasar Jambi',1927,2499,2542,53,43,32,116,17,0,2,0,0,3,1176,11,82,788,9,0,0,6,1,0,2,1,0,0,13,1,3,0,2,13,4,0,1,1,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,13,33,0,1,2,0,0,4,15,10,14,5,1,1,0,3,0,36,2,0,383,0,0,6,922,0,0,0,0,0,0,0,0,0,0),
('157105',5,'Pelayangan',2920,3251,3374,54,6,10,52,237,1,18,1,1,7,734,7,239,1578,91,13,0,1,2,1,9,18,1,0,11,0,5,0,2,7,2,0,0,0,0,1,0,0,3,12,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,11,182,0,0,0,0,0,0,4,7,16,0,0,0,0,71,0,21,0,0,150,0,0,0,487,0,0,0,0,0,0,0,0,0,0),
('157106',6,'Danau Teluk',2739,3082,3305,115,4,18,13,350,11,50,1,1,20,900,11,399,997,86,17,0,2,1,1,3,38,0,2,10,1,5,1,2,9,1,0,0,0,0,0,0,0,1,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,17,177,0,2,0,0,0,1,6,11,23,1,0,0,0,7,0,50,0,0,169,0,0,0,569,0,0,0,0,0,0,0,0,0,0),
('157107',7,'Kota Baru',18555,17881,22057,1326,192,581,289,618,9,12,13,28,49,9181,528,1317,6614,185,3,6,38,7,22,105,58,0,45,66,0,15,2,16,168,14,1,1,1,0,4,24,0,24,8,4,0,0,0,0,0,0,0,0,0,0,0,0,0,1,2,173,850,0,26,6,5,4,29,160,149,221,30,2,0,0,35,2,820,0,0,835,0,0,0,5696,1,0,0,0,0,0,0,1,0,5),
('157108',8,'Jelutung',11221,13068,14415,783,113,245,127,211,8,10,3,10,32,6938,182,637,4397,63,1,3,51,8,12,48,51,1,20,81,2,7,3,11,86,9,0,1,2,0,0,7,0,15,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,1,93,423,0,13,12,2,1,9,105,58,92,14,3,0,1,23,2,352,0,0,1003,0,0,3,4086,2,0,0,0,0,0,0,0,0,2),
('157109',9,'Alam Barajo',22946,20962,29975,1784,320,720,367,1013,5,23,7,42,77,11058,689,1930,6401,342,4,2,41,19,24,139,88,7,49,103,1,11,1,7,164,19,1,0,2,1,6,16,0,34,9,5,1,0,0,0,0,0,0,0,1,0,0,0,0,1,3,488,1251,0,50,17,16,0,52,291,176,320,48,3,2,3,39,2,889,1,0,1289,2,0,0,7917,3,0,0,0,0,0,0,3,0,5),
('157110',10,'Danau Sipin',8232,8919,10440,580,145,126,171,206,2,32,2,6,19,3541,140,597,4316,42,16,4,47,4,11,54,24,4,6,42,0,10,1,9,40,5,1,0,1,0,3,1,0,10,4,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,113,292,0,14,6,6,0,11,80,47,77,5,1,0,1,20,0,206,0,0,791,0,0,0,2278,0,0,0,0,0,0,0,0,0,0),
('157111',11,'Paal Merah',21817,23991,28537,1117,227,968,278,1185,8,14,8,14,47,12776,372,1196,8756,350,4,4,56,16,10,67,51,0,31,86,6,13,4,18,128,15,0,0,3,0,4,15,0,14,7,5,0,1,0,0,0,0,0,0,0,0,0,0,0,1,1,107,1043,0,23,6,2,2,10,98,141,266,24,3,0,0,52,4,1009,3,0,1088,0,0,0,6784,0,0,0,0,0,0,0,0,0,2);
/*!40000 ALTER TABLE `pekerjaan_2024` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pekerjaan_2025`
--

DROP TABLE IF EXISTS `pekerjaan_2025`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pekerjaan_2025` (
  `kode` varchar(6) NOT NULL,
  `No` int(4) DEFAULT NULL,
  `Wilayah` varchar(24) DEFAULT NULL,
  `Tidak/Belum_Bekerja` int(11) DEFAULT 0,
  `Pengurus_Rumah_Tangga` int(11) DEFAULT 0,
  `Pelajar/Mahasiswa` int(11) DEFAULT 0,
  `Pensiunan` int(11) DEFAULT 0,
  `Tentara_Nasional_Indonesia` int(11) DEFAULT 0,
  `Kepolisian_RI_(POLRI)` int(11) DEFAULT 0,
  `Perdagangan` int(11) DEFAULT 0,
  `Petani/Perkebunan` int(11) DEFAULT 0,
  `Peternak` int(11) DEFAULT 0,
  `Nelayan/Perikanan` int(11) DEFAULT 0,
  `Industri` int(11) DEFAULT 0,
  `Konstruksi` int(11) DEFAULT 0,
  `Transportasi` int(11) DEFAULT 0,
  `Karyawan_Swasta` int(11) DEFAULT 0,
  `Karyawan_BUMN` int(11) DEFAULT 0,
  `Karyawan_Honorer` int(11) DEFAULT 0,
  `Buruh_Harian_Lepas` int(11) DEFAULT 0,
  `Buruh_Tani/Perkebunan` int(11) DEFAULT 0,
  `Buruh_Nelayan/Perikanan` int(11) DEFAULT 0,
  `Buruh_Peternakan` int(11) DEFAULT 0,
  `Pembantu_Rumah_Tangga` int(11) DEFAULT 0,
  `Tukang_Cukur` int(11) DEFAULT 0,
  `Tukang_Listrik` int(11) DEFAULT 0,
  `Tukang_Batu` int(11) DEFAULT 0,
  `Tukang_Kayu` int(11) DEFAULT 0,
  `Tukang_Sol_Sepatu` int(11) DEFAULT 0,
  `Tukang_Las/Pandai_Besi` int(11) DEFAULT 0,
  `Tukang_Jahit` int(11) DEFAULT 0,
  `Tukang_Gigi` int(11) DEFAULT 0,
  `Penata_Rias` int(11) DEFAULT 0,
  `Penata_Busana` int(11) DEFAULT 0,
  `Penata_Rambut` int(11) DEFAULT 0,
  `Mekanik` int(11) DEFAULT 0,
  `Seniman` int(11) DEFAULT 0,
  `Tabib` int(11) DEFAULT 0,
  `Paraji` int(11) DEFAULT 0,
  `Perancang_Busana` int(11) DEFAULT 0,
  `Penterjemah` int(11) DEFAULT 0,
  `Imam_Masjid` int(11) DEFAULT 0,
  `Pendeta` int(11) DEFAULT 0,
  `Pastor` int(11) DEFAULT 0,
  `Wartawan` int(11) DEFAULT 0,
  `Ustad/Mubalig` int(11) DEFAULT 0,
  `Juru_Masak` int(11) DEFAULT 0,
  `Anggota_DPR_RI` int(11) DEFAULT 0,
  `Anggota_DPD_RI` int(11) DEFAULT 0,
  `Anggota_BPK` int(11) DEFAULT 0,
  `Presiden` int(11) DEFAULT 0,
  `Wakil_Presiden` int(11) DEFAULT 0,
  `Anggota_Mahkamah_Konstitusi` int(11) DEFAULT 0,
  `Anggota_Kabinet_Kementerian` int(11) DEFAULT 0,
  `Duta_Besar` int(11) DEFAULT 0,
  `Gubernur` int(11) DEFAULT 0,
  `Wakil_Gubernur` int(11) DEFAULT 0,
  `Bupati` int(11) DEFAULT 0,
  `Wakil_Bupati` int(11) DEFAULT 0,
  `Walikota` int(11) DEFAULT 0,
  `Anggota_DPRD_Prop` int(11) DEFAULT 0,
  `Anggota_DPRD_Kota/Kab` int(11) DEFAULT 0,
  `Dosen` int(11) DEFAULT 0,
  `Guru` int(11) DEFAULT 0,
  `Pilot` int(11) DEFAULT 0,
  `Pengacara` int(11) DEFAULT 0,
  `Notaris` int(11) DEFAULT 0,
  `Arsitek` int(11) DEFAULT 0,
  `Akuntan` int(11) DEFAULT 0,
  `Konsultan` int(11) DEFAULT 0,
  `Dokter` int(11) DEFAULT 0,
  `Bidan` int(11) DEFAULT 0,
  `Perawat` int(11) DEFAULT 0,
  `Apoteker` int(11) DEFAULT 0,
  `Psikiater/Psikolog` int(11) DEFAULT 0,
  `Penyiar_Televisi` int(11) DEFAULT 0,
  `Penyiar_Radio` int(11) DEFAULT 0,
  `Pelaut` int(11) DEFAULT 0,
  `Peneliti` int(11) DEFAULT 0,
  `Sopir` int(11) DEFAULT 0,
  `Pialang` int(11) DEFAULT 0,
  `Paranormal` int(11) DEFAULT 0,
  `Pedagang` int(11) DEFAULT 0,
  `Perangkat_Desa` int(11) DEFAULT 0,
  `Kepala_Desa` int(11) DEFAULT 0,
  `Biarawan/Biarawati` int(11) DEFAULT 0,
  `Wiraswasta` int(11) DEFAULT 0,
  `Anggota_Lembaga_Tinggi_Lain` int(11) DEFAULT 0,
  `Artis` int(11) DEFAULT 0,
  `Cheff` int(11) DEFAULT 0,
  `Manager` int(11) DEFAULT 0,
  `Tenaga_Tata_Usaha` int(11) DEFAULT 0,
  `Operator` int(11) DEFAULT 0,
  `Pekerjaan_Pengelolah_Kerajinan` int(11) DEFAULT 0,
  `Teknisi` int(11) DEFAULT 0,
  `Asisten_Ahli` int(11) DEFAULT 0,
  `Pekerjaan_Lainnya` int(11) DEFAULT 0,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pekerjaan_2025`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pekerjaan_2025` WRITE;
/*!40000 ALTER TABLE `pekerjaan_2025` DISABLE KEYS */;
INSERT INTO `pekerjaan_2025` VALUES
('1571',12,'KOTA JAMBI',126495,133645,161228,8565,1538,3803,1843,4663,58,208,43,126,309,64564,2577,8954,52096,1447,84,26,368,70,94,554,407,18,209,553,17,85,14,93,755,101,9,4,9,2,27,86,9,134,67,26,1,0,0,0,0,0,0,0,1,0,1,0,0,9,15,1485,5896,0,188,100,43,15,159,1150,831,1452,183,19,4,7,347,15,4153,5,1,7808,3,0,9,39618,7,0,0,1,0,2,0,6,0,46),
('157101',1,'Telanaipura',10937,10168,14608,1188,197,266,134,393,9,29,5,16,29,4752,299,1097,3435,154,19,1,28,8,4,49,38,0,22,42,0,8,2,8,48,9,2,1,0,1,4,4,0,19,12,2,0,0,0,0,0,0,0,0,0,0,0,0,0,3,2,288,670,0,22,18,3,2,23,205,75,167,23,4,0,2,25,1,252,0,0,633,0,0,0,3525,2,0,0,0,0,0,0,0,0,9),
('157102',2,'Jambi Selatan',10976,12128,14234,884,68,531,195,199,3,5,2,9,18,6641,241,692,4110,48,2,2,33,4,6,39,24,4,15,56,1,8,0,9,48,12,2,0,0,0,3,5,4,11,7,2,0,0,0,0,0,0,0,0,0,0,0,0,0,1,4,91,520,0,21,10,6,5,19,95,75,109,22,1,1,0,26,1,300,0,0,632,2,0,0,4103,1,0,0,0,0,1,0,0,0,0),
('157103',3,'Jambi Timur',12398,15526,15654,430,204,253,207,228,4,14,4,6,28,7896,103,533,6778,74,4,5,63,8,12,57,34,1,24,43,5,6,0,13,59,9,1,0,0,0,3,11,5,5,6,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,34,303,0,11,9,2,2,7,63,58,118,8,0,0,0,56,1,299,0,0,1071,0,0,0,3505,1,0,0,1,0,0,0,1,0,0),
('157104',4,'Pasar Jambi',1874,2478,2524,58,43,33,109,15,0,2,1,0,3,1104,10,88,878,8,0,0,6,1,0,2,1,0,0,12,1,3,0,2,13,4,0,1,1,0,0,0,0,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,1,13,33,0,1,2,0,0,3,15,11,13,5,1,1,0,3,0,39,1,0,358,0,0,6,885,0,0,0,0,0,0,0,0,0,0),
('157105',5,'Pelayangan',2917,3294,3434,55,6,9,45,227,1,17,1,1,6,676,7,237,1727,88,13,0,1,1,0,9,14,1,0,10,0,5,0,3,6,2,0,0,0,0,1,0,0,3,11,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,11,187,0,0,0,0,0,0,3,8,18,0,0,0,0,62,0,21,0,0,133,0,0,0,454,0,0,0,0,0,0,0,0,0,0),
('157106',6,'Danau Teluk',2731,3148,3401,126,5,18,11,345,10,50,1,1,18,840,11,418,1148,86,17,0,1,1,1,3,35,0,3,9,1,4,1,2,8,2,0,0,0,0,0,0,0,1,1,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,18,182,0,2,0,0,0,1,7,11,23,1,0,0,0,8,0,48,0,0,153,0,0,0,534,0,0,0,0,0,0,0,0,0,1),
('157107',7,'Kota Baru',18985,18312,22638,1368,196,611,278,637,9,9,12,27,46,9114,519,1400,7242,193,4,6,40,7,22,101,59,0,42,66,0,15,2,16,168,14,1,1,1,0,3,26,0,24,7,4,0,0,0,0,0,0,0,0,0,0,0,0,0,1,3,178,877,0,27,9,7,3,27,159,149,229,30,2,0,0,32,2,816,0,0,841,0,0,0,5717,0,0,0,0,0,0,0,1,0,14),
('157108',8,'Jelutung',11212,13182,14533,819,119,253,116,210,8,9,3,8,30,6662,181,637,4885,63,1,2,49,8,12,45,48,1,18,80,2,5,3,10,84,8,0,1,2,0,0,7,0,16,3,0,0,0,0,0,0,0,0,0,0,0,0,0,0,2,1,97,414,0,11,14,2,1,9,116,61,98,16,3,0,1,21,2,326,0,0,961,0,0,3,4000,1,0,0,0,0,0,0,0,0,3),
('157109',9,'Alam Barajo',23827,21736,30661,1906,329,734,339,1017,5,27,6,39,66,11108,694,2048,7296,340,4,2,41,17,19,132,85,7,48,108,1,12,2,7,156,20,1,0,2,1,6,18,0,32,9,5,1,0,0,0,0,0,0,0,1,0,1,0,0,1,3,518,1304,0,55,23,15,0,53,311,195,332,49,4,2,3,40,3,879,1,0,1237,1,0,0,8042,2,0,0,0,0,0,0,4,0,13),
('157110',10,'Danau Sipin',8256,9027,10557,588,145,125,152,213,0,30,2,5,19,3322,138,597,4833,38,16,4,46,4,11,53,23,4,7,42,0,8,0,5,37,6,1,0,1,0,3,0,0,10,4,4,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,113,304,0,14,8,6,0,9,81,44,79,4,1,0,1,20,0,189,0,0,713,0,0,0,2124,0,0,0,0,0,0,0,0,0,1),
('157111',11,'Paal Merah',22382,24646,28984,1143,226,970,257,1179,9,16,6,14,46,12449,374,1207,9764,355,4,4,60,11,7,64,46,0,30,85,6,11,4,18,128,15,1,0,2,0,4,15,0,12,7,5,0,0,0,0,0,0,0,0,0,0,0,0,0,1,1,124,1102,0,24,7,2,2,8,95,144,266,25,3,0,0,54,5,984,3,1,1076,0,0,0,6729,0,0,0,0,0,1,0,0,0,5);
/*!40000 ALTER TABLE `pekerjaan_2025` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pendidikan_2023`
--

DROP TABLE IF EXISTS `pendidikan_2023`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pendidikan_2023` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `tidak/belum_sekolah` int(11) NOT NULL,
  `belum_tamat` int(11) NOT NULL,
  `tamat_SD/sederajat` int(11) NOT NULL,
  `SLTP/sederajat` int(11) NOT NULL,
  `SLTA/sederajat` int(11) NOT NULL,
  `diploma1/2` int(11) NOT NULL,
  `akademi/diploma3/S_Muda` int(11) NOT NULL,
  `diploma4/strata1` int(11) NOT NULL,
  `strata2` int(11) NOT NULL,
  `strata3` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pendidikan_2023`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pendidikan_2023` WRITE;
/*!40000 ALTER TABLE `pendidikan_2023` DISABLE KEYS */;
INSERT INTO `pendidikan_2023` VALUES
('1571',12,'KOTA JAMBI',109827,68860,71841,84260,212265,5491,15636,62963,5888,479),
('157101',1,'Telanaipura',9474,5928,5516,6548,16717,591,1820,8042,1144,103),
('157102',2,'Jambi Selatan',9962,5648,5915,7490,20892,495,1499,5819,471,26),
('157103',3,'Jambi Timur',10829,7067,9719,10336,22992,363,1031,3956,207,11),
('157104',4,'Pasar Jambi',1768,1170,1426,1722,3820,72,222,895,65,9),
('157105',5,'Pelayangan',2616,1635,2295,2240,3943,85,115,652,31,3),
('157106',6,'Danau Teluk',2393,1423,1989,1927,4358,119,194,1002,56,7),
('157107',7,'Kota Baru',16455,9625,8804,10818,29893,881,2556,9710,852,47),
('157108',8,'Jelutung',10013,6883,6976,8346,20434,463,1330,5285,468,39),
('157109',9,'Alam Barajo',19850,12104,9768,12899,36581,1207,3574,15247,1748,161),
('157110',10,'Danau Sipin',7088,4764,5829,6221,13516,349,853,3765,347,46),
('157111',11,'Paal Merah',19379,12613,13604,15713,39119,866,2442,8590,499,27);
/*!40000 ALTER TABLE `pendidikan_2023` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pendidikan_2024`
--

DROP TABLE IF EXISTS `pendidikan_2024`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pendidikan_2024` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `tidak/belum_sekolah` int(11) NOT NULL,
  `belum_tamat` int(11) NOT NULL,
  `tamat_SD/sederajat` int(11) NOT NULL,
  `SLTP/sederajat` int(11) NOT NULL,
  `SLTA/sederajat` int(11) NOT NULL,
  `diploma1/2` int(11) NOT NULL,
  `akademi/diploma3/S_Muda` int(11) NOT NULL,
  `diploma4/strata1` int(11) NOT NULL,
  `strata2` int(11) NOT NULL,
  `strata3` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pendidikan_2024`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pendidikan_2024` WRITE;
/*!40000 ALTER TABLE `pendidikan_2024` DISABLE KEYS */;
INSERT INTO `pendidikan_2024` VALUES
('1571',12,'KOTA JAMBI',110241,70526,73357,86754,214511,5302,15807,66346,6278,534),
('157101',1,'Telanaipura',9477,6021,5675,6831,16844,571,1819,8386,1211,114),
('157102',2,'Jambi Selatan',9680,5834,6068,7668,20850,462,1492,6060,493,26),
('157103',3,'Jambi Timur',10686,7119,9671,10440,23062,341,1019,4121,221,11),
('157104',4,'Pasar Jambi',1642,1153,1428,1696,3781,71,213,890,71,9),
('157105',5,'Pelayangan',2560,1730,2336,2254,3994,82,116,705,33,4),
('157106',6,'Danau Teluk',2342,1474,1996,2005,4395,116,199,1046,60,7),
('157107',7,'Kota Baru',16742,9959,9065,11291,30521,879,2610,10298,929,52),
('157108',8,'Jelutung',9834,6985,7031,8478,20418,453,1327,5568,491,47),
('157109',9,'Alam Barajo',20509,12645,10244,13600,37519,1166,3660,16289,1893,182),
('157110',10,'Danau Sipin',7066,4805,5876,6223,13534,332,842,3904,347,49),
('157111',11,'Paal Merah',19703,12801,13967,16268,39593,829,2510,9079,529,33);
/*!40000 ALTER TABLE `pendidikan_2024` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `pendidikan_2025`
--

DROP TABLE IF EXISTS `pendidikan_2025`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `pendidikan_2025` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `tidak/belum_sekolah` int(11) NOT NULL,
  `belum_tamat` int(11) NOT NULL,
  `tamat_SD/sederajat` int(11) NOT NULL,
  `SLTP/sederajat` int(11) NOT NULL,
  `SLTA/sederajat` int(11) NOT NULL,
  `diploma1/2` int(11) NOT NULL,
  `akademi/diploma3/S_Muda` int(11) NOT NULL,
  `diploma4/strata1` int(11) NOT NULL,
  `strata2` int(11) NOT NULL,
  `strata3` int(11) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pendidikan_2025`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `pendidikan_2025` WRITE;
/*!40000 ALTER TABLE `pendidikan_2025` DISABLE KEYS */;
INSERT INTO `pendidikan_2025` VALUES
('1571',12,'KOTA JAMBI',112414,71912,73523,87813,216669,5216,15859,69083,6653,578),
('157101',1,'Telanaipura',9619,6121,5690,6808,16854,556,1818,8615,1254,122),
('157102',2,'Jambi Selatan',9622,5928,6092,7715,20890,455,1452,6288,520,33),
('157103',3,'Jambi Timur',10648,7163,9562,10412,23306,334,1010,4304,226,13),
('157104',4,'Pasar Jambi',1581,1161,1382,1661,3783,67,204,884,75,9),
('157105',5,'Pelayangan',2567,1779,2352,2280,3977,81,121,718,37,4),
('157106',6,'Danau Teluk',2346,1531,2011,2032,4426,111,200,1106,70,7),
('157107',7,'Kota Baru',17226,10267,9175,11583,30933,879,2654,10791,972,61),
('157108',8,'Jelutung',9852,6986,6980,8541,20437,440,1324,5757,530,47),
('157109',9,'Alam Barajo',21468,13012,10272,13930,38531,1158,3744,17093,2017,192),
('157110',10,'Danau Sipin',7144,4863,5882,6277,13558,321,815,3973,376,53),
('157111',11,'Paal Merah',20341,13101,14125,16574,39974,814,2517,9554,576,37);
/*!40000 ALTER TABLE `pendidikan_2025` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usia_2023`
--

DROP TABLE IF EXISTS `usia_2023`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usia_2023` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `0-10` int(6) NOT NULL,
  `11-20` int(6) NOT NULL,
  `21-30` int(6) NOT NULL,
  `31-40` int(6) NOT NULL,
  `41-50` int(6) NOT NULL,
  `51-60` int(6) NOT NULL,
  `61-70` int(6) NOT NULL,
  `71-80` int(6) NOT NULL,
  `81-90` int(6) NOT NULL,
  `90+` int(6) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usia_2023`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usia_2023` WRITE;
/*!40000 ALTER TABLE `usia_2023` DISABLE KEYS */;
INSERT INTO `usia_2023` VALUES
('1571',12,'KOTA JAMBI',115060,106341,102513,99019,94967,67708,36958,11938,2774,232),
('157101',1,'Telanaipura',9836,9660,9143,8326,8436,6111,3131,1002,223,15),
('157102',2,'Jambi Selatan',9918,9631,9252,8615,8940,6404,3817,1328,290,22),
('157103',3,'Jambi Timur',11144,10680,10325,9883,10020,7366,4835,1784,440,34),
('157104',4,'Pasar Jambi',1730,1733,1667,1654,1573,1337,911,424,130,10),
('157105',5,'Pelayangan',2738,2168,2085,2099,2006,1337,798,310,71,3),
('157106',6,'Danau Teluk',2457,2217,2069,1956,2066,1497,813,305,79,9),
('157107',7,'Kota Baru',17463,14708,14372,14889,12899,8801,4741,1416,325,27),
('157108',8,'Jelutung',10018,9801,9495,9050,8886,6657,4369,1550,380,31),
('157109',9,'Alam Barajo',21396,19288,19099,18340,16439,11884,5200,1231,236,26),
('157110',10,'Danau Sipin',7353,7259,6934,6487,6199,4642,2703,946,237,18),
('157111',11,'Paal Merah',21007,19196,18072,17720,17503,11672,5640,1642,363,37);
/*!40000 ALTER TABLE `usia_2023` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usia_2024`
--

DROP TABLE IF EXISTS `usia_2024`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usia_2024` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `0-10` int(6) NOT NULL,
  `11-20` int(6) NOT NULL,
  `21-30` int(6) NOT NULL,
  `31-40` int(6) NOT NULL,
  `41-50` int(6) NOT NULL,
  `51-60` int(6) NOT NULL,
  `61-70` int(6) NOT NULL,
  `71-80` int(6) NOT NULL,
  `81-90` int(6) NOT NULL,
  `90+` int(6) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usia_2024`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usia_2024` WRITE;
/*!40000 ALTER TABLE `usia_2024` DISABLE KEYS */;
INSERT INTO `usia_2024` VALUES
('1571',12,'KOTA JAMBI',114172,109355,104453,99021,96910,69863,39374,13159,3096,253),
('157101',1,'Telanaipura',9723,9894,9460,8281,8543,6368,3307,1121,235,17),
('157102',2,'Jambi Selatan',9688,9776,9315,8506,9017,6569,3985,1437,318,22),
('157103',3,'Jambi Timur',10795,10816,10404,9545,10147,7493,5032,1931,491,37),
('157104',4,'Pasar Jambi',1642,1702,1643,1593,1548,1302,917,452,144,11),
('157105',5,'Pelayangan',2714,2224,2125,2038,2050,1399,819,358,83,4),
('157106',6,'Danau Teluk',2402,2265,2092,1950,2075,1548,884,325,89,10),
('157107',7,'Kota Baru',17693,15261,14637,15246,13343,9088,5086,1589,369,34),
('157108',8,'Jelutung',9819,9932,9518,8828,9047,6762,4566,1699,430,31),
('157109',9,'Alam Barajo',21861,20204,19904,18899,16962,12400,5782,1407,257,31),
('157110',10,'Danau Sipin',7151,7317,6973,6372,6257,4745,2851,1033,263,16),
('157111',11,'Paal Merah',20684,19964,18382,17763,17921,12189,6145,1807,417,40);
/*!40000 ALTER TABLE `usia_2024` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;

--
-- Table structure for table `usia_2025`
--

DROP TABLE IF EXISTS `usia_2025`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8mb4 */;
CREATE TABLE `usia_2025` (
  `kode` varchar(6) NOT NULL,
  `no` int(4) NOT NULL,
  `wilayah` varchar(24) NOT NULL,
  `0-10` int(6) NOT NULL,
  `11-20` int(6) NOT NULL,
  `21-30` int(6) NOT NULL,
  `31-40` int(6) NOT NULL,
  `41-50` int(6) NOT NULL,
  `51-60` int(6) NOT NULL,
  `61-70` int(6) NOT NULL,
  `71-80` int(6) NOT NULL,
  `81-90` int(6) NOT NULL,
  `90+` int(6) NOT NULL,
  PRIMARY KEY (`kode`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `usia_2025`
--

SET @OLD_AUTOCOMMIT=@@AUTOCOMMIT, @@AUTOCOMMIT=0;
LOCK TABLES `usia_2025` WRITE;
/*!40000 ALTER TABLE `usia_2025` DISABLE KEYS */;
INSERT INTO `usia_2025` VALUES
('1571',12,'KOTA JAMBI',111809,111893,106464,99132,98393,72139,41633,14605,3349,303),
('157101',1,'Telanaipura',9497,9952,9561,8280,8548,6604,3495,1235,258,27),
('157102',2,'Jambi Selatan',9404,9863,9409,8436,8997,6749,4161,1612,336,28),
('157103',3,'Jambi Timur',10371,10963,10511,9340,10322,7585,5186,2124,533,43),
('157104',4,'Pasar Jambi',1537,1716,1609,1546,1510,1276,980,478,141,14),
('157105',5,'Pelayangan',2578,2316,2127,2033,2042,1460,885,380,89,6),
('157106',6,'Danau Teluk',2355,2331,2116,1939,2087,1599,956,348,101,8),
('157107',7,'Kota Baru',17501,15879,14901,15376,13823,9469,5356,1798,400,38),
('157108',8,'Jelutung',9505,9961,9675,8742,9092,6905,4635,1891,450,38),
('157109',9,'Alam Barajo',21804,20887,20673,19468,17338,12925,6387,1598,303,34),
('157110',10,'Danau Sipin',6918,7457,7048,6200,6352,4877,2973,1136,280,21),
('157111',11,'Paal Merah',20339,20568,18834,17772,18282,12690,6619,2005,458,46);
/*!40000 ALTER TABLE `usia_2025` ENABLE KEYS */;
UNLOCK TABLES;
COMMIT;
SET AUTOCOMMIT=@OLD_AUTOCOMMIT;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*M!100616 SET NOTE_VERBOSITY=@OLD_NOTE_VERBOSITY */;

-- Dump completed on 2026-12-15 20:44:16
