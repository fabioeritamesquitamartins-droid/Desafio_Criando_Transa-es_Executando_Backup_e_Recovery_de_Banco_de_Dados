-- MySQL dump 10.13  Distrib 8.0.45, for Win64 (x86_64)
--
-- Host: localhost    Database: ecommerce_dio
-- ------------------------------------------------------
-- Server version	9.6.0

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
-- GTID state at the beginning of the backup 
--


-- Table structure for table `categoria`
--

DROP TABLE IF EXISTS `categoria`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `categoria` (
  `id_categoria` int NOT NULL AUTO_INCREMENT,
  `nome_categoria` varchar(50) NOT NULL,
  `descricao` text,
  PRIMARY KEY (`id_categoria`),
  UNIQUE KEY `nome_categoria` (`nome_categoria`)
) ENGINE=InnoDB AUTO_INCREMENT=4 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `categoria`
--

LOCK TABLES `categoria` WRITE;
/*!40000 ALTER TABLE `categoria` DISABLE KEYS */;
INSERT INTO `categoria` VALUES (1,'Eletrônicos','Celulares, notebooks, fones'),(2,'Livros','Literatura, técnicos, HQs'),(3,'Casa','Utensílios domésticos e decoração');
/*!40000 ALTER TABLE `categoria` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `cliente`
--

DROP TABLE IF EXISTS `cliente`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `cliente` (
  `id_cliente` int NOT NULL AUTO_INCREMENT,
  `nome` varchar(100) NOT NULL,
  `email` varchar(100) NOT NULL,
  `cpf` char(11) NOT NULL,
  `data_cadastro` datetime DEFAULT CURRENT_TIMESTAMP,
  `ativo` tinyint(1) DEFAULT '1',
  PRIMARY KEY (`id_cliente`),
  UNIQUE KEY `email` (`email`),
  UNIQUE KEY `cpf` (`cpf`),
  KEY `idx_cliente_email` (`email`),
  CONSTRAINT `chk_cpf` CHECK ((char_length(`cpf`) = 11))
) ENGINE=InnoDB AUTO_INCREMENT=5 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `cliente`
--

LOCK TABLES `cliente` WRITE;
/*!40000 ALTER TABLE `cliente` DISABLE KEYS */;
INSERT INTO `cliente` VALUES (1,'Ana Silva','ana@email.com','12345678901','2026-05-13 14:50:00',1),(2,'Bruno Costa','bruno@email.com','98765432100','2026-05-13 14:50:00',1),(3,'Carlos Lima','carlos@email.com','11122233344','2026-05-13 14:50:00',1),(4,'Diana Souza','diana@email.com','55566677788','2026-05-13 14:50:00',1);
/*!40000 ALTER TABLE `cliente` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `item_pedido`
--

DROP TABLE IF EXISTS `item_pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `item_pedido` (
  `id_item` int NOT NULL AUTO_INCREMENT,
  `id_pedido` int NOT NULL,
  `id_produto` int NOT NULL,
  `quantidade` int NOT NULL,
  `preco_unitario` decimal(10,2) NOT NULL,
  `subtotal` decimal(10,2) GENERATED ALWAYS AS ((`quantidade` * `preco_unitario`)) STORED,
  PRIMARY KEY (`id_item`),
  UNIQUE KEY `uk_pedido_produto` (`id_pedido`,`id_produto`),
  KEY `idx_item_pedido_produto` (`id_produto`,`id_pedido`),
  CONSTRAINT `fk_item_pedido` FOREIGN KEY (`id_pedido`) REFERENCES `pedido` (`id_pedido`) ON DELETE CASCADE,
  CONSTRAINT `fk_item_produto` FOREIGN KEY (`id_produto`) REFERENCES `produto` (`id_produto`),
  CONSTRAINT `item_pedido_chk_1` CHECK ((`quantidade` > 0))
) ENGINE=InnoDB AUTO_INCREMENT=13 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `item_pedido`
--

LOCK TABLES `item_pedido` WRITE;
/*!40000 ALTER TABLE `item_pedido` DISABLE KEYS */;
INSERT INTO `item_pedido` (`id_item`, `id_pedido`, `id_produto`, `quantidade`, `preco_unitario`) VALUES (1,1,1,2,199.90),(2,1,3,1,89.90),(3,2,2,1,4500.00),(4,3,5,3,159.90),(5,4,1,1,199.90),(6,4,4,1,249.90),(7,6,3,2,89.90),(8,1,2,1,500.00),(11,7,1,1,150.00),(12,8,2,2,4500.00);
/*!40000 ALTER TABLE `item_pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `mv_faturamento_mensal`
--

DROP TABLE IF EXISTS `mv_faturamento_mensal`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `mv_faturamento_mensal` (
  `ano` int NOT NULL,
  `mes` int NOT NULL,
  `id_categoria` int NOT NULL,
  `nome_categoria` varchar(50) NOT NULL,
  `total_pedidos` int DEFAULT '0',
  `total_itens` int DEFAULT '0',
  `faturamento` decimal(12,2) DEFAULT '0.00',
  `ticket_medio` decimal(10,2) GENERATED ALWAYS AS ((case when (`total_pedidos` > 0) then (`faturamento` / `total_pedidos`) else 0 end)) STORED,
  `ultima_atualizacao` timestamp NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  PRIMARY KEY (`ano`,`mes`,`id_categoria`),
  KEY `idx_mv_ano_mes` (`ano`,`mes`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `mv_faturamento_mensal`
--

LOCK TABLES `mv_faturamento_mensal` WRITE;
/*!40000 ALTER TABLE `mv_faturamento_mensal` DISABLE KEYS */;
INSERT INTO `mv_faturamento_mensal` (`ano`, `mes`, `id_categoria`, `nome_categoria`, `total_pedidos`, `total_itens`, `faturamento`, `ultima_atualizacao`) VALUES (2026,5,1,'Eletrônicos',4,8,6079.40,'2026-05-13 18:25:49'),(2026,5,2,'Livros',2,3,269.70,'2026-05-13 18:25:49'),(2026,5,3,'Casa',1,1,249.90,'2026-05-13 18:25:49');
/*!40000 ALTER TABLE `mv_faturamento_mensal` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `pedido`
--

DROP TABLE IF EXISTS `pedido`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `pedido` (
  `id_pedido` int NOT NULL AUTO_INCREMENT,
  `id_cliente` int NOT NULL,
  `data_pedido` datetime DEFAULT CURRENT_TIMESTAMP,
  `status` enum('PENDENTE','PAGO','ENVIADO','CANCELADO') DEFAULT 'PENDENTE',
  `valor_total` decimal(10,2) DEFAULT '0.00',
  PRIMARY KEY (`id_pedido`),
  KEY `fk_pedido_cliente` (`id_cliente`),
  KEY `idx_pedido_data_status` (`data_pedido`,`status`),
  CONSTRAINT `fk_pedido_cliente` FOREIGN KEY (`id_cliente`) REFERENCES `cliente` (`id_cliente`)
) ENGINE=InnoDB AUTO_INCREMENT=9 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `pedido`
--

LOCK TABLES `pedido` WRITE;
/*!40000 ALTER TABLE `pedido` DISABLE KEYS */;
INSERT INTO `pedido` VALUES (1,1,'2026-05-13 14:50:00','ENVIADO',989.70),(2,1,'2026-05-13 14:50:00','PAGO',0.00),(3,1,'2026-05-13 14:50:00','ENVIADO',0.00),(4,2,'2026-05-13 14:50:00','PAGO',0.00),(5,3,'2026-05-13 14:50:00','PENDENTE',0.00),(6,4,'2026-05-13 14:50:00','PAGO',0.00),(7,1,'2026-05-17 14:06:24','PAGO',150.00),(8,1,'2026-05-17 14:11:33','PAGO',9000.00);
/*!40000 ALTER TABLE `pedido` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Table structure for table `produto`
--

DROP TABLE IF EXISTS `produto`;
/*!40101 SET @saved_cs_client     = @@character_set_client */;
/*!50503 SET character_set_client = utf8mb4 */;
CREATE TABLE `produto` (
  `id_produto` int NOT NULL AUTO_INCREMENT,
  `nome_produto` varchar(150) NOT NULL,
  `descricao` text,
  `preco_unitario` decimal(10,2) NOT NULL,
  `estoque` int NOT NULL DEFAULT '0',
  `id_categoria` int NOT NULL,
  `ativo` tinyint(1) DEFAULT '1',
  `data_cadastro` datetime DEFAULT CURRENT_TIMESTAMP,
  `qtd_estoque` int DEFAULT '100',
  PRIMARY KEY (`id_produto`),
  KEY `idx_produto_nome` (`nome_produto`),
  KEY `idx_produto_categoria` (`id_categoria`,`ativo`),
  CONSTRAINT `fk_produto_categoria` FOREIGN KEY (`id_categoria`) REFERENCES `categoria` (`id_categoria`),
  CONSTRAINT `produto_chk_1` CHECK ((`preco_unitario` > 0)),
  CONSTRAINT `produto_chk_2` CHECK ((`estoque` >= 0))
) ENGINE=InnoDB AUTO_INCREMENT=7 DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
/*!40101 SET character_set_client = @saved_cs_client */;

--
-- Dumping data for table `produto`
--

LOCK TABLES `produto` WRITE;
/*!40000 ALTER TABLE `produto` DISABLE KEYS */;
INSERT INTO `produto` VALUES (1,'Fone Bluetooth X1',NULL,199.90,99,1,1,'2026-05-13 14:50:00',50),(2,'Notebook Pro 16GB',NULL,4500.00,8,1,1,'2026-05-13 14:50:00',100),(3,'Clean Code',NULL,89.90,30,2,1,'2026-05-13 14:50:00',100),(4,'Cafeteira Elétrica',NULL,249.90,15,3,1,'2026-05-13 14:50:00',100),(5,'Mouse Gamer RGB',NULL,159.90,40,1,1,'2026-05-13 14:50:00',100),(6,'Mouse Gamer Teste',NULL,199.90,15,1,0,'2026-05-13 15:14:10',100);
/*!40000 ALTER TABLE `produto` ENABLE KEYS */;
UNLOCK TABLES;

--
-- Temporary view structure for view `vw_clientes_top_faturamento`
--

DROP TABLE IF EXISTS `vw_clientes_top_faturamento`;
/*!50001 DROP VIEW IF EXISTS `vw_clientes_top_faturamento`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_clientes_top_faturamento` AS SELECT 
 1 AS `id_cliente`,
 1 AS `Nome_Cliente`,
 1 AS `email`,
 1 AS `Qtd_Pedidos`,
 1 AS `Valor_Total_Gasto`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_faturamento_mensal`
--

DROP TABLE IF EXISTS `vw_faturamento_mensal`;
/*!50001 DROP VIEW IF EXISTS `vw_faturamento_mensal`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_faturamento_mensal` AS SELECT 
 1 AS `Mes_Ano`,
 1 AS `Total_Pedidos`,
 1 AS `Total_Itens_Vendidos`,
 1 AS `Faturamento_Mes`*/;
SET character_set_client = @saved_cs_client;

--
-- Temporary view structure for view `vw_produtos_mais_vendidos`
--

DROP TABLE IF EXISTS `vw_produtos_mais_vendidos`;
/*!50001 DROP VIEW IF EXISTS `vw_produtos_mais_vendidos`*/;
SET @saved_cs_client     = @@character_set_client;
/*!50503 SET character_set_client = utf8mb4 */;
/*!50001 CREATE VIEW `vw_produtos_mais_vendidos` AS SELECT 
 1 AS `id_produto`,
 1 AS `Nome_Produto`,
 1 AS `Qtd_Total_Vendida`,
 1 AS `Faturamento_Total`,
 1 AS `Estoque_Atual`*/;
SET character_set_client = @saved_cs_client;

--
-- Dumping routines for database 'ecommerce_dio'
--
/*!50003 DROP PROCEDURE IF EXISTS `sp_finalizar_pedido` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_finalizar_pedido`(
    IN p_id_cliente INT, 
    IN p_id_produto INT, 
    IN p_qtd INT
)
BEGIN
    DECLARE v_preco DECIMAL(10,2);
    DECLARE v_estoque_atual INT;
    DECLARE v_id_pedido INT;
    
    -- Handler pra qualquer erro SQL: desfaz tudo
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'ERRO: Transação revertida por exceção SQL' AS resultado;
    END;
    
    START TRANSACTION;
    
    -- 1. Pega preço e estoque do produto
    SELECT preco_unitario, estoque INTO v_preco, v_estoque_atual 
    FROM produto WHERE id_produto = p_id_produto;
    
    -- 2. Verifica se tem estoque suficiente
    IF v_estoque_atual < p_qtd THEN
        ROLLBACK;
        SELECT 'ERRO: Estoque insuficiente. Pedido cancelado' AS resultado;
    ELSE
        -- 3. Insere o pedido com status PAGO
        INSERT INTO pedido (id_cliente, status) VALUES (p_id_cliente, 'PAGO');
        SET v_id_pedido = LAST_INSERT_ID();
        
        -- 4. SAVEPOINT OBRIGATÓRIO DO DESAFIO
        SAVEPOINT sp_pedido_inserido;
        
        -- 5. Insere item no pedido. Subtotal calcula sozinho
        INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_unitario) 
        VALUES (v_id_pedido, p_id_produto, p_qtd, v_preco);
        
        -- 6. Dá baixa no estoque
        UPDATE produto SET estoque = estoque - p_qtd WHERE id_produto = p_id_produto;
        
        -- 7. Atualiza valor_total do pedido
        UPDATE pedido SET valor_total = (v_preco * p_qtd) WHERE id_pedido = v_id_pedido;
        
        COMMIT;
        SELECT 'SUCESSO: Pedido processado com segurança' AS resultado;
    END IF;
    
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_gerenciar_produto` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_gerenciar_produto`(
    IN p_opcao INT,
    IN p_id_produto INT,
    IN p_nome VARCHAR(150),
    IN p_preco DECIMAL(10,2),
    IN p_estoque INT,
    IN p_id_categoria INT
)
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        SELECT 'Erro na operação. Transação revertida.' AS msg;
    END;

    START TRANSACTION;

    CASE p_opcao
        WHEN 1 THEN
            SELECT * FROM PRODUTO WHERE id_produto = p_id_produto AND ativo = TRUE;
        
        WHEN 2 THEN
            INSERT INTO PRODUTO (nome_produto, preco_unitario, estoque, id_categoria)
            VALUES (p_nome, p_preco, p_estoque, p_id_categoria);
            SELECT LAST_INSERT_ID() AS novo_id_produto;
        
        WHEN 3 THEN
            UPDATE PRODUTO 
            SET estoque = p_estoque 
            WHERE id_produto = p_id_produto;
            SELECT ROW_COUNT() AS linhas_afetadas;
        
        WHEN 4 THEN
            UPDATE PRODUTO 
            SET ativo = FALSE 
            WHERE id_produto = p_id_produto;
            SELECT ROW_COUNT() AS linhas_afetadas;
        
        ELSE
            SELECT 'Opção inválida. Use: 1=SELECT, 2=INSERT, 3=UPDATE, 4=DELETE' AS msg;
    END CASE;

    COMMIT;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;
/*!50003 DROP PROCEDURE IF EXISTS `sp_refresh_mv_faturamento` */;
/*!50003 SET @saved_cs_client      = @@character_set_client */ ;
/*!50003 SET @saved_cs_results     = @@character_set_results */ ;
/*!50003 SET @saved_col_connection = @@collation_connection */ ;
/*!50003 SET character_set_client  = utf8mb4 */ ;
/*!50003 SET character_set_results = utf8mb4 */ ;
/*!50003 SET collation_connection  = utf8mb4_0900_ai_ci */ ;
/*!50003 SET @saved_sql_mode       = @@sql_mode */ ;
/*!50003 SET sql_mode              = 'ONLY_FULL_GROUP_BY,STRICT_TRANS_TABLES,NO_ZERO_IN_DATE,NO_ZERO_DATE,ERROR_FOR_DIVISION_BY_ZERO,NO_ENGINE_SUBSTITUTION' */ ;
DELIMITER ;;
CREATE DEFINER=`root`@`localhost` PROCEDURE `sp_refresh_mv_faturamento`()
BEGIN
    START TRANSACTION;
    TRUNCATE TABLE mv_faturamento_mensal;
    
    INSERT INTO mv_faturamento_mensal (ano, mes, id_categoria, nome_categoria, total_pedidos, total_itens, faturamento)
    SELECT 
        YEAR(ped.data_pedido) AS ano,
        MONTH(ped.data_pedido) AS mes,
        cat.id_categoria,
        cat.nome_categoria,
        COUNT(DISTINCT ped.id_pedido) AS total_pedidos,
        SUM(ip.quantidade) AS total_itens,
        SUM(ip.subtotal) AS faturamento
    FROM CATEGORIA cat
    JOIN PRODUTO p ON cat.id_categoria = p.id_categoria
    JOIN ITEM_PEDIDO ip ON p.id_produto = ip.id_produto
    JOIN PEDIDO ped ON ip.id_pedido = ped.id_pedido
    WHERE ped.status IN ('PAGO', 'ENVIADO')
    GROUP BY YEAR(ped.data_pedido), MONTH(ped.data_pedido), cat.id_categoria, cat.nome_categoria;
    
    COMMIT;
    SELECT CONCAT('View atualizada. ', ROW_COUNT(), ' linhas inseridas.') AS msg;
END ;;
DELIMITER ;
/*!50003 SET sql_mode              = @saved_sql_mode */ ;
/*!50003 SET character_set_client  = @saved_cs_client */ ;
/*!50003 SET character_set_results = @saved_cs_results */ ;
/*!50003 SET collation_connection  = @saved_col_connection */ ;

--
-- Final view structure for view `vw_clientes_top_faturamento`
--

/*!50001 DROP VIEW IF EXISTS `vw_clientes_top_faturamento`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_clientes_top_faturamento` AS select `c`.`id_cliente` AS `id_cliente`,`c`.`nome` AS `Nome_Cliente`,`c`.`email` AS `email`,count(distinct `p`.`id_pedido`) AS `Qtd_Pedidos`,round(sum((`ip`.`quantidade` * `ip`.`preco_unitario`)),2) AS `Valor_Total_Gasto` from ((`cliente` `c` join `pedido` `p` on((`c`.`id_cliente` = `p`.`id_cliente`))) join `item_pedido` `ip` on((`p`.`id_pedido` = `ip`.`id_pedido`))) where (`p`.`status` = 'ENVIADO') group by `c`.`id_cliente`,`c`.`nome`,`c`.`email` order by `Valor_Total_Gasto` desc limit 5 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_faturamento_mensal`
--

/*!50001 DROP VIEW IF EXISTS `vw_faturamento_mensal`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_faturamento_mensal` AS select date_format(`p`.`data_pedido`,'%Y-%m') AS `Mes_Ano`,count(distinct `p`.`id_pedido`) AS `Total_Pedidos`,sum(`ip`.`quantidade`) AS `Total_Itens_Vendidos`,round(sum((`ip`.`quantidade` * `ip`.`preco_unitario`)),2) AS `Faturamento_Mes` from (`pedido` `p` join `item_pedido` `ip` on((`p`.`id_pedido` = `ip`.`id_pedido`))) where (`p`.`status` = 'ENVIADO') group by date_format(`p`.`data_pedido`,'%Y-%m') order by `Mes_Ano` desc */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;

--
-- Final view structure for view `vw_produtos_mais_vendidos`
--

/*!50001 DROP VIEW IF EXISTS `vw_produtos_mais_vendidos`*/;
/*!50001 SET @saved_cs_client          = @@character_set_client */;
/*!50001 SET @saved_cs_results         = @@character_set_results */;
/*!50001 SET @saved_col_connection     = @@collation_connection */;
/*!50001 SET character_set_client      = utf8mb4 */;
/*!50001 SET character_set_results     = utf8mb4 */;
/*!50001 SET collation_connection      = utf8mb4_0900_ai_ci */;
/*!50001 CREATE ALGORITHM=UNDEFINED */
/*!50013 DEFINER=`root`@`localhost` SQL SECURITY DEFINER */
/*!50001 VIEW `vw_produtos_mais_vendidos` AS select `p`.`id_produto` AS `id_produto`,`p`.`nome_produto` AS `Nome_Produto`,sum(`ip`.`quantidade`) AS `Qtd_Total_Vendida`,sum((`ip`.`quantidade` * `ip`.`preco_unitario`)) AS `Faturamento_Total`,`p`.`estoque` AS `Estoque_Atual` from ((`produto` `p` join `item_pedido` `ip` on((`p`.`id_produto` = `ip`.`id_produto`))) join `pedido` `pe` on((`ip`.`id_pedido` = `pe`.`id_pedido`))) where (`pe`.`status` = 'ENVIADO') group by `p`.`id_produto`,`p`.`nome_produto`,`p`.`estoque` order by `Qtd_Total_Vendida` desc limit 5 */;
/*!50001 SET character_set_client      = @saved_cs_client */;
/*!50001 SET character_set_results     = @saved_cs_results */;
/*!50001 SET collation_connection      = @saved_col_connection */;
SET @@SESSION.SQL_LOG_BIN = @MYSQLDUMP_TEMP_LOG_BIN;
/*!40103 SET TIME_ZONE=@OLD_TIME_ZONE */;

/*!40101 SET SQL_MODE=@OLD_SQL_MODE */;
/*!40014 SET FOREIGN_KEY_CHECKS=@OLD_FOREIGN_KEY_CHECKS */;
/*!40014 SET UNIQUE_CHECKS=@OLD_UNIQUE_CHECKS */;
/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
/*!40111 SET SQL_NOTES=@OLD_SQL_NOTES */;

-- Dump completed on 2026-05-17 14:26:44


USE ecommerce_dio;
SHOW TABLES;
SELECT * FROM pedido;
SELECT * FROM produto WHERE id_produto = 2;
