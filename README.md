# 🗄️ Sistema de Vendas em SQL

Projeto de banco de dados relacional que simula um sistema de vendas, feito para praticar modelagem de dados e consultas analíticas em SQL Server (T-SQL).

## Estrutura do banco

- **Clientes** — informações dos clientes
- **Produtos** — produtos disponíveis para venda
- **Pedidos** — registro de compras realizadas
- **ItensPedido** — itens que compõem cada pedido

## Tecnologias

- SQL Server
- T-SQL

## Estrutura do projeto

```
sql-sistema-vendas/
├── schema.sql      # criação do banco e tabelas
├── inserts.sql     # inserção de dados de exemplo
├── queries.sql     # consultas e análises
└── README.md
```

## Como executar

1. Abra o SQL Server Management Studio (SSMS) ou o Azure Data Studio e conecte-se à sua instância
2. Rode `schema.sql` — cria o banco `SistemaVendas` e as tabelas
3. Rode `inserts.sql` — insere os dados de exemplo
4. Rode `queries.sql` — consultas de análise

## Consultas em `queries.sql`

- Faturamento por produto
- Faturamento por cliente
- Vendas por mês
- Clientes com mais pedidos

## Objetivo

Aplicar conceitos de modelagem de dados, criação de tabelas, relacionamentos e consultas SQL voltadas para análise de dados.
