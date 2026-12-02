USE vendas_lab2_db;
-- ---------------------------------------------------------------------
-- Tarefa 1
-- ---------------------------------------------------------------------

SELECT 
    p.id_pedido, 
    p.id_produto, 
    p.quantidade, 
    p.total
FROM pedidos AS p
INNER JOIN produtos AS pr 
ON p.id_produto = pr.id_produto
WHERE pr.preco > 25;

-- ---------------------------------------------------------------------
-- Tarefa 2
-- ---------------------------------------------------------------------
SELECT 
    c.nome_cliente, 
    SUM(p.quantidade) AS quantidade_total
FROM clientes AS c
INNER JOIN pedidos AS p 
ON c.id_cliente = p.id_cliente
GROUP BY c.id_cliente, c.nome_cliente
ORDER BY quantidade_total DESC;

-- ---------------------------------------------------------------------
-- Tarefa 3
-- ---------------------------------------------------------------------

SELECT pr.nome_produto,
			  SUM(p.total) AS total_vendas,
	   CASE 		
			WHEN SUM(p.total) > 300 THEN 'Receita Alta'
            ELSE 'Receita Baixa'
		END AS categoria_receita
FROM produtos AS pr
INNER JOIN pedidos AS p
ON pr.id_produto = p.id_produto
GROUP BY pr.nome_produto
ORDER BY nome_produto;

-- ---------------------------------------------------------------------
-- Tarefa 4
-- ---------------------------------------------------------------------
	
SELECT c.nome_cliente,
              COUNT(p.id_pedido) AS total_pedidos
FROM clientes AS c
INNER JOIN pedidos AS p
ON c.id_cliente = p.id_cliente
WHERE p.data_pedido >= '2023-12-01'
AND p.data_pedido < '2023-12-31' AND p.total > 100
GROUP BY c.nome_cliente 
HAVING COUNT(p.id_pedido) >= 2
ORDER BY c.nome_cliente DESC;

-- ---------------------------------------------------------------------
-- Tarefa 5
-- ---------------------------------------------------------------------

SELECT 
    p.id_pedido,
    LEFT(c.nome_cliente, 3) AS nome_cliente_abreviado,
    pr.nome_produto,
    p.total
FROM pedidos AS p
INNER JOIN clientes AS c ON p.id_cliente = c.id_cliente
INNER JOIN produtos AS pr ON p.id_produto = pr.id_produto
ORDER BY pr.nome_produto, p.id_pedido;

-- ---------------------------------------------------------------------
-- Tarefa 6
-- ---------------------------------------------------------------------

SELECT 
    LOWER(pr.nome_produto) AS nome_produto_minusculo,
    SUM(p.quantidade) AS quantidade_total_pedida
FROM produtos AS pr
INNER JOIN pedidos AS p ON pr.id_produto = p.id_produto
GROUP BY pr.nome_produto
ORDER BY nome_produto_minusculo;