-- MariaDB dump 10.19  Distrib 10.4.32-MariaDB, for Win64 (AMD64)
--
-- Host: localhost    Database: transpobot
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
-- Table structure for table `chauffeurs`
--

DROP TABLE IF EXISTS `chauffeurs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `chauffeurs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `prenom` varchar(100) NOT NULL,
  `telephone` varchar(20) DEFAULT NULL,
  `email` varchar(150) DEFAULT NULL,
  `numero_permis` varchar(50) DEFAULT NULL,
  `date_embauche` date DEFAULT NULL,
  `statut` enum('actif','conge','suspendu') DEFAULT 'actif',
  PRIMARY KEY (`id`),
  UNIQUE KEY `numero_permis` (`numero_permis`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `chauffeurs`
--

LOCK TABLES `chauffeurs` WRITE;
/*!40000 ALTER TABLE `chauffeurs` DISABLE KEYS */;
INSERT INTO `chauffeurs` VALUES (1,'FALL','Ibrahima','771234567','ibrahima.fall@transpobot.sn','P-2019-001','2019-01-15','actif'),(2,'DIOP','Fatou','782345678','fatou.diop@transpobot.sn','P-2020-002','2020-03-01','actif'),(3,'NDIAYE','Moussa','763456789','moussa.ndiaye@transpobot.sn','P-2018-003','2018-07-20','actif'),(4,'SARR','Aminata','774567890','aminata.sarr@transpobot.sn','P-2021-004','2021-05-10','conge'),(5,'BA','Oumar','785678901','oumar.ba@transpobot.sn','P-2022-005','2022-02-14','actif');
/*!40000 ALTER TABLE `chauffeurs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `incidents`
--

DROP TABLE IF EXISTS `incidents`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `incidents` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `trajet_id` int(11) DEFAULT NULL,
  `type_incident` varchar(100) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `date_incident` datetime DEFAULT NULL,
  `gravite` enum('faible','moyen','grave') DEFAULT 'faible',
  `resolu` tinyint(1) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `trajet_id` (`trajet_id`),
  CONSTRAINT `incidents_ibfk_1` FOREIGN KEY (`trajet_id`) REFERENCES `trajets` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `incidents`
--

LOCK TABLES `incidents` WRITE;
/*!40000 ALTER TABLE `incidents` DISABLE KEYS */;
INSERT INTO `incidents` VALUES (1,1,'Panne moteur','Surchauffe moteur en route','2026-04-12 12:49:31','grave',1),(2,2,'Accident mineur','Accrochage léger au carrefour','2026-04-11 12:49:31','moyen',1),(3,3,'Panne pneu','Crevaison sur la voie rapide','2026-04-10 12:49:31','faible',1),(4,4,'Retard','Embouteillage prolongé','2026-04-09 12:49:31','faible',1),(5,7,'Panne moteur','Problème de démarrage','2026-04-08 12:49:31','moyen',0);
/*!40000 ALTER TABLE `incidents` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `lignes`
--

DROP TABLE IF EXISTS `lignes`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `lignes` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `nom` varchar(100) NOT NULL,
  `point_depart` varchar(150) NOT NULL,
  `point_arrivee` varchar(150) NOT NULL,
  `distance_km` decimal(6,2) DEFAULT NULL,
  PRIMARY KEY (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `lignes`
--

LOCK TABLES `lignes` WRITE;
/*!40000 ALTER TABLE `lignes` DISABLE KEYS */;
INSERT INTO `lignes` VALUES (1,'Ligne 1','Dakar Plateau','Guédiawaye',18.50),(2,'Ligne 2','Parcelles Assainies','Université UCAD',12.00),(3,'Ligne 3','Pikine','Aéroport AIBD',35.00);
/*!40000 ALTER TABLE `lignes` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `tarifs`
--

DROP TABLE IF EXISTS `tarifs`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `tarifs` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `ligne_id` int(11) DEFAULT NULL,
  `type_voyageur` varchar(50) DEFAULT 'normal',
  `prix` decimal(8,2) NOT NULL,
  PRIMARY KEY (`id`),
  KEY `ligne_id` (`ligne_id`),
  CONSTRAINT `tarifs_ibfk_1` FOREIGN KEY (`ligne_id`) REFERENCES `lignes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `tarifs`
--

LOCK TABLES `tarifs` WRITE;
/*!40000 ALTER TABLE `tarifs` DISABLE KEYS */;
INSERT INTO `tarifs` VALUES (1,1,'normal',300.00),(2,1,'etudiant',150.00),(3,2,'normal',200.00),(4,2,'etudiant',100.00),(5,3,'normal',500.00),(6,3,'etudiant',250.00);
/*!40000 ALTER TABLE `tarifs` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `trajets`
--

DROP TABLE IF EXISTS `trajets`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `trajets` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `vehicule_id` int(11) DEFAULT NULL,
  `chauffeur_id` int(11) DEFAULT NULL,
  `ligne_id` int(11) DEFAULT NULL,
  `date_heure_depart` datetime DEFAULT NULL,
  `date_heure_arrivee` datetime DEFAULT NULL,
  `statut` enum('planifie','en_cours','termine','annule') DEFAULT 'planifie',
  `nb_passagers` int(11) DEFAULT 0,
  PRIMARY KEY (`id`),
  KEY `vehicule_id` (`vehicule_id`),
  KEY `chauffeur_id` (`chauffeur_id`),
  KEY `ligne_id` (`ligne_id`),
  CONSTRAINT `trajets_ibfk_1` FOREIGN KEY (`vehicule_id`) REFERENCES `vehicules` (`id`),
  CONSTRAINT `trajets_ibfk_2` FOREIGN KEY (`chauffeur_id`) REFERENCES `chauffeurs` (`id`),
  CONSTRAINT `trajets_ibfk_3` FOREIGN KEY (`ligne_id`) REFERENCES `lignes` (`id`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `trajets`
--

LOCK TABLES `trajets` WRITE;
/*!40000 ALTER TABLE `trajets` DISABLE KEYS */;
INSERT INTO `trajets` VALUES (1,1,1,1,'2026-04-12 12:49:31','2026-04-12 13:49:31','termine',18),(2,2,2,2,'2026-04-11 12:49:31','2026-04-11 14:49:31','termine',12),(3,3,3,3,'2026-04-10 12:49:31','2026-04-10 14:49:31','termine',20),(4,1,1,1,'2026-04-09 12:49:31','2026-04-09 14:49:31','termine',15),(5,4,5,2,'2026-04-13 11:49:31',NULL,'en_cours',10),(6,2,2,1,'2026-04-13 14:49:31',NULL,'planifie',0),(7,1,3,3,'2026-04-08 12:49:31','2026-04-08 14:49:31','termine',22),(8,4,1,2,'2026-04-07 12:49:31','2026-04-07 14:49:31','termine',8);
/*!40000 ALTER TABLE `trajets` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `vehicules`
--

DROP TABLE IF EXISTS `vehicules`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!40101 SET character_set_client = utf8 */;
CREATE TABLE `vehicules` (
  `id` int(11) NOT NULL AUTO_INCREMENT,
  `immatriculation` varchar(20) NOT NULL,
  `marque` varchar(100) DEFAULT NULL,
  `modele` varchar(100) DEFAULT NULL,
  `capacite` int(11) DEFAULT NULL,
  `kilometrage` int(11) DEFAULT 0,
  `statut` enum('actif','maintenance','hors_service') DEFAULT 'actif',
  `date_mise_en_service` date DEFAULT NULL,
  PRIMARY KEY (`id`),
  UNIQUE KEY `immatriculation` (`immatriculation`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `vehicules`
--

LOCK TABLES `vehicules` WRITE;
/*!40000 ALTER TABLE `vehicules` DISABLE KEYS */;
INSERT INTO `vehicules` VALUES (1,'DK-1234-AB','Mercedes','Sprinter',20,45000,'actif','2021-03-15'),(2,'DK-5678-CD','Toyota','Hiace',15,62000,'actif','2020-06-01'),(3,'DK-9012-EF','Renault','Master',18,78000,'maintenance','2019-11-20'),(4,'DK-3456-GH','Ford','Transit',22,30000,'actif','2022-01-10'),(5,'DK-7890-IJ','Mercedes','Vito',12,91000,'hors_service','2018-05-05');
/*!40000 ALTER TABLE `vehicules` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-04-13 18:01:23
