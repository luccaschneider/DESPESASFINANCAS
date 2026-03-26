-- ============================================================
-- Script de criação e população do banco de dados
-- Projeto: Despesas & Receitas - Univates GCS 2026/A
-- ============================================================

-- Criar banco (execute antes de conectar)
-- CREATE DATABASE despesas_receitas;

-- ── Tabela usuário ──────────────────────────────────────────
CREATE TABLE IF NOT EXISTS usuario (
    id        SERIAL PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    login     VARCHAR(50)  NOT NULL UNIQUE,
    senha     VARCHAR(255) NOT NULL,
    situacao  VARCHAR(20)  NOT NULL CHECK (situacao IN ('ATIVO','INATIVO'))
);

-- ── Tabela lançamento ───────────────────────────────────────
CREATE TABLE IF NOT EXISTS lancamento (
    id               SERIAL PRIMARY KEY,
    descricao        VARCHAR(200) NOT NULL,
    data_lancamento  DATE         NOT NULL,
    valor            NUMERIC(10,2) NOT NULL,
    tipo_lancamento  VARCHAR(20)  NOT NULL CHECK (tipo_lancamento IN ('RECEITA','DESPESA')),
    situacao         VARCHAR(20)  NOT NULL CHECK (situacao IN ('PENDENTE','PAGO','CANCELADO'))
);

-- ── Dados: usuário ──────────────────────────────────────────
INSERT INTO usuario (nome, login, senha, situacao) VALUES
    ('Administrador', 'admin', 'admin123', 'ATIVO');

-- ── Dados: lançamentos (10 registros) ──────────────────────
INSERT INTO lancamento (descricao, data_lancamento, valor, tipo_lancamento, situacao) VALUES
    ('Salário mensal',              '2026-01-05', 5500.00, 'RECEITA', 'PAGO'),
    ('Aluguel apartamento',         '2026-01-10', 1200.00, 'DESPESA', 'PAGO'),
    ('Freelance desenvolvimento',   '2026-01-15', 800.00,  'RECEITA', 'PAGO'),
    ('Supermercado',                '2026-01-18', 430.50,  'DESPESA', 'PAGO'),
    ('Conta de energia',            '2026-01-20', 180.00,  'DESPESA', 'PAGO'),
    ('Plano de saúde',              '2026-01-22', 320.00,  'DESPESA', 'PAGO'),
    ('Venda de equipamento usado',  '2026-02-01', 650.00,  'RECEITA', 'PAGO'),
    ('Internet banda larga',        '2026-02-05', 99.90,   'DESPESA', 'PENDENTE'),
    ('Consultoria TI',              '2026-02-10', 1200.00, 'RECEITA', 'PENDENTE'),
    ('Manutenção veículo',          '2026-02-15', 560.00,  'DESPESA', 'PENDENTE');
