-- ================================================
-- Script de Configuração do Banco de Dados
-- Banco: Fox
-- ================================================

-- 1. Criar o banco de dados Fox
CREATE DATABASE IF NOT EXISTS Fox 
CHARACTER SET utf8mb4 
COLLATE utf8mb4_unicode_ci;

-- 2. Usar o banco de dados
USE Fox;

-- 3. A tabela status_checks será criada automaticamente pelo backend
-- Mas se quiser criar manualmente, use:

CREATE TABLE IF NOT EXISTS status_checks (
    id VARCHAR(36) PRIMARY KEY COMMENT 'UUID do registro',
    client_name VARCHAR(255) NOT NULL COMMENT 'Nome do cliente',
    timestamp DATETIME NOT NULL COMMENT 'Data e hora do registro',
    INDEX idx_timestamp (timestamp)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Verificar se a tabela foi criada
SHOW TABLES;

-- 5. Ver estrutura da tabela
DESCRIBE status_checks;

-- ================================================
-- Queries Úteis para Teste
-- ================================================

-- Inserir um registro de teste
INSERT INTO status_checks (id, client_name, timestamp) 
VALUES (UUID(), 'Cliente Teste', NOW());

-- Listar todos os registros
SELECT * FROM status_checks ORDER BY timestamp DESC;

-- Contar registros
SELECT COUNT(*) as total FROM status_checks;

-- Limpar todos os registros (use com cuidado!)
-- TRUNCATE TABLE status_checks;

-- ================================================
-- Informações de Conexão
-- ================================================
-- Host: 127.0.0.1
-- Porta: 3306
-- Usuário: root
-- Senha: 14092002
-- Banco: Fox
-- ================================================
