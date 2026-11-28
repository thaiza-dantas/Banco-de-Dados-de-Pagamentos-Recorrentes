# Pagamentos Recorrentes: modelagem, qualidade e análise de dados em SQL

> **Status: em andamento.** Banco, dados, exploração e primeiros indicadores (incluindo MRR) estão prontos. A investigação de qualidade está em andamento. Inadimplência, churn e o dashboard em Power BI são as próximas etapas.

## Sobre o projeto

Projeto de portfólio que simula o banco de dados de um serviço por assinatura, no estilo de produtos digitais com cobrança recorrente. O objetivo é praticar o ciclo completo de trabalho com dados:

**modelar → popular → explorar → validar a qualidade → calcular indicadores → visualizar → documentar**

Todos os dados são **fictícios**, criados por mim para este projeto.

## Tecnologias

| Ferramenta | Uso |
|---|---|
| MySQL 8 | Banco de dados |
| MySQL Workbench | Execução e teste das consultas |
| VS Code | Organização dos scripts |
| Git / GitHub | Versionamento e documentação |
| Power BI | Dashboard (etapa planejada) |

## Modelo de dados

O banco `pagamentos_recorrentes` tem quatro tabelas:

```mermaid
erDiagram
    CLIENTES ||--o{ ASSINATURAS : possui
    PLANOS ||--o{ ASSINATURAS : "é contratado em"
    ASSINATURAS ||--o{ PAGAMENTOS : gera

    CLIENTES {
        int id PK
        varchar nome
        varchar email UK
        date data_cadastro
    }
    PLANOS {
        int id PK
        varchar nome
        decimal preco
        varchar periodicidade
    }
    ASSINATURAS {
        int id PK
        int id_cliente FK
        int id_plano FK
        date data_inicio
        date data_fim
        varchar status
    }
    PAGAMENTOS {
        int id PK
        int id_assinatura FK
        decimal valor
        date data_tentativa
        date data_vencimento
        date data_pagamento
        varchar status
    }
```

### Regras de integridade (constraints)

- `clientes.email` é único.
- `planos.nome` aceita apenas `básico` ou `premium`; `periodicidade` aceita apenas `mensal` ou `anual`; `preco` deve ser maior que zero.
- `assinaturas.status` aceita apenas `ativa`, `cancelada` ou `suspensa`.
- `pagamentos.status` aceita apenas `pendente`, `aprovado` ou `recusado`; `valor` deve ser maior que zero.
- Em `pagamentos`, um pagamento **aprovado** exige `data_pagamento`, e um pagamento **não aprovado** não pode ter `data_pagamento`.
- Chaves estrangeiras ligam assinaturas a clientes e planos, e pagamentos a assinaturas.

### Regra de negócio

Um cliente pode ter várias assinaturas ao longo do tempo, mas somente uma assinatura ativa por vez.

## Estrutura do repositório

```
├── 01_schemas.sql           # Criação do banco e das 4 tabelas (estrutura final)
├── 02_seed.sql              # Inserção dos dados fictícios
├── 03_exploracao.sql        # Consultas de exploração e indicadores
├── 04_qualidade_dados.sql   # Consultas de verificação de qualidade
└── README.md
```

## Como executar

1. Tenha o MySQL 8 instalado e um servidor em execução.
2. Execute os scripts **nesta ordem**, em um servidor onde o banco ainda não existe:

```bash
mysql -u root -p < 01_schemas.sql
mysql -u root -p < 02_seed.sql
mysql -u root -p pagamentos_recorrentes < 03_exploracao.sql
mysql -u root -p pagamentos_recorrentes < 04_qualidade_dados.sql
```

Também é possível abrir cada arquivo no MySQL Workbench (*File > Open SQL Script*) e executar.

## Dados fictícios

| Tabela | Registros | Observação |
|---|---|---|
| `clientes` | 100 | Cadastros entre janeiro e junho de 2026 |
| `planos` | 4 | Básico e Premium, cada um mensal e anual |
| `assinaturas` | 150 | 50 canceladas, 80 ativas e 20 suspensas |
| `pagamentos` | 600 | 4 tentativas por assinatura, geradas por um `INSERT ... SELECT` a partir das assinaturas e planos |

Os pagamentos não foram digitados um a um: o `02_seed.sql` os gera com `CROSS JOIN`, `CASE` e funções de data (`DATE_ADD`, `MOD`), distribuindo os status entre `pendente`, `recusado` e `aprovado`.

## O que já foi feito

- [x] **Modelagem:** quatro tabelas, relacionamentos e constraints
- [x] **Popular o banco:** clientes, planos, assinaturas e pagamentos fictícios
- [x] **Explorar os dados:** contagens, agrupamentos e junções (`GROUP BY`, `HAVING`, `JOIN`, `CASE`, subconsultas)
- [x] **Indicadores iniciais:** receita aprovada, receita recebida por mês, **MRR** (total e por plano), taxa de aprovação, pagamentos recusados por plano, clientes ativos, cancelamentos por mês e adesão por plano

### Perguntas respondidas em `03_exploracao.sql`

- Quantos registros existem em cada tabela?
- Quantas assinaturas existem por status?
- Quantos clientes têm mais de uma assinatura?
- Quantos pagamentos e quanto dinheiro existem em cada status?
- Quanto a empresa recebeu em pagamentos aprovados?
- Qual a receita recebida por mês?
- Qual o MRR atual, e quanto cada plano contribui para ele?
- Qual a taxa de aprovação dos pagamentos?
- Quais planos têm mais pagamentos recusados?
- Qual plano tem maior adesão?
- Quantos clientes têm assinatura ativa e quantas assinaturas foram canceladas, por mês e ano?

## Indicadores: decisões de cálculo

### Receita de caixa × MRR

São duas medidas diferentes, e o projeto calcula as duas:

- **Receita recebida por mês (caixa):** soma os pagamentos aprovados pela `data_pagamento`. Mostra *quando o dinheiro entrou*. Um cliente de plano anual faz o mês em que pagou parecer muito maior que os outros.
- **MRR (receita recorrente mensal):** soma o valor mensal de cada assinatura ativa. Um plano anual entra como `preço ÷ 12`. Mostra *quanto a base atual rende por mês*, na mesma escala para planos mensais e anuais.

### Critérios adotados

- O MRR considera apenas assinaturas com status `ativa`. Assinaturas `suspensa` ficam de fora porque não estão gerando receita no momento.
- **Validação cruzada:** pelo desenho do seed, as 80 assinaturas ativas se dividem igualmente entre os 4 planos (20 em cada). Com isso, o MRR esperado é de **R$ 3.292,67**, valor que serve para conferir o resultado da consulta.

## Problemas encontrados e correções

| Problema | Como foi corrigido |
|---|---|
| Uma consulta chamada "MRR" somava o dinheiro recebido no mês, ou seja, era receita de caixa | Renomeada para "receita recebida por mês"; o MRR de verdade foi criado à parte, normalizando planos anuais |
| A contagem de assinaturas canceladas usava `COUNT(DISTINCT id_cliente)`, que conta clientes e não assinaturas | Trocada por `COUNT(*)` |
| Agrupamentos por `nome` poderiam juntar clientes diferentes com o mesmo nome | Agrupamentos passaram a usar o `id` como chave |
| Comentários SQL escritos como `--texto` (sem espaço) geram erro no MySQL | Comentários ajustados para `-- texto` |

## Em andamento: investigação de qualidade

O arquivo `04_qualidade_dados.sql` verifica:

- pagamentos ligados a assinaturas inexistentes;
- pagamentos aprovados sem data de pagamento;
- pagamentos com valor diferente do preço do plano;
- clientes com mais de uma assinatura ativa;
- tentativas de pagamento duplicadas.

> **Observação:** parte dessas verificações já é garantida pelas constraints e chaves estrangeiras do schema, então é esperado que retornem zero linhas. Elas servem para **confirmar** a integridade. As inconsistências que as constraints não impedem (relações entre datas e coerência entre plano e cobrança) ainda serão investigadas.

## Próximos passos

- [ ] Investigar inconsistências que as constraints não cobrem, por exemplo:
  - datas de assinatura anteriores à data de cadastro do cliente;
  - coerência entre a periodicidade do plano e o intervalo entre cobranças;
- [ ] Documentar cada problema encontrado: como foi detectado, qual o impacto e como seria corrigido
- [ ] Completar os indicadores:
  - taxa de inadimplência: pagamentos pendentes vencidos em relação ao total cobrado;
  - receita por plano (adesão e recusas já estão feitas);
  - taxa de *churn*: cancelamentos em relação à base de assinaturas (a contagem por mês já está feita)
- [ ] Tornar o `01_schemas.sql` reexecutável sem erro
- [ ] Criar o dashboard em Power BI conectado ao MySQL
- [ ] Adicionar prints do dashboard e a seção de resultados neste README

## Resultados

*Serão adicionados após a conclusão dos indicadores restantes e do dashboard.*

## Uso de IA no projeto

Usei IA como apoio de estudo para organizar o roteiro do projeto, tirar dúvidas de conceitos (como `HAVING`, `JOIN` e MRR), revisar as consultas e ajudar a redigir esta documentação. As consultas foram escritas por mim, e conferi os resultados comparando com o que sei sobre os dados inseridos no seed, como as contagens por status, por cliente e o MRR esperado. Alguns dos problemas listados acima surgiram justamente dessa revisão crítica.

## Autora

**Thaiza**: [GitHub](https://github.com/thaiza-dantas)