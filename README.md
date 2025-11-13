# Sistema de pedidos para cafeteria

Este repositório contém um script SQL que modela um pequeno sistema de pedidos para uma cafeteria.

## Estrutura do banco de dados

O arquivo [`sql/store_schema.sql`](sql/store_schema.sql) define:

- `products`: catálogo com informações e estoque de cada item.
- `customer_orders`: pedidos realizados pelos clientes.
- `order_items`: itens de cada pedido, relacionando produtos aos pedidos.

Além das instruções `CREATE TABLE`, o script inclui **três registros de exemplo** para `products` e `customer_orders`, bem como os itens correspondentes em `order_items`.

## Como usar

1. Abra seu banco PostgreSQL favorito (psql, DBeaver etc.).
2. Execute o conteúdo do arquivo `sql/store_schema.sql` em um banco vazio.
3. Consulte as tabelas para visualizar os dados carregados:

```sql
SELECT * FROM products;
SELECT * FROM customer_orders;
SELECT * FROM order_items;
```

Com isso, você terá um modelo básico versionado com Git para iniciar o desenvolvimento do sistema.

## Requisitos atendidos

- **Modelagem com tabelas relacionais**: o script define três tabelas (`products`, `customer_orders` e `order_items`) com chaves primárias e relacionamentos.
- **Dados de exemplo**: cada tabela já é populada com pelo menos três registros para facilitar testes imediatos.
- **Versionamento**: este repositório Git mantém o histórico do script SQL e pode ser publicado no GitHub para compartilhamento.
