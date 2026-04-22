CREATE DATABASE SistemaVendas;
GO

USE SistemaVendas;

CREATE TABLE Clientes (
    Id INT PRIMARY KEY IDENTITY,
    Nome VARCHAR(100),
    Email VARCHAR(100),
    Cidade VARCHAR(50)
);

CREATE TABLE Produtos (
    Id INT PRIMARY KEY IDENTITY,
    Nome VARCHAR(100),
    Preco DECIMAL(10,2)
);

CREATE TABLE Pedidos (
    Id INT PRIMARY KEY IDENTITY,
    ClienteId INT,
    DataPedido DATE,
    FOREIGN KEY (ClienteId) REFERENCES Clientes(Id)
);

CREATE TABLE ItensPedido (
    Id INT PRIMARY KEY IDENTITY,
    PedidoId INT,
    ProdutoId INT,
    Quantidade INT,
    FOREIGN KEY (PedidoId) REFERENCES Pedidos(Id),
    FOREIGN KEY (ProdutoId) REFERENCES Produtos(Id)
);
