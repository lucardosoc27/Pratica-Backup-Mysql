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
-- Current Database: `db_techestoque`
--

CREATE DATABASE /*!32312 IF NOT EXISTS*/ `db_techestoque` /*!40100 DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci */ /*!80016 DEFAULT ENCRYPTION='N' */;

USE `db_techestoque`;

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
-- Table structure for table `entradas`
--

DROP TABLE IF EXISTS `entradas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `entradas` (
  `id_entrada` int NOT NULL AUTO_INCREMENT,
  `id_fornecedor` int NOT NULL,
  `data_entrada` datetime NOT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_entrada`),
  KEY `fk_entradas_fornecedor` (`id_fornecedor`),
  CONSTRAINT `fk_entradas_fornecedor` FOREIGN KEY (`id_fornecedor`) REFERENCES `fornecedores` (`id_fornecedor`)
) ENGINE=InnoDB AUTO_INCREMENT=11 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `entradas`
--

LOCK TABLES `entradas` WRITE;
/*!40000 ALTER TABLE `entradas` DISABLE KEYS */;
INSERT INTO `entradas` VALUES (1,1,'2026-02-05 09:00:00','Reposição mensal de informática'),(2,2,'2026-02-10 10:30:00','Reposição de materiais de papelaria'),(3,3,'2026-02-15 08:45:00','Reposição de produtos de limpeza'),(4,4,'2026-02-20 14:00:00','Reposição de mobiliário corporativo'),(5,5,'2026-02-25 11:15:00','Reposição de componentes eletrônicos'),(6,1,'2026-03-05 09:20:00','Reforço de estoque de informática'),(7,2,'2026-03-10 10:00:00','Reforço de estoque de papelaria'),(8,3,'2026-03-15 08:30:00','Reforço de estoque de limpeza'),(9,4,'2026-03-20 13:45:00','Reforço de estoque de mobiliário'),(10,5,'2026-03-25 11:00:00','Reforço de estoque de eletrônicos');
/*!40000 ALTER TABLE `entradas` ENABLE KEYS */;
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
-- Table structure for table `itens_entrada`
--

DROP TABLE IF EXISTS `itens_entrada`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itens_entrada` (
  `id_item_entrada` int NOT NULL AUTO_INCREMENT,
  `id_entrada` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_item_entrada`),
  KEY `fk_itens_entrada_entrada` (`id_entrada`),
  KEY `fk_itens_entrada_produto` (`id_produto`),
  CONSTRAINT `fk_itens_entrada_entrada` FOREIGN KEY (`id_entrada`) REFERENCES `entradas` (`id_entrada`),
  CONSTRAINT `fk_itens_entrada_produto` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`),
  CONSTRAINT `chk_itens_entrada_preco` CHECK ((`preco_unitario` >= 0)),
  CONSTRAINT `chk_itens_entrada_qtd` CHECK ((`quantidade` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=31 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itens_entrada`
--

LOCK TABLES `itens_entrada` WRITE;
/*!40000 ALTER TABLE `itens_entrada` DISABLE KEYS */;
INSERT INTO `itens_entrada` VALUES (1,1,1,100,35.90),(2,1,2,80,59.90),(3,1,3,30,699.90),(4,1,4,150,29.90),(5,2,5,200,12.50),(6,2,6,300,24.90),(7,2,7,100,18.90),(8,2,8,500,3.20),(9,3,9,150,9.90),(10,3,10,200,3.50),(11,3,11,180,7.90),(12,3,12,120,11.90),(13,4,13,20,459.90),(14,4,14,25,389.90),(15,4,15,15,599.90),(16,4,16,18,249.90),(17,5,17,60,89.90),(18,5,18,40,349.90),(19,5,19,200,22.90),(20,5,20,90,45.90),(21,6,1,50,35.90),(22,6,2,40,59.90),(23,7,5,100,12.50),(24,7,6,150,24.90),(25,8,9,80,9.90),(26,8,10,100,3.50),(27,9,13,10,459.90),(28,9,14,12,389.90),(29,10,17,30,89.90),(30,10,18,20,349.90);
/*!40000 ALTER TABLE `itens_entrada` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `itens_saida`
--

DROP TABLE IF EXISTS `itens_saida`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `itens_saida` (
  `id_item_saida` int NOT NULL AUTO_INCREMENT,
  `id_saida` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  PRIMARY KEY (`id_item_saida`),
  KEY `fk_itens_saida_saida` (`id_saida`),
  KEY `fk_itens_saida_produto` (`id_produto`),
  CONSTRAINT `fk_itens_saida_produto` FOREIGN KEY (`id_produto`) REFERENCES `produtos` (`id_produto`),
  CONSTRAINT `fk_itens_saida_saida` FOREIGN KEY (`id_saida`) REFERENCES `saidas` (`id_saida`),
  CONSTRAINT `chk_itens_saida_preco` CHECK ((`preco_unitario` >= 0)),
  CONSTRAINT `chk_itens_saida_qtd` CHECK ((`quantidade` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=20 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `itens_saida`
--

LOCK TABLES `itens_saida` WRITE;
/*!40000 ALTER TABLE `itens_saida` DISABLE KEYS */;
INSERT INTO `itens_saida` VALUES (1,1,5,40,18.90),(2,1,6,60,34.90),(3,1,8,100,5.90),(4,2,9,50,14.90),(5,2,10,60,6.90),(6,2,11,40,12.90),(7,3,13,8,699.90),(8,3,14,10,549.90),(9,4,1,45,55.90),(10,4,2,35,89.90),(11,4,3,25,899.90),(12,5,17,40,129.90),(13,5,19,80,39.90),(14,6,6,100,34.90),(15,6,7,50,29.90),(16,7,15,8,899.90),(17,7,16,10,379.90),(18,8,18,25,499.90),(19,8,20,40,69.90);
/*!40000 ALTER TABLE `itens_saida` ENABLE KEYS */;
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

--
-- Table structure for table `saidas`
--

DROP TABLE IF EXISTS `saidas`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `saidas` (
  `id_saida` int NOT NULL AUTO_INCREMENT,
  `data_saida` datetime NOT NULL,
  `destinatario` varchar(150) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `observacao` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  PRIMARY KEY (`id_saida`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `saidas`
--

LOCK TABLES `saidas` WRITE;
/*!40000 ALTER TABLE `saidas` DISABLE KEYS */;
INSERT INTO `saidas` VALUES (1,'2026-02-12 09:30:00','Papelaria Central - Cliente Corporativo','Pedido de materiais de escritório'),(2,'2026-02-18 10:15:00','Distribuidora Limpa Bem','Pedido de produtos de limpeza'),(3,'2026-02-22 14:20:00','Escritório Salvador Ltda','Pedido de mobiliário corporativo'),(4,'2026-02-28 11:00:00','Loja de Informática Central','Pedido de equipamentos de informática'),(5,'2026-03-05 09:45:00','Comércio Eletroparts Sul','Pedido de componentes eletrônicos'),(6,'2026-03-12 10:30:00','Distribuidora Norte','Pedido de materiais de papelaria'),(7,'2026-03-18 13:15:00','Móveis & Cia Comercial','Pedido de mobiliário corporativo'),(8,'2026-03-24 15:00:00','Cliente Final - Pedido Especial','Pedido de equipamentos eletrônicos');
/*!40000 ALTER TABLE `saidas` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_posicao_estoque`
--

DROP TABLE IF EXISTS `vw_posicao_estoque`;
/*!50001 DROP VIEW IF EXISTS `vw_posicao_estoque`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_posicao_estoque` AS SELECT 
 1 AS `codigo_produto`,
 1 AS `nome_produto`,
 1 AS `categoria`,
 1 AS `total_entradas`,
 1 AS `total_saidas`,
 1 AS `saldo_atual`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping events for database 'db_techestoque'
--

--
-- Dumping routines for database 'db_techestoque'
--

--
-- Current Database: `db_techestoque`
--

USE `db_techestoque`;

--
-- Final view structure for view `vw_posicao_estoque`
--

/*!50001 DROP VIEW IF EXISTS `vw_posicao_estoque`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_posicao_estoque` AS select `p`.`id_produto` AS `codigo_produto`,`p`.`nome` AS `nome_produto`,`c`.`nome` AS `categoria`,coalesce(`e`.`total_entradas`,0) AS `total_entradas`,coalesce(`s`.`total_saidas`,0) AS `total_saidas`,(coalesce(`e`.`total_entradas`,0) - coalesce(`s`.`total_saidas`,0)) AS `saldo_atual` from (((`produtos` `p` join `categorias` `c` on((`c`.`id_categoria` = `p`.`id_categoria`))) left join (select `itens_entrada`.`id_produto` AS `id_produto`,sum(`itens_entrada`.`quantidade`) AS `total_entradas` from `itens_entrada` group by `itens_entrada`.`id_produto`) `e` on((`e`.`id_produto` = `p`.`id_produto`))) left join (select `itens_saida`.`id_produto` AS `id_produto`,sum(`itens_saida`.`quantidade`) AS `total_saidas` from `itens_saida` group by `itens_saida`.`id_produto`) `s` on((`s`.`id_produto` = `p`.`id_produto`))) order by `p`.`id_produto` */;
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

-- Dump completed on 2026-08-18 21:08:26
