-- ============================================
-- ATIVIDADE 03 - Banco de Dados Escola
-- ============================================

-- Criando o banco de dados
CREATE DATABASE IF NOT EXISTS db_escola;
USE db_escola;

-- Criando a tabela com 5 atributos
CREATE TABLE IF NOT EXISTS estudantes (
    id              INT AUTO_INCREMENT PRIMARY KEY,
    nome            VARCHAR(100)  NOT NULL,
    turma           VARCHAR(20)   NOT NULL,
    nota            DECIMAL(4,2)  NOT NULL,
    frequencia      DECIMAL(5,2)  NOT NULL,
    data_nascimento DATE          NOT NULL
);

-- Inserindo 10 estudantes
INSERT INTO estudantes (nome, turma, nota, frequencia, data_nascimento) VALUES
('Alice Barbosa',   '3A', 9.50,  95.00, '2007-04-12'),
('Pedro Oliveira',  '3A', 6.80,  88.00, '2007-08-23'),
('Mariana Costa',   '3B', 4.20,  70.00, '2008-01-05'),
('Lucas Fernandes', '3B', 7.50,  92.00, '2007-11-17'),
('Sophia Ribeiro',  '3A', 8.90,  98.00, '2007-06-30'),
('Gabriel Alves',   '3C', 5.10,  65.00, '2008-03-22'),
('Isabella Nunes',  '3C', 7.00,  80.00, '2007-09-14'),
('Mateus Carvalho', '3B', 3.75,  55.00, '2008-07-08'),
('Laura Pereira',   '3A', 9.10, 100.00, '2007-12-01'),
('Enzo Martins',    '3C', 6.50,  75.00, '2008-05-19');

-- SELECT: nota MAIOR que 7.0
SELECT * FROM estudantes
WHERE nota > 7.0;

-- SELECT: nota MENOR que 7.0
SELECT * FROM estudantes
WHERE nota < 7.0;

-- UPDATE: atualizando nota da Mariana
UPDATE estudantes
SET nota       = 6.00,
    frequencia = 78.00
WHERE id = 3;