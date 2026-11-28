-- ============================================================
-- 01_schemas.sql
-- Criação do banco de dados e das tabelas
-- Banco: pagamentos_recorrentes
-- ============================================================


-- ------------------------------------------------------------
-- 1. BANCO DE DADOS PAGAMENTOS_RECORRENTES
-- ------------------------------------------------------------

--  Banco de dados criado. A confuguração dos defaults permitem que todos os textos podem conter acentuações e sejam case insensitive
create database pagamentos_recorrentes
default char set utf8mb4
default collate utf8mb4_general_ci;

-- Abre o banco para uso
use pagamentos_recorrentes;


-- ------------------------------------------------------------
-- 2. TABELA CLIENTES
-- ------------------------------------------------------------

-- Cria a tabela clientes dentro do banco de dados
create table clientes (
	id int primary key auto_increment not null,
    nome varchar(125) not null,
    email varchar(125) not null unique,
    data_cadastro date default(current_date())
)default charset = utf8mb4;



-- ------------------------------------------------------------
-- 3. TABELA PLANOS
-- ------------------------------------------------------------

-- Cria a tabela planos dentro do banco de dados
create table planos(
	id int primary key auto_increment not null,
    nome varchar(20) not null default ("básico"),
    constraint chk_nome check(nome in("básico", "premium")),
    preco decimal(8,2) not null,
    constraint chk_preco check (preco > 0),
    periodicidade varchar(20) not null default("mensal"),
    constraint chk_periodicidade check(periodicidade in ("mensal", "anual"))
)default charset = utf8mb4;


-- ------------------------------------------------------------
-- 4. TABELA ASSINATURAS
-- ------------------------------------------------------------

-- Cria a tabela assinaturas dentro do banco de dados
create table assinaturas (
	id int primary key auto_increment not null,
    data_inicio date default(current_date()),
    id_cliente int not null,
    constraint fk_cliente
    foreign key (id_cliente) references clientes(id),
    id_plano int not null,
    constraint fk_plano
    foreign key (id_plano) references planos(id),
    data_fim date null,
    status varchar(20) not null default("ativa"),
    constraint chk_status check (status in ("ativa", "cancelada", "suspensa"))
)default charset = utf8mb4;


-- ------------------------------------------------------------
-- 5. TABELA PAGAMENTOS
-- ------------------------------------------------------------

-- Cria a tabela pagamentos dentro do banco de dados
create table pagamentos (
	id int primary key auto_increment not null,
	id_assinatura int not null,
    constraint fk_assinatura
    foreign key (id_assinatura) references assinaturas(id),
    valor decimal(8,2) not null,
    constraint chk_valor_pagamento check (valor > 0),
    data_tentativa date default(current_date()),
    data_vencimento date not null,
    data_pagamento date,
    status varchar(20) not null default("pendente"),
    constraint chk_status_pg check (status in ("pendente", "aprovado", "recusado")),
    constraint chk_data_pagamento check ((status = "aprovado" and data_pagamento is not null) or (status <> "aprovado" and data_pagamento is null))
)default charset = utf8mb4;