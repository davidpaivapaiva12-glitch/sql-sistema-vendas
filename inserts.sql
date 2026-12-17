INSERT INTO Clientes (Nome, Email, Cidade) VALUES
('João Silva', 'joao@email.com', 'São Paulo'),
('Maria Souza', 'maria@email.com', 'Rio de Janeiro'),
('Carlos Lima', 'carlos@email.com', 'Belo Horizonte');

INSERT INTO Produtos (Nome, Preco) VALUES
('Notebook', 3500.00),
('Mouse', 100.00),
('Teclado', 200.00),
('Monitor', 1200.00);

INSERT INTO Pedidos (ClienteId, DataPedido) VALUES
(1, '2026-04-01'),
(1, '2026-04-10'),
(2, '2026-04-02'),
(3, '2026-04-05');

INSERT INTO ItensPedido (PedidoId, ProdutoId, Quantidade) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1),
(3, 1, 1),
(3, 4, 1),
(4, 2, 3);
