-- MySQL dump 10.13  Distrib 8.0.46, for Win64 (x86_64)
--
-- Host: localhost    Database: database_task
-- ------------------------------------------------------
-- Server version	8.0.46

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
-- Current Database: `database_task`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `database_task` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `database_task`;

--
-- Table structure for table `analyst`
--

DROP TABLE IF EXISTS `analyst`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `analyst` (
  `analyst_id` int NOT NULL,
  `analyst_since` date DEFAULT NULL,
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`analyst_id`),
  CONSTRAINT `analyst_ibfk_1` FOREIGN KEY (`analyst_id`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analyst`
--

LOCK TABLES `analyst` WRITE;
/*!40000 ALTER TABLE `analyst` DISABLE KEYS */;
INSERT INTO `analyst` VALUES (1,'2015-03-01',1),(2,'2020-08-15',1),(3,'2022-01-10',1),(7,'2023-02-01',1),(9,'2018-05-02',1),(11,'2024-09-01',1),(16,'2021-04-01',1),(17,'2019-09-01',1);
/*!40000 ALTER TABLE `analyst` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `analyst_qualification`
--

DROP TABLE IF EXISTS `analyst_qualification`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `analyst_qualification` (
  `analyst_id` int NOT NULL,
  `test_id` int NOT NULL,
  `qualified_since` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  PRIMARY KEY (`analyst_id`,`test_id`),
  KEY `test_id` (`test_id`),
  CONSTRAINT `analyst_qualification_ibfk_1` FOREIGN KEY (`analyst_id`) REFERENCES `analyst` (`analyst_id`),
  CONSTRAINT `analyst_qualification_ibfk_2` FOREIGN KEY (`test_id`) REFERENCES `test` (`test_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `analyst_qualification`
--

LOCK TABLES `analyst_qualification` WRITE;
/*!40000 ALTER TABLE `analyst_qualification` DISABLE KEYS */;
INSERT INTO `analyst_qualification` VALUES (1,1,'2015-06-01',NULL),(1,3,'2016-02-01','2027-02-01'),(1,8,'2017-09-15',NULL),(2,1,'2020-10-01','2026-12-31'),(2,2,'2021-03-15',NULL),(3,4,'2022-04-01',NULL),(3,5,'2022-06-15',NULL),(3,8,'2023-01-20',NULL),(7,5,'2023-03-01','2024-03-01'),(7,6,'2023-03-01',NULL),(9,2,'2018-09-01',NULL),(9,7,'2019-04-10',NULL),(11,1,'2024-10-15',NULL),(11,6,'2025-01-10',NULL),(16,9,'2021-06-01',NULL),(16,10,'2021-06-01',NULL),(17,9,'2019-11-01',NULL),(17,10,'2019-11-01',NULL);
/*!40000 ALTER TABLE `analyst_qualification` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `client`
--

DROP TABLE IF EXISTS `client`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `client` (
  `client_id` int NOT NULL,
  `cost_center_id` int NOT NULL,
  `active` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`client_id`),
  KEY `cost_center_id` (`cost_center_id`),
  CONSTRAINT `client_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `employee` (`employee_id`),
  CONSTRAINT `client_ibfk_2` FOREIGN KEY (`cost_center_id`) REFERENCES `cost_center` (`cost_center_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `client`
--

LOCK TABLES `client` WRITE;
/*!40000 ALTER TABLE `client` DISABLE KEYS */;
INSERT INTO `client` VALUES (2,7,1),(3,4,1),(4,3,1),(5,2,1),(6,2,1),(8,1,1),(12,6,1),(13,9,1),(15,5,1),(18,6,1);
/*!40000 ALTER TABLE `client` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cost_center`
--

DROP TABLE IF EXISTS `cost_center`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cost_center` (
  `cost_center_id` int NOT NULL AUTO_INCREMENT,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) DEFAULT NULL,
  `site_department_id` int DEFAULT NULL,
  `cost_center_head` int DEFAULT NULL,
  PRIMARY KEY (`cost_center_id`),
  UNIQUE KEY `code` (`code`),
  KEY `site_department_id` (`site_department_id`),
  KEY `cost_center_head` (`cost_center_head`),
  CONSTRAINT `cost_center_ibfk_1` FOREIGN KEY (`site_department_id`) REFERENCES `site_department` (`site_department_id`),
  CONSTRAINT `cost_center_ibfk_2` FOREIGN KEY (`cost_center_head`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=10 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cost_center`
--

LOCK TABLES `cost_center` WRITE;
/*!40000 ALTER TABLE `cost_center` DISABLE KEYS */;
INSERT INTO `cost_center` VALUES (1,'CC-4100','Production Muttenz',3,5),(2,'CC-4200','Production Grenzach',5,5),(3,'CC-5100','R&D Basel',1,4),(4,'CC-6100','Quality Control Muttenz',4,1),(5,'CC-4300','Production Kaiseraugst',6,15),(6,'CC-4400','Production Schweizerhalle',8,5),(7,'CC-6200','Quality Control Basel',2,1),(8,'CC-7100','Logistics Kaiseraugst',7,14),(9,'CC-8100','Regulatory Affairs Basel',9,13);
/*!40000 ALTER TABLE `cost_center` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `department`
--

DROP TABLE IF EXISTS `department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `department` (
  `department_id` int NOT NULL AUTO_INCREMENT,
  `work_field` varchar(255) DEFAULT NULL,
  `department_head` int DEFAULT NULL,
  PRIMARY KEY (`department_id`),
  KEY `department_head` (`department_head`),
  CONSTRAINT `department_ibfk_1` FOREIGN KEY (`department_head`) REFERENCES `employee` (`employee_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `department`
--

LOCK TABLES `department` WRITE;
/*!40000 ALTER TABLE `department` DISABLE KEYS */;
INSERT INTO `department` VALUES (1,'Production',5),(2,'Quality Control',1),(3,'Research and Development',4),(4,'Logistics',14),(5,'Regulatory Affairs',13);
/*!40000 ALTER TABLE `department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `employee`
--

DROP TABLE IF EXISTS `employee`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `employee` (
  `employee_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(50) NOT NULL,
  `surname` varchar(50) NOT NULL,
  `job_title` varchar(50) DEFAULT NULL,
  `salary_level` int NOT NULL,
  `salary` int NOT NULL,
  `work_location` int DEFAULT NULL,
  PRIMARY KEY (`employee_id`),
  KEY `salary_level` (`salary_level`),
  KEY `work_location` (`work_location`),
  CONSTRAINT `employee_ibfk_1` FOREIGN KEY (`salary_level`) REFERENCES `salary` (`salary_level`),
  CONSTRAINT `employee_ibfk_2` FOREIGN KEY (`work_location`) REFERENCES `site_department` (`site_department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=19 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `employee`
--

LOCK TABLES `employee` WRITE;
/*!40000 ALTER TABLE `employee` DISABLE KEYS */;
INSERT INTO `employee` VALUES (1,'Anna','Meier','Head of Quality Control',4,10500,2),(2,'Lukas','Huber','Lab Analyst',2,5800,2),(3,'Sara','Keller','Lab Analyst',2,6100,4),(4,'Marco','Rossi','R&D Scientist',3,7200,1),(5,'Julia','Brunner','Production Manager',4,9800,5),(6,'Thomas','Müller','Production Operator',1,4650,5),(7,'Laura','Schmid','Lab Technician',2,5350,4),(8,'Daniel','Weber','Production Operator',1,4400,3),(9,'Nina','Frei','Senior Lab Analyst',3,7900,2),(10,'Stefan','Graf','Site Manager Grenzach',4,11200,5),(11,'Lea','Baumann','Lab Analyst',2,6000,10),(12,'Jan','Steiner','Production Operator',1,4800,8),(13,'Peter','Wyss','Head of Regulatory Affairs',5,13500,9),(14,'Elena','Bianchi','Logistics Coordinator',2,5600,7),(15,'David','Zimmermann','Production Supervisor',3,7600,6),(16,'Simon','Fischer','Immunology Analyst',2,6200,10),(17,'Chiara','Moretti','Senior Immunology Analyst',3,7800,10),(18,'Marie','Dubois','Production Scientist Biologics',3,7000,8);
/*!40000 ALTER TABLE `employee` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `product`
--

DROP TABLE IF EXISTS `product`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `product` (
  `product_id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(255) NOT NULL,
  `pubchem_cid` int DEFAULT NULL,
  `pubchem_sid` int DEFAULT NULL,
  PRIMARY KEY (`product_id`),
  UNIQUE KEY `pubchem_cid` (`pubchem_cid`),
  UNIQUE KEY `pubchem_sid` (`pubchem_sid`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `product`
--

LOCK TABLES `product` WRITE;
/*!40000 ALTER TABLE `product` DISABLE KEYS */;
INSERT INTO `product` VALUES (1,'Paracetamol',1983,NULL),(2,'Ibuprofen',3672,NULL),(3,'Aspirin',2244,NULL),(4,'Diclofenac',3033,NULL),(5,'Metformin',4091,NULL),(6,'Omeprazole',4594,NULL),(7,'Caffeine',2519,NULL),(8,'Amoxicillin',33613,NULL),(9,'Human Normal Immunoglobulin IV (IVIG)',NULL,490427),(10,'Human Normal Immunoglobulin (Gammaglobulin)',NULL,135305433);
/*!40000 ALTER TABLE `product` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `salary`
--

DROP TABLE IF EXISTS `salary`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `salary` (
  `salary_level` int NOT NULL,
  `max_salary` int DEFAULT NULL,
  `min_salary` int DEFAULT NULL,
  PRIMARY KEY (`salary_level`),
  CONSTRAINT `salary_chk_1` CHECK ((`min_salary` <= `max_salary`))
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `salary`
--

LOCK TABLES `salary` WRITE;
/*!40000 ALTER TABLE `salary` DISABLE KEYS */;
INSERT INTO `salary` VALUES (1,5000,4000),(2,6500,5000),(3,8500,6500),(4,12000,8500),(5,16000,12000);
/*!40000 ALTER TABLE `salary` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `sample`
--

DROP TABLE IF EXISTS `sample`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `sample` (
  `sample_id` int NOT NULL AUTO_INCREMENT,
  `current_location` int DEFAULT NULL,
  `analysis_location` int DEFAULT NULL,
  `creation_date` date DEFAULT (curdate()),
  `due_date` date GENERATED ALWAYS AS ((`creation_date` + interval 14 day)) STORED,
  `test_id` int NOT NULL,
  `client_id` int NOT NULL,
  `analyst_id` int DEFAULT NULL,
  `analysed` tinyint(1) DEFAULT '0',
  `batch_no` varchar(50) DEFAULT NULL,
  `product_id` int DEFAULT NULL,
  `result_value` float DEFAULT NULL,
  `result_date` date DEFAULT NULL,
  PRIMARY KEY (`sample_id`),
  KEY `client_id` (`client_id`),
  KEY `test_id` (`test_id`),
  KEY `analyst_id` (`analyst_id`),
  KEY `current_location` (`current_location`),
  KEY `analysis_location` (`analysis_location`),
  KEY `product_id` (`product_id`),
  CONSTRAINT `sample_ibfk_1` FOREIGN KEY (`client_id`) REFERENCES `client` (`client_id`),
  CONSTRAINT `sample_ibfk_2` FOREIGN KEY (`test_id`) REFERENCES `test` (`test_id`),
  CONSTRAINT `sample_ibfk_3` FOREIGN KEY (`analyst_id`) REFERENCES `analyst` (`analyst_id`),
  CONSTRAINT `sample_ibfk_4` FOREIGN KEY (`current_location`) REFERENCES `site_department` (`site_department_id`),
  CONSTRAINT `sample_ibfk_5` FOREIGN KEY (`analysis_location`) REFERENCES `site_department` (`site_department_id`),
  CONSTRAINT `sample_ibfk_6` FOREIGN KEY (`product_id`) REFERENCES `product` (`product_id`),
  CONSTRAINT `sample_chk_1` CHECK (((`analyst_id` is null) or (`analyst_id` <> `client_id`)))
) ENGINE=InnoDB AUTO_INCREMENT=181 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `sample`
--

LOCK TABLES `sample` WRITE;
/*!40000 ALTER TABLE `sample` DISABLE KEYS */;
INSERT INTO `sample` (`sample_id`, `current_location`, `analysis_location`, `creation_date`, `test_id`, `client_id`, `analyst_id`, `analysed`, `batch_no`, `product_id`, `result_value`, `result_date`) VALUES (1,4,4,'2026-01-24',5,6,3,1,'GR-26001',3,1.84,'2026-01-27'),(2,2,2,'2026-01-26',1,12,1,1,'SH-26001',7,99.25,'2026-02-04'),(3,2,2,'2026-02-12',3,15,1,1,'KA-26001',6,7.32,'2026-02-19'),(4,4,4,'2026-02-12',4,15,3,1,'KA-26001',6,560,'2026-02-17'),(5,2,2,'2026-02-12',8,15,1,1,'KA-26001',6,0.05,'2026-02-16'),(6,2,2,'2026-02-15',3,5,1,0,'GR-26002',3,NULL,NULL),(7,4,4,'2026-02-16',6,6,7,1,'GR-26003',3,5.98,'2026-02-23'),(8,4,4,'2026-02-17',5,12,3,1,'SH-26002',8,2.86,'2026-03-14'),(9,2,2,'2026-02-17',1,12,1,1,'SH-26002',8,99.32,'2026-03-13'),(10,2,2,'2026-02-20',3,12,1,1,'SH-26003',8,0.85,'2026-02-28'),(11,4,4,'2026-02-20',8,12,3,1,'SH-26003',8,0.212,'2026-03-11'),(12,4,4,'2026-02-23',8,8,3,1,'MU-26001',1,0.158,'2026-03-02'),(13,2,2,'2026-02-23',3,8,1,1,'MU-26001',1,1.27,'2026-03-03'),(14,2,2,'2026-02-23',7,8,9,1,'MU-26001',1,68.4,'2026-02-28'),(15,4,4,'2026-02-25',4,6,3,1,'GR-26004',4,730,'2026-03-02'),(16,4,4,'2026-02-25',8,6,3,1,'GR-26004',4,0.251,'2026-03-01'),(17,4,4,'2026-02-28',4,12,3,1,'SH-26004',7,410,'2026-03-11'),(18,4,4,'2026-03-09',4,12,3,1,'SH-26005',7,470,'2026-03-17'),(19,10,10,'2026-03-09',6,12,11,1,'SH-26005',7,4.63,'2026-03-16'),(20,2,2,'2026-03-09',3,12,1,1,'SH-26005',7,4.81,'2026-03-16'),(21,2,2,'2026-03-13',3,4,1,1,'RD-26001',2,5.97,'2026-03-22'),(22,4,4,'2026-03-13',6,4,7,1,'RD-26001',2,4.41,'2026-03-14'),(23,10,10,'2026-03-17',1,5,11,1,'GR-26005',3,98.98,'2026-03-26'),(24,2,2,'2026-03-17',3,5,1,1,'GR-26005',3,0.79,'2026-04-07'),(25,2,2,'2026-03-17',3,13,1,1,'GR-26006',3,4.69,'2026-03-30'),(26,4,4,'2026-03-17',5,13,3,1,'GR-26006',3,1.48,'2026-03-25'),(27,2,2,'2026-03-17',2,5,2,1,'GR-26007',3,231,'2026-03-26'),(28,2,2,'2026-04-04',2,3,9,1,'REF-26001',6,380,'2026-04-09'),(29,4,4,'2026-04-07',8,6,3,1,'GR-26008',4,0.35,'2026-04-29'),(30,4,4,'2026-04-07',4,12,3,1,'SH-26006',8,400,'2026-04-17'),(31,2,2,'2026-04-07',7,12,9,1,'SH-26006',8,126.9,'2026-04-16'),(32,4,4,'2026-04-08',6,13,7,1,'KA-26002',5,7.1,'2026-04-12'),(33,2,2,'2026-04-08',2,13,9,1,'KA-26002',5,170,'2026-04-16'),(34,2,2,'2026-04-18',3,3,1,0,'REF-26002',4,NULL,NULL),(35,4,4,'2026-05-01',4,5,3,1,'GR-26009',3,80,'2026-05-09'),(36,4,4,'2026-05-01',5,6,3,1,'GR-26010',3,0.67,'2026-05-05'),(37,2,2,'2026-05-14',2,5,2,1,'GR-26011',4,414,'2026-05-22'),(38,2,2,'2026-05-19',2,4,2,1,'RD-26002',6,210,'2026-05-25'),(39,2,2,'2026-05-19',7,4,9,1,'RD-26002',6,126.5,'2026-05-24'),(40,2,2,'2026-05-21',7,15,9,1,'KA-26003',5,111.8,'2026-06-09'),(41,2,2,'2026-05-22',1,8,2,1,'MU-26002',1,99.74,'2026-06-16'),(42,4,4,'2026-05-22',6,8,7,1,'MU-26002',1,4.29,'2026-06-08'),(43,4,4,'2026-06-03',5,6,3,1,'GR-26012',3,1.13,'2026-06-10'),(44,2,2,'2026-06-03',3,6,1,1,'GR-26012',3,1.87,'2026-06-14'),(45,10,10,'2026-06-03',6,6,11,1,'GR-26012',3,5.47,'2026-06-05'),(46,4,4,'2026-06-07',4,6,3,1,'GR-26013',3,410,'2026-06-16'),(47,4,4,'2026-06-07',8,6,3,1,'GR-26013',3,0.475,'2026-06-30'),(48,10,10,'2026-06-08',6,12,11,1,'SH-26007',8,4.19,'2026-06-14'),(49,2,2,'2026-06-08',7,12,9,1,'SH-26007',8,123.7,'2026-07-03'),(50,2,2,'2026-06-08',2,12,9,1,'SH-26007',8,186,'2026-06-16'),(51,2,2,'2026-06-11',3,6,1,1,'GR-26014',3,0.97,'2026-06-21'),(52,4,4,'2026-06-11',4,6,3,1,'GR-26014',3,570,'2026-06-17'),(53,2,2,'2026-06-16',2,15,2,1,'KA-26004',5,276,'2026-06-23'),(54,2,2,'2026-06-19',8,13,1,1,'GR-26015',4,0.08,'2026-06-26'),(55,2,2,'2026-06-19',1,13,2,1,'GR-26015',4,99.36,'2026-06-24'),(56,4,4,'2026-06-19',5,13,3,1,'GR-26015',4,2.8,'2026-06-22'),(57,10,10,'2026-06-24',1,4,11,1,'RD-26003',3,99.84,'2026-06-29'),(58,4,4,'2026-06-24',5,4,3,1,'RD-26003',3,0.64,'2026-06-29'),(59,2,2,'2026-06-24',7,4,9,1,'RD-26003',3,82.5,'2026-07-01'),(60,4,4,'2026-06-28',6,12,7,1,'SH-26008',7,4.36,'2026-06-30'),(61,4,4,'2026-06-30',5,12,3,1,'SH-26009',7,2.21,'2026-07-04'),(62,2,2,'2026-06-30',7,12,9,1,'SH-26009',7,23,'2026-07-08'),(63,2,2,'2026-06-30',1,12,2,1,'SH-26009',7,99.01,'2026-07-23'),(64,2,2,'2026-07-03',1,12,2,1,'SH-26010',8,99.56,'2026-07-06'),(65,4,4,'2026-07-03',4,12,3,1,'SH-26010',8,120,'2026-07-13'),(66,4,4,'2026-07-03',5,12,3,1,'SH-26010',8,2.38,'2026-07-07'),(67,2,2,'2026-07-04',3,5,1,1,'GR-26016',3,6.29,'2026-07-24'),(68,2,2,'2026-07-11',2,12,9,1,'SH-26011',8,234,'2026-07-22'),(69,4,4,'2026-07-19',5,5,3,1,'GR-26017',3,3.67,'2026-07-25'),(70,2,2,'2026-07-19',2,5,9,1,'GR-26017',3,366,'2026-08-06'),(71,2,2,'2026-07-26',7,8,9,1,'MU-26003',2,124.4,'2026-08-04'),(72,2,2,'2026-07-26',3,8,1,1,'MU-26003',2,3.17,'2026-08-05'),(73,4,4,'2026-07-27',6,15,7,1,'KA-26005',5,6.77,'2026-07-28'),(74,2,2,'2026-07-27',3,15,1,1,'KA-26005',5,5.69,'2026-08-04'),(75,4,4,'2026-08-12',8,13,3,1,'KA-26006',6,0.405,'2026-09-03'),(76,10,10,'2026-08-12',6,13,11,0,'KA-26006',6,NULL,NULL),(77,2,2,'2026-08-12',1,13,2,1,'KA-26006',6,99.84,'2026-08-17'),(78,2,2,'2026-08-18',3,5,1,0,'GR-26018',4,NULL,NULL),(79,4,4,'2026-08-23',5,6,3,1,'GR-26019',4,0.55,'2026-08-26'),(80,2,2,'2026-08-23',3,6,1,1,'GR-26019',4,2.03,'2026-09-01'),(81,2,2,'2026-08-23',1,6,2,1,'GR-26019',4,99.68,'2026-08-30'),(82,4,4,'2026-08-24',4,15,3,1,'KA-26007',5,450,'2026-09-03'),(83,4,4,'2026-08-24',8,15,3,1,'KA-26007',5,0.418,'2026-08-27'),(84,2,2,'2026-08-24',1,13,2,1,'MU-26004',1,99.6,'2026-08-30'),(85,10,10,'2026-08-24',6,13,11,1,'MU-26004',1,7.11,'2026-08-28'),(86,2,2,'2026-08-24',8,13,1,1,'MU-26004',1,0.17,'2026-09-01'),(87,10,10,'2026-08-24',6,12,11,0,'SH-26012',7,NULL,NULL),(88,4,4,'2026-08-25',6,12,7,1,'SH-26013',8,5.39,'2026-08-31'),(89,2,2,'2026-08-25',1,12,2,1,'SH-26013',8,99.51,'2026-08-28'),(90,4,4,'2026-08-28',6,15,7,1,'KA-26008',5,4.1,'2026-08-30'),(91,10,10,'2026-09-09',6,6,11,1,'GR-26020',3,6.82,'2026-09-13'),(92,2,2,'2026-09-10',3,6,1,1,'GR-26021',3,4.97,'2026-09-23'),(93,10,10,'2026-09-11',1,5,11,1,'GR-26022',4,98.72,'2026-09-16'),(94,2,2,'2026-09-15',2,8,2,1,'MU-26005',1,21,'2026-09-20'),(95,2,2,'2026-09-15',7,8,9,1,'MU-26005',1,33.4,'2026-10-10'),(96,4,4,'2026-09-15',4,8,3,1,'MU-26005',1,560,'2026-09-21'),(97,2,2,'2026-09-27',2,12,9,1,'SH-26014',7,374,'2026-10-15'),(98,4,4,'2026-10-06',8,4,3,1,'RD-26004',5,0.11,'2026-10-11'),(99,4,4,'2026-10-06',4,4,3,1,'RD-26004',5,760,'2026-10-17'),(100,2,2,'2026-10-13',3,12,1,1,'SH-26015',7,3.64,'2026-10-24'),(101,4,4,'2026-10-17',4,15,3,1,'KA-26009',6,460,'2026-10-27'),(102,4,4,'2026-10-17',5,15,3,1,'KA-26009',6,2.67,'2026-11-11'),(103,2,2,'2026-10-26',8,15,1,1,'KA-26010',5,0.414,'2026-11-16'),(104,4,4,'2026-10-26',5,15,3,1,'KA-26010',5,2.44,'2026-11-12'),(105,4,4,'2026-10-28',4,6,3,1,'GR-26023',4,570,'2026-11-02'),(106,2,2,'2026-10-28',1,6,2,1,'GR-26023',4,98.51,'2026-11-04'),(107,2,2,'2026-11-04',2,12,9,1,'SH-26016',7,77,'2026-11-10'),(108,2,2,'2026-11-04',7,12,9,1,'SH-26016',7,92.3,'2026-11-08'),(109,2,2,'2026-11-04',1,12,1,1,'SH-26016',7,99.24,'2026-11-11'),(110,2,2,'2026-11-05',2,5,9,1,'GR-26024',4,61,'2026-11-16'),(111,2,2,'2026-11-05',1,5,1,1,'GR-26024',4,98.77,'2026-11-09'),(112,4,4,'2026-11-05',4,5,3,1,'GR-26024',4,650,'2026-11-10'),(113,4,4,'2026-11-18',5,15,3,1,'KA-26011',5,3.44,'2026-11-20'),(114,2,2,'2026-11-23',3,5,1,1,'GR-26025',4,2.94,'2026-12-13'),(115,2,2,'2026-11-23',2,5,NULL,0,'GR-26025',4,NULL,NULL),(116,4,4,'2026-11-23',8,5,3,0,'GR-26025',4,NULL,NULL),(117,4,4,'2026-11-25',5,6,3,0,'GR-26026',3,NULL,NULL),(118,2,2,'2026-11-25',3,6,1,0,'GR-26026',3,NULL,NULL),(119,4,4,'2026-11-26',5,6,3,1,'GR-26027',4,2.35,'2026-12-13'),(120,2,2,'2026-11-27',7,6,9,1,'GR-26028',3,86.1,'2026-12-04'),(121,2,2,'2026-11-27',8,12,1,0,'SH-26017',8,NULL,NULL),(122,4,4,'2026-11-27',5,12,NULL,0,'SH-26017',8,NULL,NULL),(123,10,10,'2026-11-28',6,6,11,1,'GR-26029',4,7.3,'2026-12-03'),(124,4,4,'2026-11-28',5,6,NULL,0,'GR-26029',4,NULL,NULL),(125,2,2,'2026-11-28',7,6,9,1,'GR-26029',4,140,'2026-12-04'),(126,4,4,'2026-11-29',5,6,3,1,'GR-26030',4,3.8,'2026-12-13'),(127,2,2,'2026-11-29',8,6,1,1,'GR-26030',4,0.199,'2026-12-02'),(128,2,2,'2026-11-29',7,12,9,1,'SH-26018',7,51.3,'2026-12-08'),(129,4,4,'2026-11-29',4,12,3,1,'SH-26018',7,390,'2026-12-09'),(130,4,4,'2026-11-29',5,12,NULL,0,'SH-26018',7,NULL,NULL),(131,2,2,'2026-11-30',3,6,NULL,0,'GR-26031',4,NULL,NULL),(132,4,4,'2026-11-30',4,15,3,1,'KA-26012',6,200,'2026-12-11'),(133,2,2,'2026-11-30',7,8,9,1,'MU-26006',2,105.8,'2026-12-13'),(134,10,10,'2026-11-30',6,8,NULL,0,'MU-26006',2,NULL,NULL),(135,4,4,'2026-11-30',8,8,3,0,'MU-26006',2,NULL,NULL),(136,2,2,'2026-12-02',7,2,NULL,0,'REF-26003',6,NULL,NULL),(137,4,4,'2026-12-03',8,8,3,1,'MU-26007',2,0.484,'2026-12-07'),(138,2,2,'2026-12-06',7,6,9,1,'GR-26032',4,71.8,'2026-12-10'),(139,2,2,'2026-12-07',2,5,9,0,'GR-26033',3,NULL,NULL),(140,5,2,'2026-12-07',3,5,NULL,0,'GR-26033',3,NULL,NULL),(141,2,2,'2026-12-10',1,5,1,0,'GR-26034',3,NULL,NULL),(142,4,4,'2026-12-10',4,5,3,0,'GR-26034',3,NULL,NULL),(143,5,4,'2026-12-11',4,5,NULL,0,'GR-26035',4,NULL,NULL),(144,2,2,'2026-12-11',7,6,9,0,'GR-26036',4,NULL,NULL),(145,2,2,'2026-12-11',8,6,NULL,0,'GR-26036',4,NULL,NULL),(146,2,2,'2026-12-11',7,12,NULL,0,'SH-26019',8,NULL,NULL),(147,10,10,'2026-12-11',1,12,NULL,0,'SH-26019',8,NULL,NULL),(148,4,4,'2026-12-12',4,8,NULL,0,'MU-26008',1,NULL,NULL),(149,7,2,'2026-12-13',7,15,NULL,0,'KA-26013',5,NULL,NULL),(150,2,2,'2026-12-13',8,15,NULL,0,'KA-26013',5,NULL,NULL),(151,10,10,'2026-03-25',9,12,16,1,'IG-26001',10,33.4,'2026-04-01'),(152,10,10,'2026-03-25',10,12,16,1,'IG-26001',10,24.9,'2026-03-30'),(153,10,10,'2026-04-05',9,18,16,1,'IG-26002',9,8.2,'2026-04-10'),(154,10,10,'2026-04-05',10,18,16,1,'IG-26002',9,9.5,'2026-04-12'),(155,10,10,'2026-04-05',6,18,11,0,'IG-26002',9,NULL,NULL),(156,10,10,'2026-04-18',9,18,16,1,'IG-26003',9,17.9,'2026-04-23'),(157,10,10,'2026-04-18',10,18,17,1,'IG-26003',9,13.2,'2026-04-22'),(158,10,10,'2026-04-21',9,18,17,1,'IG-26004',9,5,'2026-04-23'),(159,10,10,'2026-04-21',10,18,17,1,'IG-26004',9,24.3,'2026-05-09'),(160,10,10,'2026-04-22',9,12,17,1,'IG-26005',10,11.2,'2026-04-26'),(161,10,10,'2026-04-22',10,12,17,1,'IG-26005',10,7.1,'2026-05-09'),(162,10,10,'2026-04-22',6,12,11,1,'IG-26005',10,6.97,'2026-04-26'),(163,10,10,'2026-08-09',9,12,16,1,'IG-26006',10,16.5,'2026-08-13'),(164,10,10,'2026-08-09',10,12,17,1,'IG-26006',10,14.5,'2026-08-15'),(165,10,10,'2026-08-26',9,13,16,1,'IG-26007',9,11.5,'2026-08-28'),(166,10,10,'2026-08-26',10,13,17,1,'IG-26007',9,10.9,'2026-08-29'),(167,10,10,'2026-08-28',9,18,17,1,'IG-26008',9,25.6,'2026-08-30'),(168,10,10,'2026-08-28',10,18,16,1,'IG-26008',9,15.4,'2026-08-30'),(169,10,10,'2026-08-28',6,18,11,1,'IG-26008',9,7.02,'2026-08-31'),(170,10,10,'2026-09-24',9,12,16,1,'IG-26009',10,39.8,'2026-09-28'),(171,10,10,'2026-09-24',10,12,16,1,'IG-26009',10,15.7,'2026-09-28'),(172,10,10,'2026-10-18',9,18,17,1,'IG-26010',10,9.9,'2026-10-25'),(173,10,10,'2026-10-18',10,18,17,1,'IG-26010',10,6.9,'2026-10-21'),(174,10,10,'2026-11-03',9,18,17,1,'IG-26011',10,25.3,'2026-11-07'),(175,10,10,'2026-11-03',10,18,17,1,'IG-26011',10,7.6,'2026-11-06'),(176,10,10,'2026-11-08',9,18,17,1,'IG-26012',10,11.2,'2026-11-11'),(177,10,10,'2026-11-08',10,18,16,1,'IG-26012',10,1.4,'2026-11-12'),(178,10,10,'2026-11-08',6,18,11,1,'IG-26012',10,5.93,'2026-11-13'),(179,10,10,'2026-12-02',9,18,17,0,'IG-26013',9,NULL,NULL),(180,10,10,'2026-12-02',10,18,17,1,'IG-26013',9,6.5,'2026-12-07');
/*!40000 ALTER TABLE `sample` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site`
--

DROP TABLE IF EXISTS `site`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site` (
  `site_id` int NOT NULL AUTO_INCREMENT,
  `site_name` varchar(255) DEFAULT NULL,
  `city` varchar(255) DEFAULT NULL,
  `country` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`site_id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site`
--

LOCK TABLES `site` WRITE;
/*!40000 ALTER TABLE `site` DISABLE KEYS */;
INSERT INTO `site` VALUES (1,'Basel Headquarters','Basel','Switzerland'),(2,'Muttenz Plant','Muttenz','Switzerland'),(3,'Grenzach Plant','Grenzach','Germany'),(4,'Kaiseraugst Plant','Kaiseraugst','Switzerland'),(5,'Schweizerhalle Site','Pratteln','Switzerland');
/*!40000 ALTER TABLE `site` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `site_department`
--

DROP TABLE IF EXISTS `site_department`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `site_department` (
  `site_department_id` int NOT NULL AUTO_INCREMENT,
  `site_id` int NOT NULL,
  `department_id` int NOT NULL,
  PRIMARY KEY (`site_department_id`),
  UNIQUE KEY `site_id` (`site_id`,`department_id`),
  KEY `department_id` (`department_id`),
  CONSTRAINT `site_department_ibfk_1` FOREIGN KEY (`site_id`) REFERENCES `site` (`site_id`),
  CONSTRAINT `site_department_ibfk_2` FOREIGN KEY (`department_id`) REFERENCES `department` (`department_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `site_department`
--

LOCK TABLES `site_department` WRITE;
/*!40000 ALTER TABLE `site_department` DISABLE KEYS */;
INSERT INTO `site_department` VALUES (2,1,2),(1,1,3),(9,1,5),(3,2,1),(4,2,2),(5,3,1),(6,4,1),(7,4,4),(8,5,1),(10,5,2);
/*!40000 ALTER TABLE `site_department` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `test`
--

DROP TABLE IF EXISTS `test`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `test` (
  `test_id` int NOT NULL AUTO_INCREMENT,
  `name_long` varchar(255) DEFAULT NULL,
  `duration_days` int DEFAULT NULL,
  `lloq` float DEFAULT NULL,
  `lloq_unit` varchar(50) DEFAULT NULL,
  `info_url` varchar(255) DEFAULT NULL,
  PRIMARY KEY (`test_id`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `test`
--

LOCK TABLES `test` WRITE;
/*!40000 ALTER TABLE `test` DISABLE KEYS */;
INSERT INTO `test` VALUES (1,'HPLC Purity Assay',3,0.05,'%','https://meshb.nlm.nih.gov/record/ui?ui=D002851'),(2,'Residual Solvents by GC',5,10,'ppm','https://database.ich.org/sites/default/files/ICH_Q3C-R8_Guideline_Step4_2021_0422.pdf'),(3,'Heavy Metals by ICP-MS',7,0.5,'mg/kg','https://database.ich.org/sites/default/files/Q3D-R2_Guideline_Step4_2022_0308.pdf'),(4,'Total Aerobic Microbial Count',5,10,'CFU/g','https://meshb.nlm.nih.gov/record/ui?ui=D015169'),(5,'Water Content (Karl Fischer)',2,0.1,'%','https://meshb.nlm.nih.gov/record/ui?ui=D017186'),(6,'pH Value',1,NULL,NULL,'https://meshb.nlm.nih.gov/record/ui?ui=D006863'),(7,'Particle Size Distribution',4,1,'µm','https://meshb.nlm.nih.gov/record/ui?ui=D010316'),(8,'Endotoxin Test (LAL)',3,0.005,'EU/mL','https://meshb.nlm.nih.gov/record/ui?ui=D008033'),(9,'ELISA IgA',2,0.5,'µg/mL','https://meshb.nlm.nih.gov/record/ui?ui=D007070'),(10,'ELISA IgM',2,0.5,'µg/mL','https://meshb.nlm.nih.gov/record/ui?ui=D007075');
/*!40000 ALTER TABLE `test` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-12-13 14:23:48
