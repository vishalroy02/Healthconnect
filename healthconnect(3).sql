-- MySQL dump 10.13  Distrib 8.0.44, for Win64 (x86_64)
--
-- Host: localhost    Database: healthconnect
-- ------------------------------------------------------
-- Server version	8.0.44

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
-- Table structure for table `admin`
--

DROP TABLE IF EXISTS `admin`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `admin` (
  `id` int NOT NULL AUTO_INCREMENT,
  `username` varchar(50) DEFAULT NULL,
  `password` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=2 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `admin`
--

LOCK TABLES `admin` WRITE;
/*!40000 ALTER TABLE `admin` DISABLE KEYS */;
INSERT INTO `admin` VALUES (1,'admin','admin123');
/*!40000 ALTER TABLE `admin` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `appointment`
--

DROP TABLE IF EXISTS `appointment`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `appointment` (
  `appointment_id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` int DEFAULT NULL,
  `doctor_name` varchar(100) DEFAULT NULL,
  `specialization` varchar(100) DEFAULT NULL,
  `hospital` varchar(150) DEFAULT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `health_issue` varchar(255) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  `status` varchar(20) DEFAULT 'Pending',
  PRIMARY KEY (`appointment_id`)
) ENGINE=InnoDB AUTO_INCREMENT=14 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `appointment`
--

LOCK TABLES `appointment` WRITE;
/*!40000 ALTER TABLE `appointment` DISABLE KEYS */;
INSERT INTO `appointment` VALUES (1,7,'Dr Anjali Verma','Orthology','Medanta Hospital','Trisha',20,'Female','fever','2026-03-02',2,'Rejected'),(2,1,'Dr Amit Sharma','Neurology','Apollo Hospital','Suchand Sur',22,'Male','Cough','2026-03-25',3,'Pending'),(3,5,'Dr Priya Singh','Orthology','Apollo Hospital','vishal roy',21,'Male','nerves problem','2026-03-02',4,'Confirmed'),(6,1,'Dr Amit Sharma','Neurology','Apollo Hospital','Rishav Burnwal',20,'Male','migraine','2026-03-02',5,'Rejected'),(8,10,'Dr Neha Kapoor',NULL,NULL,'wertoo',NULL,NULL,'iuytrdfvgbn','2026-03-23',5,'Pending'),(9,16,'Dr Mohit Agarwal','Physician','Max Hospital','Asha Burnwal',39,'Female','shoulder pain','2026-03-23',NULL,'Rejected'),(10,4,'Dr Vikram Mehta','Neurology','AIIMS Delhi','Arunima ',45,'Female','nerve blockage','2026-03-16',NULL,'Confirmed'),(11,10,'Dr Neha Kapoor','Cardiology','Fortis Hospital','ridhima',23,'Female','heart issue','2026-03-13',5,'Confirmed'),(12,4,'Dr Vikram Mehta','Neurology','AIIMS Delhi','Raunak Pandey',30,'Male','migraine','2026-03-18',4,'Rejected'),(13,11,'Dr Arjun Patel','Cardiology','Apollo Hospital','Sayan Sen',40,'Male','heartache','2026-03-14',4,'Confirmed');
/*!40000 ALTER TABLE `appointment` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `doctors`
--

DROP TABLE IF EXISTS `doctors`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `doctors` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  `specialization_id` int DEFAULT NULL,
  `experience` int DEFAULT NULL,
  `hospital` varchar(150) DEFAULT NULL,
  `phone` varchar(10) DEFAULT NULL,
  `image` varchar(255) DEFAULT NULL,
  `availability` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  KEY `specialization_id` (`specialization_id`),
  CONSTRAINT `doctors_ibfk_1` FOREIGN KEY (`specialization_id`) REFERENCES `specialization` (`id`) ON DELETE CASCADE
) ENGINE=InnoDB AUTO_INCREMENT=17 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `doctors`
--

LOCK TABLES `doctors` WRITE;
/*!40000 ALTER TABLE `doctors` DISABLE KEYS */;
INSERT INTO `doctors` VALUES (1,'Dr Amit Sharma',1,12,'Apollo Hospital','9876543210','https://mmchospital.in/storage/doctors/thumbs/syypUnzJhfngEyJC06Ek7XUgV4la4wN8f17GTy4N.png','Mon,Fri'),(2,'Dr Rahul Das',1,10,'Fortis Hospital','9876543211','https://www.anilbaghihospital.com/wp-content/uploads/2022/04/Tajinder-Bhalla.png','Mon,Fri'),(3,'Dr Sneha Roy',1,8,'Medanta Hospital','9876543212','https://images.apollo247.in/doctors/749f736e-5a9e-45b6-b996-02446e24632c-1706337172258.jpg','Tue,Wed'),(4,'Dr Vikram Mehta',1,15,'AIIMS Delhi','9876543213','https://nadakkavilhospital.com/wp-content/uploads/2023/12/Dr.Milen-e-aroje-ortho-700-1.jpg','Mon, Wed, Fri'),(5,'Dr Priya Singh',2,9,'Apollo Hospital','9876543220','https://www.drsoumyarathi.com/wp-content/uploads/2024/07/WhatsApp-Image-2024-07-17-at-5.36.00-PM-e1721631842753.jpeg','Sat,Sun'),(6,'Dr Karan Malhotra',2,11,'Fortis Hospital','9876543221','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTj_U_N16wqXMTljzb0D0P2HTyV35WyNkEb8Q&s','Mon,Sat'),(7,'Dr Anjali Verma',2,7,'Medanta Hospital','9876543222','https://cdn.babymemorialhospitals.com/static/images/e0b82778-506c-4d70-ab1c-6a67bc67f6ec-1765960068085.jpg','Tue, Thu, Sat'),(8,'Dr Rohit Gupta',2,13,'Max Hospital','9876543223','https://www.gleneagleshospitals.co.in/sites/default/files/2025-09/m_103146_0.png','Mon,Fri'),(9,'Dr Raj Mehta',3,15,'AIIMS Delhi','9876543230','https://mmchospital.in/storage/doctors/thumbs/syypUnzJhfngEyJC06Ek7XUgV4la4wN8f17GTy4N.png','Wed,Sun'),(10,'Dr Neha Kapoor',3,10,'Fortis Hospital','9876543231','https://promed.fra1.cdn.digitaloceanspaces.com/promed/trilife/file/1/employee/profile/publicprofile_2580.jpg','Mon,Fri'),(11,'Dr Arjun Patel',3,12,'Apollo Hospital','9876543232','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS7jyEWEqDgTaYBiETEJRdO4aQ3cFaS8ah-Hg&s','Tue,Sat'),(12,'Dr Pooja Shah',3,8,'Medanta Hospital','9876543233','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQRvY6RC8igMABmXbaG1wdeMMbtNC5Ykii1oA&s','Mon, Wed, Fri'),(13,'Dr Neha Verma',4,6,'Medanta Hospital','9876543240','https://www.asterhospitals.in/sites/default/files/2025-04/Dr%20Lakshmi%20Anusha%20new.jpg','Sat,Sun'),(14,'Dr Rakesh Kumar',4,14,'Apollo Hospital','9876543241','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTj_U_N16wqXMTljzb0D0P2HTyV35WyNkEb8Q&s','Mon,Fri'),(15,'Dr Simran Kaur',4,9,'Fortis Hospital','9876543242','https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSVLQWG2iMmwY7Sytd2KcRGXiIGo8Cfsn0YgA&s','Tue,Thu'),(16,'Dr Mohit Agarwal',4,11,'Max Hospital','9876543243','https://cribshospital.com/wp-content/uploads/2025/06/Dr.-Noor-Alam.jpg','Mon,Sat');
/*!40000 ALTER TABLE `doctors` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `patient`
--

DROP TABLE IF EXISTS `patient`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `patient` (
  `patient_id` int NOT NULL AUTO_INCREMENT,
  `doctor_id` int DEFAULT NULL,
  `doctor_name` varchar(100) DEFAULT NULL,
  `patient_name` varchar(100) DEFAULT NULL,
  `age` int DEFAULT NULL,
  `gender` varchar(20) DEFAULT NULL,
  `phone` varchar(10) DEFAULT NULL,
  `appointment_date` date DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `health_issue` varchar(255) DEFAULT NULL,
  `user_id` int DEFAULT NULL,
  PRIMARY KEY (`patient_id`)
) ENGINE=InnoDB AUTO_INCREMENT=15 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `patient`
--

LOCK TABLES `patient` WRITE;
/*!40000 ALTER TABLE `patient` DISABLE KEYS */;
INSERT INTO `patient` VALUES (1,7,'Dr Anjali Verma','Trisha',20,'Female','4436765897','2026-03-02','2026-02-26 10:31:23','fever',2),(2,1,'Dr Amit Sharma','Suchand Sur',22,'Male','1234567890','2026-03-25','2026-02-26 10:42:31','Cough',3),(3,5,'Dr Priya Singh','vishal roy',21,'Male','1234567890','2026-03-02','2026-02-26 11:08:06','nerves problem',4),(4,13,'Dr Neha Verma','neha kumari',25,'Female','1234567890','2026-02-03','2026-02-26 11:10:46','skin problem',4),(5,5,'Dr Priya Singh','Tanu Burnwal',23,'Female','8702341590','2026-03-07','2026-02-26 17:13:18','bone crack',5),(6,1,'Dr Amit Sharma','Rishav Burnwal',20,'Male','1234567891','2026-03-02','2026-02-26 17:24:46','migraine',5),(7,11,'Dr Arjun Patel','Parveen',67,'Male','1234567812','2026-03-07','2026-02-26 17:30:06','qwertyuk',5),(8,10,'Dr Neha Kapoor','wertoo',54,'Female','7765432109','2026-03-23','2026-02-26 19:51:34','iuytrdfvgbn',5),(9,11,'Dr Arjun Patel','wertyjbv',45,'Female','9876543210','2026-03-07','2026-02-26 19:58:12','sdfgh',5),(10,16,'Dr Mohit Agarwal','Asha Burnwal',39,'Female','7679954431','2026-03-23','2026-03-02 09:29:01','shoulder pain',NULL),(11,4,'Dr Vikram Mehta','Arunima ',45,'Female','9876543210','2026-03-16','2026-03-02 09:35:06','nerve blockage',NULL),(12,10,'Dr Neha Kapoor','ridhima',23,'Female','8901234567','2026-03-13','2026-03-02 09:50:21','heart issue',5),(13,4,'Dr Vikram Mehta','Raunak Pandey',30,'Male','8790345680','2026-03-18','2026-03-02 12:02:09','migraine',4),(14,11,'Dr Arjun Patel','Sayan Sen',40,'Male','9800123456','2026-03-14','2026-03-02 12:21:30','heartache',4);
/*!40000 ALTER TABLE `patient` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `specialization`
--

DROP TABLE IF EXISTS `specialization`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `specialization` (
  `id` int NOT NULL AUTO_INCREMENT,
  `name` varchar(100) NOT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `name` (`name`)
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `specialization`
--

LOCK TABLES `specialization` WRITE;
/*!40000 ALTER TABLE `specialization` DISABLE KEYS */;
INSERT INTO `specialization` VALUES (3,'Cardiology'),(1,'Neurology'),(2,'Orthology'),(4,'Physician');
/*!40000 ALTER TABLE `specialization` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `users`
--

DROP TABLE IF EXISTS `users`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `users` (
  `id` int NOT NULL AUTO_INCREMENT,
  `full_name` varchar(100) DEFAULT NULL,
  `email` varchar(100) DEFAULT NULL,
  `password` varchar(100) DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `email` (`email`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `users`
--

LOCK TABLES `users` WRITE;
/*!40000 ALTER TABLE `users` DISABLE KEYS */;
INSERT INTO `users` VALUES (1,'vishal kumar ','royv0475@gmail.com','Vishal@12345'),(2,'Trisha Dutta','trisha647@gmail.com','trisha123'),(3,'Suchand Sur','ssur@gmail.com','ssur2004'),(4,'vishu roy','royv0476@gmail.com','Vishal@12345'),(5,'Asha Burnwal','asha@gmail.com','76799');
/*!40000 ALTER TABLE `users` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-03-03 12:04:01
