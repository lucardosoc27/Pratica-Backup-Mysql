-- MySQL dump 10.13  Distrib 8.0.46, for Linux (x86_64)
--
-- Host: localhost    Database: db_techestoque
-- ------------------------------------------------------
-- Server version	8.0.46-0ubuntu0.24.04.3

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
-- Table structure for table `categorias`
--

DROP TABLE IF EXISTS `categorias`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categorias` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) COLLATE utf8mb4_unicode_ci NOT NULL,
  `descricao` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categorias`
--

LOCK TABLES `categorias` WRITE;
/*!40000 ALTER TABLE `categorias` DISABLE KEYS */;
INSERT INTO `categorias` VALUES (1,'Informática','Equipamentos e periféricos de informática'),(2,'Papelaria','Materiais de escritório e papelaria em geral'),(3,'Limpeza','Produtos de limpeza e higienização'),(4,'Móveis de Escritório','Mobiliário corporativo e de escritório'),(5,'Eletrônicos','Componentes e equipamentos eletrônicos');
/*!40000 ALTER TABLE `categorias` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `fornecedores`
--

DROP TABLE IF EXISTS `fornecedores`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `fornecedores` (
  `id_fornecedor` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `cnpj` varchar(18) COLLATE utf8mb4_unicode_ci NOT NULL,
  `telefone` varchar(20) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_fornecedor`),
  UNIQUE KEY `cnpj` (`cnpj`)
) ENGINE=InnoDB AUTO_INCREMENT=6 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `fornecedores`
--

LOCK TABLES `fornecedores` WRITE;
/*!40000 ALTER TABLE `fornecedores` DISABLE KEYS */;
INSERT INTO `fornecedores` VALUES (1,'TechDistribuidora Comércio de Informática Ltda','12.345.678/0001-90','(71) 3234-5678','contato@techdistribuidora.com.br'),(2,'Papel & Cia Suprimentos Ltda','23.456.789/0001-01','(71) 3345-6789','vendas@papelecia.com.br'),(3,'Higiene Total Distribuidora Ltda','34.567.890/0001-12','(71) 3456-7890','comercial@higienetotal.com.br'),(4,'Móveis Salvador Corporativo Ltda','45.678.901/0001-23','(71) 3567-8901','contato@moveissalvador.com.br'),(5,'Eletroparts Comércio de Componentes Ltda','56.789.012/0001-34','(71) 3678-9012','vendas@eletroparts.com.br');
/*!40000 ALTER TABLE `fornecedores` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produtos`
--

DROP TABLE IF EXISTS `produtos`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produtos` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(150) COLLATE utf8mb4_unicode_ci NOT NULL,
  `id_categoria` int NOT NULL,
  `id_fornecedor` int NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `data_cadastro` date NOT NULL,
  PRIMARY KEY (`id_produto`),
  KEY `fk_produtos_categoria` (`id_categoria`),
  KEY `fk_produtos_fornecedor` (`id_fornecedor`),
  CONSTRAINT `fk_produtos_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categorias` (`id_categoria`),
  CONSTRAINT `fk_produtos_fornecedor` FOREIGN KEY (`id_fornecedor`) REFERENCES `fornecedores` (`id_fornecedor`),
  CONSTRAINT `chk_produtos_preco` CHECK ((`preco_unitario` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=21 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produtos`
--

LOCK TABLES `produtos` WRITE;
/*!40000 ALTER TABLE `produtos` DISABLE KEYS */;
INSERT INTO `produtos` VALUES (1,'Mouse Óptico USB',1,1,35.90,'2026-01-10'),(2,'Teclado ABNT2 USB',1,1,59.90,'2026-01-10'),(3,'Monitor LED 21.5 Polegadas',1,1,699.90,'2026-01-10'),(4,'Pendrive 32GB',1,1,29.90,'2026-01-10'),(5,'Caneta Esferográfica Azul - Caixa c/50',2,2,12.50,'2026-01-12'),(6,'Papel A4 500 Folhas',2,2,24.90,'2026-01-12'),(7,'Grampeador Médio',2,2,18.90,'2026-01-12'),(8,'Pasta Suspensa Kraft',2,2,3.20,'2026-01-12'),(9,'Álcool 70% 1 Litro',3,3,9.90,'2026-01-14'),(10,'Detergente Neutro 500ml',3,3,3.50,'2026-01-14'),(11,'Pano Multiuso - Pacote c/5',3,3,7.90,'2026-01-14'),(12,'Sabão em Pó 1kg',3,3,11.90,'2026-01-14'),(13,'Cadeira Giratória Executiva',4,4,459.90,'2026-01-16'),(14,'Mesa de Escritório 120cm',4,4,389.90,'2026-01-16'),(15,'Armário de Aço 2 Portas',4,4,599.90,'2026-01-16'),(16,'Gaveteiro Volante 3 Gavetas',4,4,249.90,'2026-01-16'),(17,'Estabilizador 300VA',5,5,89.90,'2026-01-18'),(18,'No-break 700VA',5,5,349.90,'2026-01-18'),(19,'Cabo HDMI 2 Metros',5,5,22.90,'2026-01-18'),(20,'Fone de Ouvido USB',5,5,45.90,'2026-01-18');
/*!40000 ALTER TABLE `produtos` ENABLE KEYS */;
UNLOCK TABLES;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-08-18 21:02:55
