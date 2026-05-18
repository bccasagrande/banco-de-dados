-- ============================================
-- ATIVIDADE 01 - Banco de Dados RH
-- ============================================

-- Criando o banco de dados
CREATE DATABASE IF NOT EXISTS db_rh;
USE db_rh;

-- Criando a tabela com 5 atributos
CREATE TABLE IF NOT EXISTS colaboradores (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    cargo         VARCHAR(80)  NOT NULL,
    departamento  VARCHAR(80)  NOT NULL,
    salario       DECIMAL(10,2) NOT NULL,
    data_admissao DATE NOT NULL
);

-- Inserindo 6 colaboradores
INSERT INTO colaboradores (nome, cargo, departamento, salario, data_admissao) VALUES
('Ana Lima',        'Analista de RH',        'Recursos Humanos', 3200.00, '2021-03-15'),
('Bruno Souza',     'Assistente Financeiro', 'Financeiro',       1800.00, '2022-07-01'),
('Carla Mendes',    'Desenvolvedora',        'TI',               5500.00, '2020-11-20'),
('Daniel Rocha',    'Estagiário',            'Marketing',        1200.00, '2023-02-10'),
('Eliana Ferreira', 'Gerente de Projetos',   'TI',               8000.00, '2019-05-30'),
('Felipe Santos',   'Designer',             'Marketing',        2800.00, '2022-01-18');

-- SELECT: salário MAIOR que 2000
SELECT * FROM colaboradores
WHERE salario > 2000;

-- SELECT: salário MENOR que 2000
SELECT * FROM colaboradores
WHERE salario < 2000;

-- UPDATE: atualizando o salário do Bruno
UPDATE colaboradores
SET salario = 2100.00,
    cargo   = 'Assistente Financeiro Pleno'
WHERE id = 2;