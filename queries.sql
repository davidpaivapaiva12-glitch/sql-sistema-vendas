-- Faturamento por produto (preço x quantidade vendida)
SELECT
    p.Nome AS Produto,
    SUM(ip.Quantidade) AS QuantidadeVendida,
    SUM(ip.Quantidade * p.Preco) AS Faturamento
FROM ItensPedido ip
JOIN Produtos p ON p.Id = ip.ProdutoId
GROUP BY p.Nome
ORDER BY Faturamento DESC;

-- Faturamento por cliente
SELECT
    c.Nome AS Cliente,
    SUM(ip.Quantidade * p.Preco) AS Faturamento
FROM Clientes c
JOIN Pedidos pe ON pe.ClienteId = c.Id
JOIN ItensPedido ip ON ip.PedidoId = pe.Id
JOIN Produtos p ON p.Id = ip.ProdutoId
GROUP BY c.Nome
ORDER BY Faturamento DESC;

-- Vendas por mês
SELECT
    FORMAT(pe.DataPedido, 'yyyy-MM') AS Mes,
    SUM(ip.Quantidade * p.Preco) AS Faturamento
FROM Pedidos pe
JOIN ItensPedido ip ON ip.PedidoId = pe.Id
JOIN Produtos p ON p.Id = ip.ProdutoId
GROUP BY FORMAT(pe.DataPedido, 'yyyy-MM')
ORDER BY Mes;

-- Clientes com mais pedidos
SELECT
    c.Nome AS Cliente,
    COUNT(DISTINCT pe.Id) AS Pedidos
FROM Clientes c
JOIN Pedidos pe ON pe.ClienteId = c.Id
GROUP BY c.Nome
ORDER BY Pedidos DESC;
