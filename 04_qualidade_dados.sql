-- ============================================================
-- 04_qualidade_dados.sql
-- Verificação da integridade e consistência dos dados
-- Banco: pagamentos_recorrentes
-- ============================================================


use pagamentos_recorrentes;


--Existem pagamentos vinculados a assinaturas inexistentes?
SELECT pg.id, pg.id_assinatura
FROM pagamentos pg
LEFT JOIN assinaturas a
    ON pg.id_assinatura = a.id
WHERE a.id IS NULL;


--Existem pagamentos aprovados sem data de pagamento?
SELECT id, id_assinatura, status, data_pagamento
FROM pagamentos
WHERE status = 'aprovado'
AND data_pagamento IS NULL;


--Existem pagamentos com valor diferente do preço do plano contratado?
SELECT
    pg.id,
    pg.valor,
    pl.preco
FROM pagamentos pg
JOIN assinaturas a ON pg.id_assinatura = a.id
JOIN planos pl ON a.id_plano = pl.id
WHERE pg.valor <> pl.preco;


--Existem clientes com mais de uma assinatura ativa?
SELECT
    id_cliente,
    COUNT(*) AS total_ativas
FROM assinaturas
WHERE status = 'ativa'
GROUP BY id_cliente
HAVING COUNT(*) > 1;


--Existem tentativas de pagamento duplicadas?
SELECT
    id_assinatura,
    data_tentativa,
    COUNT(*) AS quantidade
FROM pagamentos
GROUP BY id_assinatura, data_tentativa
HAVING COUNT(*) > 1;

