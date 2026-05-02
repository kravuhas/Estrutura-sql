# 🛒 Banco de Dados - Loja

Este projeto consiste na modelagem e implementação de um banco de dados relacional para uma loja virtual, utilizando SQL.

## 📌 Objetivo

Simular o funcionamento básico de um sistema de e-commerce, incluindo:

* Cadastro de clientes
* Cadastro de produtos
* Registro de pedidos
* Controle de itens por pedido
* Consultas analíticas

---

## 🗂️ Estrutura do Banco

O banco de dados é composto por 4 tabelas principais:

### 👤 Clientes

Armazena informações dos usuários da loja.

* id_cliente (PK)
* nome
* email (único)
* senha (armazenamento preparado para hash)
* cpf (único)

---

### 📦 Produtos

Contém os produtos disponíveis para venda.

* id_produto (PK)
* nome
* preco

---

### 🧾 Pedidos

Registra as compras realizadas pelos clientes.

* id_pedido (PK)
* id_cliente (FK)
* data_pedido

Relacionamento:

* Um cliente pode ter vários pedidos

---

### 🧩 Itens do Pedido

Relaciona produtos com pedidos (tabela intermediária).

* id_item (PK)
* id_pedido (FK)
* id_produto (FK)
* quantidade

Relacionamento:

* Um pedido pode ter vários produtos
* Um produto pode estar em vários pedidos

---

## 🔗 Relacionamentos

* clientes → pedidos (1:N)
* pedidos → itens_pedido (1:N)
* produtos → itens_pedido (1:N)

---

## ⚙️ Funcionalidades Implementadas

✔ Criação do banco de dados
✔ Definição de chaves primárias e estrangeiras
✔ Uso de `NOT NULL`, `UNIQUE` e `CHECK`
✔ Integridade referencial com `ON DELETE CASCADE`
✔ Inserção de dados de exemplo
✔ Criação de índices para performance

---

## 🚀 Consultas SQL

### 🔍 Pedidos com nome do cliente

```sql
SELECT c.nome, p.id_pedido, p.data_pedido
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente;
```

---

### 💰 Total de cada pedido

```sql
SELECT p.id_pedido, SUM(i.quantidade * pr.preco) AS total
FROM pedidos p
JOIN itens_pedido i ON p.id_pedido = i.id_pedido
JOIN produtos pr ON i.id_produto = pr.id_produto
GROUP BY p.id_pedido;
```

---

### 🏆 Produto mais vendido

```sql
SELECT pr.nome, SUM(i.quantidade) AS total_vendido
FROM itens_pedido i
JOIN produtos pr ON i.id_produto = pr.id_produto
GROUP BY pr.nome
ORDER BY total_vendido DESC
LIMIT 1;
```

---

## ⚡ Otimizações

Foram criados índices para melhorar a performance das consultas:

```sql
CREATE INDEX idx_cliente ON pedidos(id_cliente);
CREATE INDEX idx_pedido ON itens_pedido(id_pedido);
```

---

## 🔒 Segurança

* Senhas armazenadas como exemplo (`hash_fake_*`)
* Em aplicações reais, utilizar hash seguro (ex: bcrypt)

---

## 🛠️ Tecnologias Utilizadas

* SQL (MySQL ou compatível)

---

## 📚 Aprendizados

Este projeto demonstra conhecimentos em:

* Modelagem de banco de dados
* Normalização
* Relacionamentos entre tabelas
* Consultas com JOIN, GROUP BY e agregações
* Otimização com índices

---

## 📎 Como executar

1. Abra seu SGBD (MySQL, MariaDB, etc.)
2. Execute o script SQL completo
3. Rode as consultas para visualizar os resultados

---

## 👨‍💻 Autor

Projeto desenvolvido para fins de estudo e portfólio.
