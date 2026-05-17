USE ecommerce_dio;

-- 1. Desabilita autocommit - OBRIGATÓRIO
SET autocommit = 0;

-- 2. Inicia transação
START TRANSACTION;

-- 3. Cria pedido pra Ana Silva id=1. Status válido: 'PAGO'
INSERT INTO pedido (id_cliente, status) 
VALUES (1, 'PAGO');

-- 4. Pega o ID do pedido criado
SET @id_pedido_novo = LAST_INSERT_ID();

-- 5. Adiciona 1x Fone Bluetooth X1 id=1. Subtotal calcula sozinho
INSERT INTO item_pedido (id_pedido, id_produto, quantidade, preco_unitario) 
VALUES (@id_pedido_novo, 1, 1, 150.00);

-- 6. Dá baixa no estoque
UPDATE produto SET estoque = estoque - 1 WHERE id_produto = 1;

-- 7. Atualiza valor_total do pedido
UPDATE pedido SET valor_total = 150.00 WHERE id_pedido = @id_pedido_novo;

-- 8. Confere antes de commitar
SELECT 'PEDIDO CRIADO' AS etapa, id_pedido, id_cliente, data_pedido, status, valor_total 
FROM pedido WHERE id_pedido = @id_pedido_novo;

SELECT 'ESTOQUE ATUALIZADO' AS etapa, id_produto, nome_produto, estoque 
FROM produto WHERE id_produto = 1;

COMMIT; -- TIRA O PRINT QUANDO APARECER "COMMIT" COM CHECK VERDE

SET autocommit = 1;


DELIMITER //

CREATE PROCEDURE sp_finalizar_pedido(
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
    
END //
DELIMITER ;


-- Testa: Cliente 1, Ana Silva, comprando 2x do produto 2, Notebook Pro 16GB
CALL sp_finalizar_pedido(1, 2, 2);

-- Confere se funcionou
SELECT 'PEDIDO VIA PROCEDURE' AS etapa, id_pedido, id_cliente, status, valor_total, data_pedido 
FROM pedido ORDER BY id_pedido DESC LIMIT 1;

SELECT 'ESTOQUE DEPOIS DA PROCEDURE' AS etapa, id_produto, nome_produto, estoque 
FROM produto WHERE id_produto = 2;
