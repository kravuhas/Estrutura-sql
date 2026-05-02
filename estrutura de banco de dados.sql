-- Criar banco
CREATE DATABASE loja;
USE loja;

-- =========================
-- TABELA CLIENTES
-- =========================
CREATE TABLE clientes (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    senha VARCHAR(255) NOT NULL, -- maior para armazenar hash
    cpf CHAR(11) UNIQUE NOT NULL
);

-- =========================
-- TABELA PRODUTOS
-- =========================
CREATE TABLE produtos (
    id_produto INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL CHECK (preco > 0)
);

-- =========================
-- TABELA PEDIDOS
-- =========================
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_cliente INT NOT NULL,
    data_pedido DATE NOT NULL,
    FOREIGN KEY (id_cliente) 
        REFERENCES clientes(id_cliente)
        ON DELETE CASCADE
);

-- =========================
-- TABELA ITENS DO PEDIDO
-- =========================
CREATE TABLE itens_pedido (
    id_item INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL CHECK (quantidade > 0),
    FOREIGN KEY (id_pedido) 
        REFERENCES pedidos(id_pedido)
        ON DELETE CASCADE,
    FOREIGN KEY (id_produto) 
        REFERENCES produtos(id_produto)
);

-- =========================
-- INSERINDO DADOS
-- =========================
-- (Simulação - em projeto real usar hash de senha)

INSERT INTO clientes (nome, email, senha, cpf) VALUES
('João Silva', 'joao@email.com', 'hash_fake_123', '11111111111'),
('Maria Souza', 'maria@email.com', 'hash_fake_456', '22222222222');

INSERT INTO produtos (nome, preco) VALUES
('Notebook Dell', 3500.00),
('Mouse Logitech', 120.00),
('Teclado Mecânico', 250.00);

INSERT INTO pedidos (id_cliente, data_pedido) VALUES
(1, '2026-05-01'),
(2, '2026-05-02');

INSERT INTO itens_pedido (id_pedido, id_produto, quantidade) VALUES
(1, 1, 1),
(1, 2, 2),
(2, 3, 1);

-- =========================
-- CONSULTAS (QUERIES)
-- =========================

-- Pedidos com nome do cliente
SELECT c.nome, p.id_pedido, p.data_pedido
FROM pedidos p
JOIN clientes c ON p.id_cliente = c.id_cliente;

-- Total de cada pedido
SELECT p.id_pedido, SUM(i.quantidade * pr.preco) AS total
FROM pedidos p
JOIN itens_pedido i ON p.id_pedido = i.id_pedido
JOIN produtos pr ON i.id_produto = pr.id_produto
GROUP BY p.id_pedido;

-- Produto mais vendido
SELECT pr.nome, SUM(i.quantidade) AS total_vendido
FROM itens_pedido i
JOIN produtos pr ON i.id_produto = pr.id_produto
GROUP BY pr.nome
ORDER BY total_vendido DESC
LIMIT 1;
CREATE INDEX idx_cliente ON pedidos(id_cliente);
CREATE INDEX idx_pedido ON itens_pedido(id_pedido);