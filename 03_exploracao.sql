-- ============================================================
-- 03_exploracao.sql
-- Exploração dos dados e primeiros indicadores
-- Banco: pagamentos_recorrentes
-- ============================================================

use pagamentos_recorrentes;


-- ------------------------------------------------------------
-- 1. CONHECENDO AS TABELAS
-- ------------------------------------------------------------

-- Visualizar o conteúdo de cada tabela
select * from planos;
select * from assinaturas;
select * from pagamentos;
select * from clientes;


-- Quantas linhas tem cada tabela?
select count(*) as linhas_planos
from planos;

select count(*) as linhas_assinaturas
from assinaturas;

select count(*) as linhas_pagamentos
from pagamentos;

select count(*) as linhas_clientes
from clientes;


-- ------------------------------------------------------------
-- 2. CLIENTES E ASSINATURAS
-- ------------------------------------------------------------

-- Quantas assinaturas existem por status?
select status, count(*) as total_assinaturas
from assinaturas
group by status;


-- Quantos clientes têm mais de uma assinatura?
select count(*) as clientes_com_multiplas_assinaturas
from (
    select id_cliente
    from assinaturas
    group by id_cliente
    having count(*) > 1
) as clientes_multiplas;


-- Quantas assinaturas cada cliente possui?
select c.id, c.nome as nome_cliente, count(*) as total_assinaturas
from assinaturas a
join clientes c
    on c.id = a.id_cliente
group by c.id, c.nome;


-- Quantos clientes possuem assinatura ativa?
select count(distinct id_cliente) as clientes_ativos
from assinaturas
where status = 'ativa';


-- Quantas assinaturas foram canceladas?
select count(*) as assinaturas_canceladas
from assinaturas
where status = 'cancelada';


-- Quantas assinaturas foram canceladas por mês e ano?
select
    year(data_fim) as ano,
    month(data_fim) as mes,
    count(*) as assinaturas_canceladas
from assinaturas
where status = 'cancelada'
group by year(data_fim), month(data_fim)
order by ano, mes;


-- ------------------------------------------------------------
-- 3. PLANOS
-- ------------------------------------------------------------

-- Qual plano possui maior adesão?
select
    pl.nome,
    pl.periodicidade,
    count(a.id) as total_assinaturas
from planos pl
left join assinaturas a
    on pl.id = a.id_plano
group by pl.id, pl.nome, pl.periodicidade
order by total_assinaturas desc;


-- Quais planos apresentam mais pagamentos recusados?
select
    pl.nome as plano,
    pl.periodicidade as periodicidade,
    sum(case when pg.status = 'recusado' then 1 else 0 end) as qtd_pagamentos_recusados
from planos pl
join assinaturas a
    on pl.id = a.id_plano
join pagamentos pg
    on pg.id_assinatura = a.id
group by pl.id, pl.nome, pl.periodicidade
order by qtd_pagamentos_recusados desc;


-- ------------------------------------------------------------
-- 4. PAGAMENTOS
-- ------------------------------------------------------------

-- Quantos pagamentos existem em cada status?
select status, count(*) as qtd_pagamentos
from pagamentos
group by status;


-- Quanto dinheiro existe em cada status de pagamento?
select status, sum(valor) as valor_total
from pagamentos
group by status;


-- Qual é a taxa de aprovação dos pagamentos?
select
    count(*) as total_pagamentos,
    sum(case when status = 'aprovado' then 1 else 0 end) as pagamentos_aprovados,
    round(
        sum(case when status = 'aprovado' then 1 else 0 end) / count(*) * 100, 2
    ) as percentual_aprovacao
from pagamentos;


-- ------------------------------------------------------------
-- 5. RECEITA
-- ------------------------------------------------------------

-- Quanto a empresa recebeu em pagamentos aprovados?
select sum(valor) as total_pagamentos_aprovados
from pagamentos
where status = 'aprovado'
  and data_pagamento is not null;


-- Qual é a receita recebida por mês? (receita de CAIXA: quando o dinheiro entrou)
select
    year(data_pagamento) as ano,
    month(data_pagamento) as mes,
    sum(valor) as receita_recebida_mensal
from pagamentos
where status = 'aprovado'
  and data_pagamento is not null
group by year(data_pagamento), month(data_pagamento)
order by ano, mes;


-- Qual é o MRR (receita recorrente mensal) atual?
-- Considera apenas assinaturas ATIVAS. Plano anual vale preco / 12 por mês.
-- Assinaturas suspensas ficam de fora porque não estão gerando receita no momento.
select
    round(
        sum(
            case
                when pl.periodicidade = 'anual' then pl.preco / 12
                else pl.preco
            end
        ), 2
    ) as mrr
from assinaturas a
join planos pl
    on pl.id = a.id_plano
where a.status = 'ativa';


-- Quanto cada plano contribui para o MRR?
select
    pl.nome as plano,
    pl.periodicidade,
    count(*) as assinaturas_ativas,
    round(
        sum(
            case
                when pl.periodicidade = 'anual' then pl.preco / 12
                else pl.preco
            end
        ), 2
    ) as mrr_do_plano
from assinaturas a
join planos pl
    on pl.id = a.id_plano
where a.status = 'ativa'
group by pl.id, pl.nome, pl.periodicidade
order by mrr_do_plano desc;


-- ------------------------------------------------------------
-- 6. PRIMEIRA CHECAGEM DE CONSISTÊNCIA
-- ------------------------------------------------------------

-- Existem pagamentos com valor diferente do preço do plano?
select count(*) as qtd_valores_diferentes
from pagamentos pg
join assinaturas a
    on pg.id_assinatura = a.id
join planos pl
    on a.id_plano = pl.id
where pg.valor <> pl.preco;