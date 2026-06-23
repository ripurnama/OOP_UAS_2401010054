/*
SQLyog Community v13.3.1 (64 bit)
MySQL - 10.4.32-MariaDB : Database - futsal
*********************************************************************
*/

/*!40101 SET NAMES utf8 */;

/*!40101 SET SQL_MODE=''*/;

/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;
CREATE DATABASE /*!32312 IF NOT EXISTS*/`futsal` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci */;

USE `futsal`;

/*Table structure for table `lapangan` */

DROP TABLE IF EXISTS `lapangan`;

CREATE TABLE `lapangan` (
  `KODE_LAPANGAN` varchar(10) NOT NULL,
  `NAMA` varchar(50) DEFAULT NULL,
  `JENIS` enum('Reguler','VIP','Premium') DEFAULT NULL,
  `HARGA_PER_JAM` double DEFAULT NULL,
  `KAPASITAS` int(11) DEFAULT NULL,
  PRIMARY KEY (`KODE_LAPANGAN`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `lapangan` */

insert  into `lapangan`(`KODE_LAPANGAN`,`NAMA`,`JENIS`,`HARGA_PER_JAM`,`KAPASITAS`) values 
('P01','Lapangan Premium 1','Premium',200000,14),
('R01','Lapangan Reguler 1','Reguler',100000,10),
('V01','Lapangan VIP 1','VIP',150000,12);

/*Table structure for table `pelanggan` */

DROP TABLE IF EXISTS `pelanggan`;

CREATE TABLE `pelanggan` (
  `ID_PELANGGAN` int(11) NOT NULL AUTO_INCREMENT,
  `NAMA` varchar(50) DEFAULT NULL,
  `NO_HP` varchar(20) DEFAULT NULL,
  `EMAIL` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`ID_PELANGGAN`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `pelanggan` */

insert  into `pelanggan`(`ID_PELANGGAN`,`NAMA`,`NO_HP`,`EMAIL`) values 
(1,'Lionel Messi','081234567890','messi@email.com'),
(2,'ronaldo','081298765432','ronaldo@email.com'),
(3,'Mbappe','08962548245','mbappe@email.com');

/*Table structure for table `reservasi` */

DROP TABLE IF EXISTS `reservasi`;

CREATE TABLE `reservasi` (
  `ID_RESERVASI` int(11) NOT NULL AUTO_INCREMENT,
  `KODE_LAPANGAN` varchar(10) NOT NULL,
  `ID_PELANGGAN` int(11) NOT NULL,
  `TANGGAL` date DEFAULT NULL,
  `JAM_MULAI` time DEFAULT NULL,
  `DURASI_JAM` int(11) DEFAULT NULL,
  `TOTAL_BIAYA` double DEFAULT NULL,
  PRIMARY KEY (`ID_RESERVASI`),
  KEY `FK_LAPANGAN` (`KODE_LAPANGAN`),
  KEY `FK_PELANGGAN` (`ID_PELANGGAN`),
  CONSTRAINT `FK_LAPANGAN` FOREIGN KEY (`KODE_LAPANGAN`) REFERENCES `lapangan` (`KODE_LAPANGAN`),
  CONSTRAINT `FK_PELANGGAN` FOREIGN KEY (`ID_PELANGGAN`) REFERENCES `pelanggan` (`ID_PELANGGAN`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

/*Data for the table `reservasi` */

insert  into `reservasi`(`ID_RESERVASI`,`KODE_LAPANGAN`,`ID_PELANGGAN`,`TANGGAL`,`JAM_MULAI`,`DURASI_JAM`,`TOTAL_BIAYA`) values 
(6,'P01',3,'2026-06-23','15:30:00',1,300000);

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;
