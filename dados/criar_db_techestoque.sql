-- =====================================================================
-- TechEstoque Distribuidora - Sistema de Controle de Estoque
-- Banco: db_techestoque
-- Gerado para o Laboratorio de Backup MySQL com Arquivos .BAT
-- Compativel com MySQL 8
-- =====================================================================


-- =====================================================================
-- 1. CRIACAO DO BANCO
-- =====================================================================

-- DROP incluido apenas para permitir reexecutar o script durante os
-- testes do laboratorio sem erro de "banco ja existe".
DROP DATABASE IF EXISTS db_techestoque;

CREATE DATABASE db_techestoque
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE db_techestoque;


-- =====================================================================
-- 2. CRIACAO DAS TABELAS
-- =====================================================================

-- Categorias de produtos
CREATE TABLE categorias (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nome         VARCHAR(100) NOT NULL,
    descricao    VARCHAR(255)
) ENGINE=InnoDB;

-- Fornecedores da empresa
CREATE TABLE fornecedores (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(150) NOT NULL,
    cnpj          VARCHAR(18) NOT NULL UNIQUE,
    telefone      VARCHAR(20),
    email         VARCHAR(150)
) ENGINE=InnoDB;

-- Produtos do estoque
CREATE TABLE produtos (
    id_produto      INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(150) NOT NULL,
    id_categoria    INT NOT NULL,
    id_fornecedor   INT NOT NULL,
    preco_unitario  DECIMAL(10,2) NOT NULL,
    data_cadastro   DATE NOT NULL,
    CONSTRAINT fk_produtos_categoria
        FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria),
    CONSTRAINT fk_produtos_fornecedor
        FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id_fornecedor),
    CONSTRAINT chk_produtos_preco CHECK (preco_unitario >= 0)
) ENGINE=InnoDB;

-- Cabecalho das entradas de mercadoria (notas de recebimento)
CREATE TABLE entradas (
    id_entrada    INT AUTO_INCREMENT PRIMARY KEY,
    id_fornecedor INT NOT NULL,
    data_entrada  DATETIME NOT NULL,
    observacao    VARCHAR(255),
    CONSTRAINT fk_entradas_fornecedor
        FOREIGN KEY (id_fornecedor) REFERENCES fornecedores(id_fornecedor)
) ENGINE=InnoDB;

-- Itens de cada entrada (produto, quantidade recebida e custo unitario)
CREATE TABLE itens_entrada (
    id_item_entrada INT AUTO_INCREMENT PRIMARY KEY,
    id_entrada      INT NOT NULL,
    id_produto      INT NOT NULL,
    quantidade      INT NOT NULL,
    preco_unitario  DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_itens_entrada_entrada
        FOREIGN KEY (id_entrada) REFERENCES entradas(id_entrada),
    CONSTRAINT fk_itens_entrada_produto
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto),
    CONSTRAINT chk_itens_entrada_qtd CHECK (quantidade > 0),
    CONSTRAINT chk_itens_entrada_preco CHECK (preco_unitario >= 0)
) ENGINE=InnoDB;

-- Cabecalho das saidas de mercadoria (pedidos/vendas)
CREATE TABLE saidas (
    id_saida     INT AUTO_INCREMENT PRIMARY KEY,
    data_saida   DATETIME NOT NULL,
    destinatario VARCHAR(150),
    observacao   VARCHAR(255)
) ENGINE=InnoDB;

-- Itens de cada saida (produto, quantidade e preco de venda unitario)
CREATE TABLE itens_saida (
    id_item_saida  INT AUTO_INCREMENT PRIMARY KEY,
    id_saida       INT NOT NULL,
    id_produto     INT NOT NULL,
    quantidade     INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    CONSTRAINT fk_itens_saida_saida
        FOREIGN KEY (id_saida) REFERENCES saidas(id_saida),
    CONSTRAINT fk_itens_saida_produto
        FOREIGN KEY (id_produto) REFERENCES produtos(id_produto),
    CONSTRAINT chk_itens_saida_qtd CHECK (quantidade > 0),
    CONSTRAINT chk_itens_saida_preco CHECK (preco_unitario >= 0)
) ENGINE=InnoDB;


-- =====================================================================
-- 3. INSERCAO DOS DADOS
-- =====================================================================

-- ---- 5 categorias ----------------------------------------------------
INSERT INTO categorias (nome, descricao) VALUES
('Informática',           'Equipamentos e periféricos de informática'),
('Papelaria',              'Materiais de escritório e papelaria em geral'),
('Limpeza',                'Produtos de limpeza e higienização'),
('Móveis de Escritório',   'Mobiliário corporativo e de escritório'),
('Eletrônicos',            'Componentes e equipamentos eletrônicos');

-- ---- 5 fornecedores ---------------------------------------------------
INSERT INTO fornecedores (nome, cnpj, telefone, email) VALUES
('TechDistribuidora Comércio de Informática Ltda',   '12.345.678/0001-90', '(71) 3234-5678', 'contato@techdistribuidora.com.br'),
('Papel & Cia Suprimentos Ltda',                      '23.456.789/0001-01', '(71) 3345-6789', 'vendas@papelecia.com.br'),
('Higiene Total Distribuidora Ltda',                  '34.567.890/0001-12', '(71) 3456-7890', 'comercial@higienetotal.com.br'),
('Móveis Salvador Corporativo Ltda',                  '45.678.901/0001-23', '(71) 3567-8901', 'contato@moveissalvador.com.br'),
('Eletroparts Comércio de Componentes Ltda',          '56.789.012/0001-34', '(71) 3678-9012', 'vendas@eletroparts.com.br');

-- ---- 20 produtos (4 por categoria) ------------------------------------
INSERT INTO produtos (nome, id_categoria, id_fornecedor, preco_unitario, data_cadastro) VALUES
-- Informática (categoria 1 / fornecedor 1)
('Mouse Óptico USB',                        1, 1,  35.90, '2026-01-10'),
('Teclado ABNT2 USB',                       1, 1,  59.90, '2026-01-10'),
('Monitor LED 21.5 Polegadas',              1, 1, 699.90, '2026-01-10'),
('Pendrive 32GB',                           1, 1,  29.90, '2026-01-10'),
-- Papelaria (categoria 2 / fornecedor 2)
('Caneta Esferográfica Azul - Caixa c/50',  2, 2,  12.50, '2026-01-12'),
('Papel A4 500 Folhas',                     2, 2,  24.90, '2026-01-12'),
('Grampeador Médio',                        2, 2,  18.90, '2026-01-12'),
('Pasta Suspensa Kraft',                    2, 2,   3.20, '2026-01-12'),
-- Limpeza (categoria 3 / fornecedor 3)
('Álcool 70% 1 Litro',                      3, 3,   9.90, '2026-01-14'),
('Detergente Neutro 500ml',                 3, 3,   3.50, '2026-01-14'),
('Pano Multiuso - Pacote c/5',              3, 3,   7.90, '2026-01-14'),
('Sabão em Pó 1kg',                         3, 3,  11.90, '2026-01-14'),
-- Móveis de Escritório (categoria 4 / fornecedor 4)
('Cadeira Giratória Executiva',             4, 4, 459.90, '2026-01-16'),
('Mesa de Escritório 120cm',                4, 4, 389.90, '2026-01-16'),
('Armário de Aço 2 Portas',                 4, 4, 599.90, '2026-01-16'),
('Gaveteiro Volante 3 Gavetas',             4, 4, 249.90, '2026-01-16'),
-- Eletrônicos (categoria 5 / fornecedor 5)
('Estabilizador 300VA',                     5, 5,  89.90, '2026-01-18'),
('No-break 700VA',                          5, 5, 349.90, '2026-01-18'),
('Cabo HDMI 2 Metros',                      5, 5,  22.90, '2026-01-18'),
('Fone de Ouvido USB',                      5, 5,  45.90, '2026-01-18');

-- ---- 10 entradas -------------------------------------------------------
INSERT INTO entradas (id_fornecedor, data_entrada, observacao) VALUES
(1, '2026-02-05 09:00:00', 'Reposição mensal de informática'),
(2, '2026-02-10 10:30:00', 'Reposição de materiais de papelaria'),
(3, '2026-02-15 08:45:00', 'Reposição de produtos de limpeza'),
(4, '2026-02-20 14:00:00', 'Reposição de mobiliário corporativo'),
(5, '2026-02-25 11:15:00', 'Reposição de componentes eletrônicos'),
(1, '2026-03-05 09:20:00', 'Reforço de estoque de informática'),
(2, '2026-03-10 10:00:00', 'Reforço de estoque de papelaria'),
(3, '2026-03-15 08:30:00', 'Reforço de estoque de limpeza'),
(4, '2026-03-20 13:45:00', 'Reforço de estoque de mobiliário'),
(5, '2026-03-25 11:00:00', 'Reforço de estoque de eletrônicos');

-- ---- itens das 10 entradas ----------------------------------------------
INSERT INTO itens_entrada (id_entrada, id_produto, quantidade, preco_unitario) VALUES
(1,  1, 100,  35.90), (1,  2,  80,  59.90), (1,  3,  30, 699.90), (1,  4, 150,  29.90),
(2,  5, 200,  12.50), (2,  6, 300,  24.90), (2,  7, 100,  18.90), (2,  8, 500,   3.20),
(3,  9, 150,   9.90), (3, 10, 200,   3.50), (3, 11, 180,   7.90), (3, 12, 120,  11.90),
(4, 13,  20, 459.90), (4, 14,  25, 389.90), (4, 15,  15, 599.90), (4, 16,  18, 249.90),
(5, 17,  60,  89.90), (5, 18,  40, 349.90), (5, 19, 200,  22.90), (5, 20,  90,  45.90),
(6,  1,  50,  35.90), (6,  2,  40,  59.90),
(7,  5, 100,  12.50), (7,  6, 150,  24.90),
(8,  9,  80,   9.90), (8, 10, 100,   3.50),
(9, 13,  10, 459.90), (9, 14,  12, 389.90),
(10, 17, 30,  89.90), (10, 18, 20, 349.90);

-- ---- 8 saidas ------------------------------------------------------------
INSERT INTO saidas (data_saida, destinatario, observacao) VALUES
('2026-02-12 09:30:00', 'Papelaria Central - Cliente Corporativo', 'Pedido de materiais de escritório'),
('2026-02-18 10:15:00', 'Distribuidora Limpa Bem',                 'Pedido de produtos de limpeza'),
('2026-02-22 14:20:00', 'Escritório Salvador Ltda',                'Pedido de mobiliário corporativo'),
('2026-02-28 11:00:00', 'Loja de Informática Central',             'Pedido de equipamentos de informática'),
('2026-03-05 09:45:00', 'Comércio Eletroparts Sul',                'Pedido de componentes eletrônicos'),
('2026-03-12 10:30:00', 'Distribuidora Norte',                     'Pedido de materiais de papelaria'),
('2026-03-18 13:15:00', 'Móveis & Cia Comercial',                  'Pedido de mobiliário corporativo'),
('2026-03-24 15:00:00', 'Cliente Final - Pedido Especial',         'Pedido de equipamentos eletrônicos');

-- ---- itens das 8 saidas (nunca excedem o total recebido em entradas) ----
INSERT INTO itens_saida (id_saida, id_produto, quantidade, preco_unitario) VALUES
(1,  5,  40,  18.90), (1,  6,  60,  34.90), (1,  8, 100,   5.90),
(2,  9,  50,  14.90), (2, 10,  60,   6.90), (2, 11,  40,  12.90),
(3, 13,   8, 699.90), (3, 14,  10, 549.90),
(4,  1,  45,  55.90), (4,  2,  35,  89.90), (4,  3,  25, 899.90),
(5, 17,  40, 129.90), (5, 19,  80,  39.90),
(6,  6, 100,  34.90), (6,  7,  50,  29.90),
(7, 15,   8, 899.90), (7, 16,  10, 379.90),
(8, 18,  25, 499.90), (8, 20,  40,  69.90);


-- =====================================================================
-- 4. CRIACAO DA VIEW
-- =====================================================================

-- Posicao consolidada de estoque: total recebido, total expedido e saldo
-- atual de cada produto, ja com nome da categoria.
CREATE VIEW vw_posicao_estoque AS
SELECT
    p.id_produto                                        AS codigo_produto,
    p.nome                                               AS nome_produto,
    c.nome                                               AS categoria,
    COALESCE(e.total_entradas, 0)                        AS total_entradas,
    COALESCE(s.total_saidas, 0)                          AS total_saidas,
    COALESCE(e.total_entradas, 0) - COALESCE(s.total_saidas, 0) AS saldo_atual
FROM produtos p
JOIN categorias c
    ON c.id_categoria = p.id_categoria
LEFT JOIN (
    SELECT id_produto, SUM(quantidade) AS total_entradas
    FROM itens_entrada
    GROUP BY id_produto
) e ON e.id_produto = p.id_produto
LEFT JOIN (
    SELECT id_produto, SUM(quantidade) AS total_saidas
    FROM itens_saida
    GROUP BY id_produto
) s ON s.id_produto = p.id_produto
ORDER BY p.id_produto;


-- =====================================================================
-- 5. CONSULTAS DE VALIDACAO
-- =====================================================================

-- Contagem de registros de cada tabela
SELECT COUNT(*) AS total_categorias      FROM categorias;
SELECT COUNT(*) AS total_fornecedores    FROM fornecedores;
SELECT COUNT(*) AS total_produtos        FROM produtos;
SELECT COUNT(*) AS total_entradas        FROM entradas;
SELECT COUNT(*) AS total_itens_entrada   FROM itens_entrada;
SELECT COUNT(*) AS total_saidas          FROM saidas;
SELECT COUNT(*) AS total_itens_saida     FROM itens_saida;

-- Posicao completa de estoque (via view)
SELECT * FROM vw_posicao_estoque;

-- Produtos com saldo inferior a 10 unidades (alerta de reposicao)
SELECT codigo_produto, nome_produto, categoria, saldo_atual
FROM vw_posicao_estoque
WHERE saldo_atual < 10
ORDER BY saldo_atual;
