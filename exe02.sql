-- ============================================
-- ATIVIDADE 02 - Banco de Dados E-commerce
-- ============================================

-- Criando o banco de dados
CREATE DATABASE IF NOT EXISTS db_ecommerce;
USE db_ecommerce;

-- Criando a tabela com 5 atributos
CREATE TABLE IF NOT EXISTS produtos (
    id        INT AUTO_INCREMENT PRIMARY KEY,
    nome      VARCHAR(120)  NOT NULL,
    categoria VARCHAR(80)   NOT NULL,
    preco     DECIMAL(10,2) NOT NULL,
    estoque   INT           NOT NULL,
    descricao VARCHAR(255)
);

-- Inserindo 10 produtos
INSERT INTO produtos (nome, categoria, preco, estoque, descricao) VALUES
('Smartphone Galaxy A55',  'Eletrônicos', 1299.90,  50, 'Celular Android 128GB'),
('Fone Bluetooth',         'Eletrônicos',  189.90, 120, 'Sem fio, cancelamento de ruído'),
('Notebook Lenovo',        'Eletrônicos', 3499.00,  20, 'i5 8GB RAM 256GB SSD'),
('Mochila Executiva',      'Acessórios',   159.90, 200, 'Impermeável para notebook'),
('Mouse Gamer RGB',        'Periféricos',  299.90,  80, '12000 DPI com RGB'),
('Teclado Mecânico',       'Periféricos',  450.00,  60, 'Switch blue ABNT2'),
('Carregador Turbo 65W',   'Acessórios',    89.90, 300, 'Universal USB-C'),
('Monitor 24 Full HD',     'Eletrônicos', 1100.00,  35, 'IPS 75Hz HDMI'),
('Webcam 1080p',           'Periféricos',  320.00,  90, 'Com microfone embutido'),
('Suporte para Notebook',  'Acessórios',    75.00, 150, 'Ergonômico ajustável');

-- SELECT: preço MAIOR que 500
SELECT * FROM produtos
WHERE preco > 500;

-- SELECT: preço MENOR que 500
SELECT * FROM produtos
WHERE preco < 500;

-- UPDATE: atualizando o preço do Smartphone
UPDATE produtos
SET preco   = 1199.90,
    estoque = 45
WHERE id = 1;