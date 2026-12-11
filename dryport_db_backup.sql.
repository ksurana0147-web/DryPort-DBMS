CREATE DATABASE  IF NOT EXISTS `dryport_db` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;
USE `dryport_db`;
-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: 127.0.0.1    Database: dryport_db
-- ------------------------------------------------------
-- Server version	8.0.46

/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!50503 SET NAMES utf8 */;
/*!40103 SET @OLD_TIME_ZONE=@@TIME_ZONE */;
/*!40103 SET TIME_ZONE='+00:00' */;
/*!40014 SET @OLD_UNIQUE_CHECKS=@@UNIQUE_CHECKS, UNIQUE_CHECKS=0 */;
/*!40014 SET @OLD_FOREIGN_KEY_CHECKS=@@FOREIGN_KEY_CHECKS, FOREIGN_KEY_CHECKS=0 */;
/*!40101 SET @OLD_SQL_MODE=@@SQL_MODE, SQL_MODE='NO_AUTO_VALUE_ON_ZERO' */;
/*!40111 SET @OLD_SQL_NOTES=@@SQL_NOTES, SQL_NOTES=0 */;

--
-- Table structure for table `booking`
--

DROP TABLE IF EXISTS `booking`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking` (
  `booking_id` int NOT NULL,
  `customer_id` int NOT NULL,
  `container_id` int NOT NULL,
  `yard_id` int NOT NULL,
  `employee_id` int NOT NULL,
  `booking_date` date NOT NULL,
  `movement_type` varchar(10) NOT NULL,
  `dwell_days` int NOT NULL,
  `status` varchar(10) NOT NULL,
  PRIMARY KEY (`booking_id`),
  KEY `fk_b_cust` (`customer_id`),
  KEY `fk_b_cont` (`container_id`),
  KEY `fk_b_yard` (`yard_id`),
  KEY `fk_b_emp` (`employee_id`),
  CONSTRAINT `fk_b_cont` FOREIGN KEY (`container_id`) REFERENCES `container` (`container_id`),
  CONSTRAINT `fk_b_cust` FOREIGN KEY (`customer_id`) REFERENCES `customer` (`customer_id`),
  CONSTRAINT `fk_b_emp` FOREIGN KEY (`employee_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `fk_b_yard` FOREIGN KEY (`yard_id`) REFERENCES `yard` (`yard_id`),
  CONSTRAINT `chk_bstat` CHECK ((`status` in (_utf8mb4'Open',_utf8mb4'Closed',_utf8mb4'Cancelled'))),
  CONSTRAINT `chk_dwell` CHECK ((`dwell_days` >= 0)),
  CONSTRAINT `chk_move` CHECK ((`movement_type` in (_utf8mb4'Import',_utf8mb4'Export')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking`
--

LOCK TABLES `booking` WRITE;
/*!40000 ALTER TABLE `booking` DISABLE KEYS */;
INSERT INTO `booking` VALUES (1,1,1,1,1,'2026-10-01','Import',5,'Closed'),(2,2,2,2,2,'2026-10-03','Export',3,'Closed'),(3,1,4,4,1,'2026-10-05','Import',7,'Closed'),(4,3,3,5,5,'2026-10-08','Import',2,'Closed'),(5,4,5,1,3,'2026-10-10','Import',4,'Open'),(6,2,2,2,2,'2026-10-12','Export',6,'Closed'),(7,5,1,3,4,'2026-10-15','Import',9,'Closed'),(8,4,4,4,1,'2026-10-18','Import',3,'Open'),(9,1,3,5,5,'2026-10-20','Import',5,'Closed'),(10,2,5,2,2,'2026-10-22','Export',1,'Cancelled');
/*!40000 ALTER TABLE `booking` ENABLE KEYS */;
UNLOCK TABLES;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
/*!50003 CREATE*/ /*!50017 DEFINER=`root`@`localhost`*/ /*!50003 TRIGGER `trg_booking_insert` AFTER INSERT ON `booking` FOR EACH ROW BEGIN
    INSERT INTO Booking_Audit (booking_id, action, logged_at)
    VALUES (NEW.booking_id, 'BOOKING CREATED', NOW());
END */;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Table structure for table `booking_audit`
--

DROP TABLE IF EXISTS `booking_audit`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_audit` (
  `audit_id` int NOT NULL AUTO_INCREMENT,
  `booking_id` int NOT NULL,
  `action` varchar(20) NOT NULL,
  `logged_at` datetime NOT NULL,
  PRIMARY KEY (`audit_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_audit`
--

LOCK TABLES `booking_audit` WRITE;
/*!40000 ALTER TABLE `booking_audit` DISABLE KEYS */;
INSERT INTO `booking_audit` VALUES (1,1,'BOOKING CREATED','2026-12-07 23:46:36'),(2,2,'BOOKING CREATED','2026-12-07 23:46:36'),(3,3,'BOOKING CREATED','2026-12-07 23:46:36'),(4,4,'BOOKING CREATED','2026-12-07 23:46:36'),(5,5,'BOOKING CREATED','2026-12-07 23:46:36'),(6,6,'BOOKING CREATED','2026-12-07 23:46:36'),(7,7,'BOOKING CREATED','2026-12-07 23:46:36'),(8,8,'BOOKING CREATED','2026-12-07 23:46:36'),(9,9,'BOOKING CREATED','2026-12-07 23:46:36'),(10,10,'BOOKING CREATED','2026-12-07 23:46:36');
/*!40000 ALTER TABLE `booking_audit` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_equipment`
--

DROP TABLE IF EXISTS `booking_equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_equipment` (
  `be_id` int NOT NULL,
  `booking_id` int NOT NULL,
  `equipment_id` int NOT NULL,
  `hours_used` decimal(5,1) NOT NULL,
  `usage_date` date NOT NULL,
  PRIMARY KEY (`be_id`),
  UNIQUE KEY `uq_book_eq` (`booking_id`,`equipment_id`),
  KEY `fk_be_eq` (`equipment_id`),
  CONSTRAINT `fk_be_book` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `fk_be_eq` FOREIGN KEY (`equipment_id`) REFERENCES `equipment` (`equipment_id`),
  CONSTRAINT `chk_be_hrs` CHECK ((`hours_used` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_equipment`
--

LOCK TABLES `booking_equipment` WRITE;
/*!40000 ALTER TABLE `booking_equipment` DISABLE KEYS */;
INSERT INTO `booking_equipment` VALUES (1,1,1,2.0,'2026-10-01'),(2,1,3,1.5,'2026-10-01'),(3,2,2,3.0,'2026-10-03'),(4,3,1,2.0,'2026-10-05'),(5,3,4,1.0,'2026-10-05'),(6,4,2,2.5,'2026-10-08'),(7,5,3,1.0,'2026-10-10'),(8,6,1,3.0,'2026-10-12'),(9,7,2,4.0,'2026-10-15'),(10,8,5,2.0,'2026-10-18'),(11,9,1,2.0,'2026-10-20'),(12,9,3,1.0,'2026-10-20');
/*!40000 ALTER TABLE `booking_equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `booking_service`
--

DROP TABLE IF EXISTS `booking_service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `booking_service` (
  `bs_id` int NOT NULL,
  `booking_id` int NOT NULL,
  `service_id` int NOT NULL,
  `quantity` int NOT NULL,
  `service_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  PRIMARY KEY (`bs_id`),
  UNIQUE KEY `uq_book_serv` (`booking_id`,`service_id`),
  KEY `fk_bs_serv` (`service_id`),
  CONSTRAINT `fk_bs_book` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `fk_bs_serv` FOREIGN KEY (`service_id`) REFERENCES `service` (`service_id`),
  CONSTRAINT `chk_amt` CHECK ((`amount` >= 0)),
  CONSTRAINT `chk_qty` CHECK ((`quantity` > 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `booking_service`
--

LOCK TABLES `booking_service` WRITE;
/*!40000 ALTER TABLE `booking_service` DISABLE KEYS */;
INSERT INTO `booking_service` VALUES (1,1,1,2,'2026-10-01',3000.00),(2,1,2,5,'2026-10-01',1500.00),(3,2,1,2,'2026-10-03',3000.00),(4,2,4,1,'2026-10-04',8000.00),(5,3,3,1,'2026-10-05',2500.00),(6,3,2,7,'2026-10-05',2100.00),(7,4,5,2,'2026-10-08',2400.00),(8,5,1,1,'2026-10-10',1500.00),(9,6,4,1,'2026-10-12',8000.00),(10,7,2,9,'2026-10-15',2700.00),(11,7,3,1,'2026-10-15',2500.00),(12,9,1,1,'2026-10-20',1500.00),(13,9,2,5,'2026-10-20',1500.00);
/*!40000 ALTER TABLE `booking_service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `container`
--

DROP TABLE IF EXISTS `container`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `container` (
  `container_id` int NOT NULL,
  `container_no` varchar(15) NOT NULL,
  `size` varchar(5) NOT NULL,
  `ctype` varchar(10) NOT NULL,
  `owner_line` varchar(40) DEFAULT NULL,
  PRIMARY KEY (`container_id`),
  UNIQUE KEY `container_no` (`container_no`),
  CONSTRAINT `chk_ctype` CHECK ((`ctype` in (_utf8mb4'Dry',_utf8mb4'Reefer',_utf8mb4'Tank'))),
  CONSTRAINT `chk_size` CHECK ((`size` in (_utf8mb4'20FT',_utf8mb4'40FT')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `container`
--

LOCK TABLES `container` WRITE;
/*!40000 ALTER TABLE `container` DISABLE KEYS */;
INSERT INTO `container` VALUES (1,'MSKU2010011','20FT','Dry','Maersk'),(2,'TGHU4020022','40FT','Dry','Hapag-Lloyd'),(3,'CRXU2010033','20FT','Reefer','CMA CGM'),(4,'MSCU4040044','40FT','Dry','MSC'),(5,'TCLU2050055','20FT','Tank','Triton');
/*!40000 ALTER TABLE `container` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `customer`
--

DROP TABLE IF EXISTS `customer`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `customer` (
  `customer_id` int NOT NULL,
  `cust_name` varchar(80) NOT NULL,
  `cust_type` varchar(20) NOT NULL,
  `gst_no` varchar(15) NOT NULL,
  `city` varchar(40) NOT NULL,
  `phone` varchar(15) DEFAULT NULL,
  `email` varchar(60) DEFAULT NULL,
  PRIMARY KEY (`customer_id`),
  UNIQUE KEY `gst_no` (`gst_no`),
  CONSTRAINT `chk_cust_type` CHECK ((`cust_type` in (_utf8mb4'Importer',_utf8mb4'Exporter',_utf8mb4'Shipping Line',_utf8mb4'CHA')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `customer`
--

LOCK TABLES `customer` WRITE;
/*!40000 ALTER TABLE `customer` DISABLE KEYS */;
INSERT INTO `customer` VALUES (1,'Maruti Logistics Pvt Ltd','Importer','24AABCM1234A1Z5','Ahmedabad','9811000001','ops@maruti-log.in'),(2,'Rajasthan Exports LLP','Exporter','08AACFR5678B1Z2','Jodhpur','9811000002','exim@rajexports.in'),(3,'Oceanic Shipping Line','Shipping Line','27AAACO9012C1Z9','Mumbai','9811000003','india@oceanic.com'),(4,'Thar Traders','Importer','08AADFT3456D1Z1','Jaipur','9811000004','accounts@thartraders.in'),(5,'Gateway CHA Services','CHA','24AAECG7890E1Z7','Kandla','9811000005','cha@gatewaycfs.in');
/*!40000 ALTER TABLE `customer` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL,
  `emp_name` varchar(60) NOT NULL,
  `designation` varchar(40) NOT NULL,
  `shift` varchar(10) DEFAULT NULL,
  `phone` varchar(15) DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  CONSTRAINT `chk_shift` CHECK ((`shift` in (_utf8mb4'Day',_utf8mb4'Night')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'Ramesh Choudhary','Yard Supervisor','Day','9812000001'),(2,'Sunita Meena','Yard Operator','Night','9812000002'),(3,'Imran Khan','Customs Clerk','Day','9812000003'),(4,'Pooja Sharma','Billing Executive','Day','9812000004'),(5,'Vikram Rathore','Crane Operator','Night','9812000005');
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `equipment`
--

DROP TABLE IF EXISTS `equipment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `equipment` (
  `equipment_id` int NOT NULL,
  `equip_name` varchar(40) NOT NULL,
  `equip_type` varchar(25) NOT NULL,
  `capacity_tons` int NOT NULL,
  `status` varchar(12) NOT NULL,
  PRIMARY KEY (`equipment_id`),
  CONSTRAINT `chk_eq_cap` CHECK ((`capacity_tons` > 0)),
  CONSTRAINT `chk_eq_stat` CHECK ((`status` in (_utf8mb4'Active',_utf8mb4'Maintenance',_utf8mb4'Retired')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `equipment`
--

LOCK TABLES `equipment` WRITE;
/*!40000 ALTER TABLE `equipment` DISABLE KEYS */;
INSERT INTO `equipment` VALUES (1,'Reach Stacker RS-01','Reach Stacker',45,'Active'),(2,'RTG Crane RTG-01','RTG Crane',40,'Active'),(3,'Forklift FL-07','Forklift',10,'Active'),(4,'Empty Handler EH-02','Empty Handler',9,'Active'),(5,'Terminal Tractor TT-05','Terminal Tractor',60,'Maintenance');
/*!40000 ALTER TABLE `equipment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `payment`
--

DROP TABLE IF EXISTS `payment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `payment` (
  `payment_id` int NOT NULL,
  `booking_id` int NOT NULL,
  `pay_date` date NOT NULL,
  `amount` decimal(10,2) NOT NULL,
  `mode` varchar(10) NOT NULL,
  `status` varchar(10) NOT NULL,
  PRIMARY KEY (`payment_id`),
  KEY `fk_p_book` (`booking_id`),
  CONSTRAINT `fk_p_book` FOREIGN KEY (`booking_id`) REFERENCES `booking` (`booking_id`),
  CONSTRAINT `chk_pamt` CHECK ((`amount` > 0)),
  CONSTRAINT `chk_pmode` CHECK ((`mode` in (_utf8mb4'NEFT',_utf8mb4'RTGS',_utf8mb4'UPI',_utf8mb4'Cheque',_utf8mb4'Cash'))),
  CONSTRAINT `chk_pstat` CHECK ((`status` in (_utf8mb4'Success',_utf8mb4'Pending',_utf8mb4'Failed')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `payment`
--

LOCK TABLES `payment` WRITE;
/*!40000 ALTER TABLE `payment` DISABLE KEYS */;
INSERT INTO `payment` VALUES (1,1,'2026-10-07',4500.00,'NEFT','Success'),(2,2,'2026-10-07',11000.00,'RTGS','Success'),(3,3,'2026-10-13',2500.00,'UPI','Success'),(4,4,'2026-10-11',2400.00,'Cash','Success'),(5,5,'2026-10-15',1500.00,'UPI','Pending'),(6,6,'2026-10-19',8000.00,'NEFT','Success'),(7,7,'2026-10-25',5200.00,'RTGS','Success'),(8,8,'2026-10-22',3000.00,'UPI','Failed'),(9,9,'2026-10-26',3000.00,'NEFT','Success'),(10,1,'2026-10-28',1500.00,'Cash','Success');
/*!40000 ALTER TABLE `payment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `service`
--

DROP TABLE IF EXISTS `service`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `service` (
  `service_id` int NOT NULL,
  `service_name` varchar(40) NOT NULL,
  `uom` varchar(20) NOT NULL,
  `unit_rate` decimal(10,2) NOT NULL,
  PRIMARY KEY (`service_id`),
  UNIQUE KEY `service_name` (`service_name`),
  CONSTRAINT `chk_rate` CHECK ((`unit_rate` >= 0))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `service`
--

LOCK TABLES `service` WRITE;
/*!40000 ALTER TABLE `service` DISABLE KEYS */;
INSERT INTO `service` VALUES (1,'Container Handling','Per Move',1500.00),(2,'Ground Storage','Per Day',300.00),(3,'Customs Examination','Per Exam',2500.00),(4,'Road Transportation','Per Trip',8000.00),(5,'Reefer Plug-in','Per Day',1200.00);
/*!40000 ALTER TABLE `service` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `v_booking_bill`
--

DROP TABLE IF EXISTS `v_booking_bill`;
/*!50001 DROP VIEW IF EXISTS `v_booking_bill`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `v_booking_bill` AS SELECT 
 1 AS `booking_id`,
 1 AS `cust_name`,
 1 AS `movement_type`,
 1 AS `status`,
 1 AS `total_billed`*/;
SET character_set_client = @saved_cs_client;

--
-- Table structure for table `yard`
--

DROP TABLE IF EXISTS `yard`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `yard` (
  `yard_id` int NOT NULL,
  `yard_name` varchar(40) NOT NULL,
  `yard_type` varchar(10) NOT NULL,
  `total_capacity` int NOT NULL,
  `available_capacity` int NOT NULL,
  PRIMARY KEY (`yard_id`),
  CONSTRAINT `chk_avail_cap` CHECK ((`available_capacity` >= 0)),
  CONSTRAINT `chk_total_cap` CHECK ((`total_capacity` > 0)),
  CONSTRAINT `chk_yard_type` CHECK ((`yard_type` in (_utf8mb4'Import',_utf8mb4'Export',_utf8mb4'Empty')))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `yard`
--

LOCK TABLES `yard` WRITE;
/*!40000 ALTER TABLE `yard` DISABLE KEYS */;
INSERT INTO `yard` VALUES (1,'Import Yard A','Import',100,60),(2,'Export Yard B','Export',80,50),(3,'Empty Yard C','Empty',120,30),(4,'Reefer Yard D','Import',40,30),(5,'Bonded Yard E','Import',60,45);
/*!40000 ALTER TABLE `yard` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Final view structure for view `v_booking_bill`
--

/*!50001 DROP VIEW IF EXISTS `v_booking_bill`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `v_booking_bill` AS select `b`.`booking_id` AS `booking_id`,`c`.`cust_name` AS `cust_name`,`b`.`movement_type` AS `movement_type`,`b`.`status` AS `status`,ifnull(sum(`bs`.`amount`),0) AS `total_billed` from ((`booking` `b` join `customer` `c` on((`b`.`customer_id` = `c`.`customer_id`))) left join `booking_service` `bs` on((`b`.`booking_id` = `bs`.`booking_id`))) group by `b`.`booking_id`,`c`.`cust_name`,`b`.`movement_type`,`b`.`status` */;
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

-- Dump completed on 2026-12-11 20:38:08
