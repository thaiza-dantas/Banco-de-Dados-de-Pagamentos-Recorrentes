-- ============================================================
-- 02_seed.sql
-- Inserção dos dados dentro de cada tabela do banco de dados
-- Todos os dados são ficticios
-- Banco: pagamentos_recorrentes
-- ============================================================


-- ------------------------------------------------------------
-- 1. TABELA CLIENTES
-- ------------------------------------------------------------

-- Inserção de 100 cadastros de clientes contendo nome, email único e data do cadastro, que por padrão é a data atual, mas pode ser atribuída também
INSERT INTO clientes (nome, email, data_cadastro) VALUES
('Pedro Augusto', 'pedro.augusto01@email.com', '2026-01-05'),
('Mariana Costa', 'mariana.costa02@email.com', '2026-01-08'),
('Lucas Martins', 'lucas.martins03@email.com', '2026-01-12'),
('Ana Beatriz', 'ana.beatriz04@email.com', '2026-01-15'),
('Rafael Souza', 'rafael.souza05@email.com', '2026-01-19'),
('Camila Oliveira', 'camila.oliveira06@email.com', '2026-01-22'),
('Gabriel Santos', 'gabriel.santos07@email.com', '2026-01-25'),
('Juliana Ferreira', 'juliana.ferreira08@email.com', '2026-01-28'),
('Matheus Ribeiro', 'matheus.ribeiro09@email.com', '2026-01-30'),
('Isabela Carvalho', 'isabela.carvalho10@email.com', '2026-01-31'),

('Bruno Almeida', 'bruno.almeida11@email.com', '2026-02-02'),
('Larissa Gomes', 'larissa.gomes12@email.com', '2026-02-04'),
('Felipe Rocha', 'felipe.rocha13@email.com', '2026-02-07'),
('Beatriz Lima', 'beatriz.lima14@email.com', '2026-02-10'),
('Thiago Nunes', 'thiago.nunes15@email.com', '2026-02-13'),
('Amanda Barros', 'amanda.barros16@email.com', '2026-02-16'),
('Vinicius Mendes', 'vinicius.mendes17@email.com', '2026-02-18'),
('Leticia Dias', 'leticia.dias18@email.com', '2026-02-21'),
('Eduardo Castro', 'eduardo.castro19@email.com', '2026-02-24'),
('Sofia Moreira', 'sofia.moreira20@email.com', '2026-02-27'),

('Daniel Cardoso', 'daniel.cardoso21@email.com', '2026-03-01'),
('Renata Teixeira', 'renata.teixeira22@email.com', '2026-03-04'),
('Gustavo Correia', 'gustavo.correia23@email.com', '2026-03-07'),
('Bianca Mendes', 'bianca.mendes24@email.com', '2026-03-10'),
('André Lopes', 'andre.lopes25@email.com', '2026-03-13'),
('Carolina Freitas', 'carolina.freitas26@email.com', '2026-03-16'),
('Leonardo Vieira', 'leonardo.vieira27@email.com', '2026-03-19'),
('Isadora Monteiro', 'isadora.monteiro28@email.com', '2026-03-22'),
('Rodrigo Batista', 'rodrigo.batista29@email.com', '2026-03-25'),
('Manuela Azevedo', 'manuela.azevedo30@email.com', '2026-03-28'),

('Henrique Pires', 'henrique.pires31@email.com', '2026-04-02'),
('Clara Machado', 'clara.machado32@email.com', '2026-04-05'),
('Marcelo Farias', 'marcelo.farias33@email.com', '2026-04-08'),
('Luana Campos', 'luana.campos34@email.com', '2026-04-11'),
('Igor Santana', 'igor.santana35@email.com', '2026-04-14'),
('Vitória Rezende', 'vitoria.rezende36@email.com', '2026-04-17'),
('Caio Fernandes', 'caio.fernandes37@email.com', '2026-04-20'),
('Elisa Duarte', 'elisa.duarte38@email.com', '2026-04-23'),
('Murilo Tavares', 'murilo.tavares39@email.com', '2026-04-26'),
('Helena Peixoto', 'helena.peixoto40@email.com', '2026-04-29'),

('Samuel Andrade', 'samuel.andrade41@email.com', '2026-05-01'),
('Nathalia Cunha', 'nathalia.cunha42@email.com', '2026-05-04'),
('Otavio Melo', 'otavio.melo43@email.com', '2026-05-07'),
('Eduarda Moraes', 'eduarda.moraes44@email.com', '2026-05-10'),
('Vitor Hugo', 'vitor.hugo45@email.com', '2026-05-13'),
('Alice Fonseca', 'alice.fonseca46@email.com', '2026-05-16'),
('Diego Borges', 'diego.borges47@email.com', '2026-05-19'),
('Melissa Coelho', 'melissa.coelho48@email.com', '2026-05-22'),
('Arthur Neves', 'arthur.neves49@email.com', '2026-05-25'),
('Livia Guedes', 'livia.guedes50@email.com', '2026-05-28'),

('Enzo Cavalcante', 'enzo.cavalcante51@email.com', '2026-01-07'),
('Sarah Miranda', 'sarah.miranda52@email.com', '2026-01-11'),
('Alexandre Reis', 'alexandre.reis53@email.com', '2026-01-17'),
('Mirella Braga', 'mirella.braga54@email.com', '2026-01-23'),
('Davi Macedo', 'davi.macedo55@email.com', '2026-02-01'),
('Yasmin Paiva', 'yasmin.paiva56@email.com', '2026-02-06'),
('Nicolas Pinto', 'nicolas.pinto57@email.com', '2026-02-12'),
('Gabriela Lacerda', 'gabriela.lacerda58@email.com', '2026-02-19'),
('Pedro Henrique', 'pedro.henrique59@email.com', '2026-02-25'),
('Rebeca Moura', 'rebeca.moura60@email.com', '2026-02-28'),

('Joao Pedro', 'joao.pedro61@email.com', '2026-03-02'),
('Esther Nascimento', 'esther.nascimento62@email.com', '2026-03-06'),
('Ruan Carvalho', 'ruan.carvalho63@email.com', '2026-03-11'),
('Cecilia Antunes', 'cecilia.antunes64@email.com', '2026-03-15'),
('Miguel Xavier', 'miguel.xavier65@email.com', '2026-03-20'),
('Laura Siqueira', 'laura.siqueira66@email.com', '2026-03-24'),
('Bernardo Leal', 'bernardo.leal67@email.com', '2026-03-29'),
('Milena Torres', 'milena.torres68@email.com', '2026-04-01'),
('Heitor Ramos', 'heitor.ramos69@email.com', '2026-04-06'),
('Olivia Brito', 'olivia.brito70@email.com', '2026-04-10'),

('Francisco Dantas', 'francisco.dantas71@email.com', '2026-04-15'),
('Stella Queiroz', 'stella.queiroz72@email.com', '2026-04-19'),
('Ryan Martins', 'ryan.martins73@email.com', '2026-04-24'),
('Aline Pacheco', 'aline.pacheco74@email.com', '2026-04-28'),
('Luiz Felipe', 'luiz.felipe75@email.com', '2026-05-02'),
('Maitê Silveira', 'maite.silveira76@email.com', '2026-05-06'),
('Erick Lopes', 'erick.lopes77@email.com', '2026-05-11'),
('Brenda Figueiredo', 'brenda.figueiredo78@email.com', '2026-05-15'),
('Alexandre Martins', 'alexandre.martins79@email.com', '2026-05-20'),
('Nicole Vieira', 'nicole.vieira80@email.com', '2026-05-24'),

('Cauã Ribeiro', 'caua.ribeiro81@email.com', '2026-05-29'),
('Talita Moura', 'talita.moura82@email.com', '2026-06-01'),
('Benjamin Costa', 'benjamin.costa83@email.com', '2026-06-04'),
('Ana Clara', 'ana.clara84@email.com', '2026-06-07'),
('Lorenzo Almeida', 'lorenzo.almeida85@email.com', '2026-06-10'),
('Maria Eduarda', 'maria.eduarda86@email.com', '2026-06-13'),
('Anthony Souza', 'anthony.souza87@email.com', '2026-06-16'),
('Heloisa Martins', 'heloisa.martins88@email.com', '2026-06-19'),
('Theo Oliveira', 'theo.oliveira89@email.com', '2026-06-22'),
('Agatha Santos', 'agatha.santos90@email.com', '2026-06-25'),

('Danilo Ferreira', 'danilo.ferreira91@email.com', '2026-06-02'),
('Priscila Ribeiro', 'priscila.ribeiro92@email.com', '2026-06-05'),
('Renan Carvalho', 'renan.carvalho93@email.com', '2026-06-09'),
('Malu Fernandes', 'malu.fernandes94@email.com', '2026-06-12'),
('Cesar Almeida', 'cesar.almeida95@email.com', '2026-06-15'),
('Jade Barros', 'jade.barros96@email.com', '2026-06-18'),
('Ravi Nogueira', 'ravi.nogueira97@email.com', '2026-06-21'),
('Emanuelly Castro', 'emanuelly.castro98@email.com', '2026-06-24'),
('Breno Martins', 'breno.martins99@email.com', '2026-06-27'),
('Alana Costa', 'alana.costa100@email.com', '2026-06-30');


-- ------------------------------------------------------------
-- 2. TABELA PLANOS
-- ------------------------------------------------------------

-- Inserção dos tipos de planos, sendo eles divididos por básico e premium, com a periodicidade anual ou mensal
INSERT INTO planos (nome, preco, periodicidade) VALUES
('básico', 29.90, 'mensal'),
('básico', 299.00, 'anual'),
('premium', 59.90, 'mensal'),
('premium', 599.00, 'anual');


-- ------------------------------------------------------------
-- 3. TABELA ASSINATURAS
-- ------------------------------------------------------------

-- Inserção de 150 assinaturas, possuindo status de: cancelada, ativa ou suspensa.
-- Regra de negócio: um cliente pode possuir várias assinaturas ao longo do tempo, mas pode ter somente uma assinatura ativa por vez.
INSERT INTO assinaturas (id_cliente, id_plano, data_inicio, data_fim, status) VALUES
(1, 1, '2026-01-05', '2026-02-05', 'cancelada'),
(2, 2, '2026-01-07', '2026-02-07', 'cancelada'),
(3, 3, '2026-01-09', '2026-02-09', 'cancelada'),
(4, 4, '2026-01-11', '2026-02-11', 'cancelada'),
(5, 1, '2026-01-13', '2026-02-13', 'cancelada'),
(6, 2, '2026-01-15', '2026-02-15', 'cancelada'),
(7, 3, '2026-01-17', '2026-02-17', 'cancelada'),
(8, 4, '2026-01-19', '2026-02-19', 'cancelada'),
(9, 1, '2026-01-21', '2026-02-21', 'cancelada'),
(10, 2, '2026-01-23', '2026-02-23', 'cancelada'),
(11, 3, '2026-01-25', '2026-02-25', 'cancelada'),
(12, 4, '2026-01-27', '2026-02-27', 'cancelada'),
(13, 1, '2026-01-29', '2026-03-01', 'cancelada'),
(14, 2, '2026-01-31', '2026-03-03', 'cancelada'),
(15, 3, '2026-02-02', '2026-03-05', 'cancelada'),
(16, 4, '2026-02-04', '2026-03-07', 'cancelada'),
(17, 1, '2026-02-06', '2026-03-09', 'cancelada'),
(18, 2, '2026-02-08', '2026-03-11', 'cancelada'),
(19, 3, '2026-02-10', '2026-03-13', 'cancelada'),
(20, 4, '2026-02-12', '2026-03-15', 'cancelada'),
(21, 1, '2026-02-14', '2026-03-17', 'cancelada'),
(22, 2, '2026-02-16', '2026-03-19', 'cancelada'),
(23, 3, '2026-02-18', '2026-03-21', 'cancelada'),
(24, 4, '2026-02-20', '2026-03-23', 'cancelada'),
(25, 1, '2026-02-22', '2026-03-25', 'cancelada'),
(26, 2, '2026-02-24', '2026-03-27', 'cancelada'),
(27, 3, '2026-02-26', '2026-03-29', 'cancelada'),
(28, 4, '2026-02-28', '2026-03-31', 'cancelada'),
(29, 1, '2026-03-02', '2026-04-02', 'cancelada'),
(30, 2, '2026-03-04', '2026-04-04', 'cancelada'),
(31, 3, '2026-03-06', '2026-04-06', 'cancelada'),
(32, 4, '2026-03-08', '2026-04-08', 'cancelada'),
(33, 1, '2026-03-10', '2026-04-10', 'cancelada'),
(34, 2, '2026-03-12', '2026-04-12', 'cancelada'),
(35, 3, '2026-03-14', '2026-04-14', 'cancelada'),
(36, 4, '2026-03-16', '2026-04-16', 'cancelada'),
(37, 1, '2026-03-18', '2026-04-18', 'cancelada'),
(38, 2, '2026-03-20', '2026-04-20', 'cancelada'),
(39, 3, '2026-03-22', '2026-04-22', 'cancelada'),
(40, 4, '2026-03-24', '2026-04-24', 'cancelada'),
(41, 1, '2026-03-26', '2026-04-26', 'cancelada'),
(42, 2, '2026-03-28', '2026-04-28', 'cancelada'),
(43, 3, '2026-03-30', '2026-04-30', 'cancelada'),
(44, 4, '2026-04-01', '2026-05-01', 'cancelada'),
(45, 1, '2026-04-03', '2026-05-03', 'cancelada'),
(46, 2, '2026-04-05', '2026-05-05', 'cancelada'),
(47, 3, '2026-04-07', '2026-05-07', 'cancelada'),
(48, 4, '2026-04-09', '2026-05-09', 'cancelada'),
(49, 1, '2026-04-11', '2026-05-11', 'cancelada'),
(50, 2, '2026-04-13', '2026-05-13', 'cancelada');

INSERT INTO assinaturas
(id_cliente, id_plano, data_inicio, data_fim, status)
VALUES
(1, 3, '2026-02-06', NULL, 'ativa'),
(2, 4, '2026-02-08', NULL, 'ativa'),
(3, 1, '2026-02-10', NULL, 'ativa'),
(4, 2, '2026-02-12', NULL, 'ativa'),
(5, 3, '2026-02-14', NULL, 'ativa'),
(6, 4, '2026-02-16', NULL, 'ativa'),
(7, 1, '2026-02-18', NULL, 'ativa'),
(8, 2, '2026-02-20', NULL, 'ativa'),
(9, 3, '2026-02-22', NULL, 'ativa'),
(10, 4, '2026-02-24', NULL, 'ativa'),
(11, 1, '2026-02-26', NULL, 'ativa'),
(12, 2, '2026-02-28', NULL, 'ativa'),
(13, 3, '2026-03-02', NULL, 'ativa'),
(14, 4, '2026-03-04', NULL, 'ativa'),
(15, 1, '2026-03-06', NULL, 'ativa'),
(16, 2, '2026-03-08', NULL, 'ativa'),
(17, 3, '2026-03-10', NULL, 'ativa'),
(18, 4, '2026-03-12', NULL, 'ativa'),
(19, 1, '2026-03-14', NULL, 'ativa'),
(20, 2, '2026-03-16', NULL, 'ativa'),
(21, 3, '2026-03-18', NULL, 'ativa'),
(22, 4, '2026-03-20', NULL, 'ativa'),
(23, 1, '2026-03-22', NULL, 'ativa'),
(24, 2, '2026-03-24', NULL, 'ativa'),
(25, 3, '2026-03-26', NULL, 'ativa'),
(26, 4, '2026-03-28', NULL, 'ativa'),
(27, 1, '2026-03-30', NULL, 'ativa'),
(28, 2, '2026-04-01', NULL, 'ativa'),
(29, 3, '2026-04-03', NULL, 'ativa'),
(30, 4, '2026-04-05', NULL, 'ativa'),
(31, 1, '2026-04-07', NULL, 'ativa'),
(32, 2, '2026-04-09', NULL, 'ativa'),
(33, 3, '2026-04-11', NULL, 'ativa'),
(34, 4, '2026-04-13', NULL, 'ativa'),
(35, 1, '2026-04-15', NULL, 'ativa'),
(36, 2, '2026-04-17', NULL, 'ativa'),
(37, 3, '2026-04-19', NULL, 'ativa'),
(38, 4, '2026-04-21', NULL, 'ativa'),
(39, 1, '2026-04-23', NULL, 'ativa'),
(40, 2, '2026-04-25', NULL, 'ativa'),
(41, 3, '2026-04-27', NULL, 'ativa'),
(42, 4, '2026-04-29', NULL, 'ativa'),
(43, 1, '2026-05-01', NULL, 'ativa'),
(44, 2, '2026-05-03', NULL, 'ativa'),
(45, 3, '2026-05-05', NULL, 'ativa'),
(46, 4, '2026-05-07', NULL, 'ativa'),
(47, 1, '2026-05-09', NULL, 'ativa'),
(48, 2, '2026-05-11', NULL, 'ativa'),
(49, 3, '2026-05-13', NULL, 'ativa'),
(50, 4, '2026-05-15', NULL, 'ativa'),
(51, 1, '2026-01-10', NULL, 'ativa'),
(52, 2, '2026-01-15', NULL, 'ativa'),
(53, 3, '2026-01-20', NULL, 'ativa'),
(54, 4, '2026-01-25', NULL, 'ativa'),
(55, 1, '2026-02-01', NULL, 'ativa'),
(56, 2, '2026-02-05', NULL, 'ativa'),
(57, 3, '2026-02-10', NULL, 'ativa'),
(58, 4, '2026-02-15', NULL, 'ativa'),
(59, 1, '2026-02-20', NULL, 'ativa'),
(60, 2, '2026-02-25', NULL, 'ativa'),
(61, 3, '2026-03-01', NULL, 'ativa'),
(62, 4, '2026-03-05', NULL, 'ativa'),
(63, 1, '2026-03-10', NULL, 'ativa'),
(64, 2, '2026-03-15', NULL, 'ativa'),
(65, 3, '2026-03-20', NULL, 'ativa'),
(66, 4, '2026-03-25', NULL, 'ativa'),
(67, 1, '2026-04-01', NULL, 'ativa'),
(68, 2, '2026-04-05', NULL, 'ativa'),
(69, 3, '2026-04-10', NULL, 'ativa'),
(70, 4, '2026-04-15', NULL, 'ativa'),
(71, 1, '2026-04-20', NULL, 'ativa'),
(72, 2, '2026-04-25', NULL, 'ativa'),
(73, 3, '2026-05-01', NULL, 'ativa'),
(74, 4, '2026-05-05', NULL, 'ativa'),
(75, 1, '2026-05-10', NULL, 'ativa'),
(76, 2, '2026-05-15', NULL, 'ativa'),
(77, 3, '2026-05-20', NULL, 'ativa'),
(78, 4, '2026-05-25', NULL, 'ativa'),
(79, 1, '2026-06-01', NULL, 'ativa'),
(80, 2, '2026-06-05', NULL, 'ativa'),
(81, 3, '2026-01-12', NULL, 'suspensa'),
(82, 4, '2026-01-18', NULL, 'suspensa'),
(83, 1, '2026-01-24', NULL, 'suspensa'),
(84, 2, '2026-02-02', NULL, 'suspensa'),
(85, 3, '2026-02-08', NULL, 'suspensa'),
(86, 4, '2026-02-14', NULL, 'suspensa'),
(87, 1, '2026-02-20', NULL, 'suspensa'),
(88, 2, '2026-02-26', NULL, 'suspensa'),
(89, 3, '2026-03-04', NULL, 'suspensa'),
(90, 4, '2026-03-10', NULL, 'suspensa'),
(91, 1, '2026-03-16', NULL, 'suspensa'),
(92, 2, '2026-03-22', NULL, 'suspensa'),
(93, 3, '2026-03-28', NULL, 'suspensa'),
(94, 4, '2026-04-03', NULL, 'suspensa'),
(95, 1, '2026-04-09', NULL, 'suspensa'),
(96, 2, '2026-04-15', NULL, 'suspensa'),
(97, 3, '2026-04-21', NULL, 'suspensa'),
(98, 4, '2026-04-27', NULL, 'suspensa'),
(99, 1, '2026-05-03', NULL, 'suspensa'),
(100, 2, '2026-05-09', NULL, 'suspensa');


-- ------------------------------------------------------------
-- 3. TABELA PAGAMENTOS
-- ------------------------------------------------------------

-- Inserção de 600 dados de pagamentos através dos dados anteriormente fornecidos nas tabelas anteriores
INSERT INTO pagamentos
(id_assinatura, valor, data_tentativa, data_vencimento, data_pagamento, status)

SELECT
    a.id,
    pl.preco,

    DATE_ADD(
        a.data_inicio,
        INTERVAL
        CASE
            WHEN a.status IN ('cancelada', 'suspensa')
                THEN (n.tentativa - 1) * 7
            ELSE (n.tentativa - 1) * 30
        END DAY
    ),

    DATE_ADD(
        DATE_ADD(
            a.data_inicio,
            INTERVAL
            CASE
                WHEN a.status IN ('cancelada', 'suspensa')
                    THEN (n.tentativa - 1) * 7
                ELSE (n.tentativa - 1) * 30
            END DAY
        ),
        INTERVAL 5 DAY
    ),

    CASE
        WHEN MOD((a.id - 1) * 4 + (n.tentativa - 1), 20) BETWEEN 7 AND 19
        THEN DATE_ADD(
            DATE_ADD(
                a.data_inicio,
                INTERVAL
                CASE
                    WHEN a.status IN ('cancelada', 'suspensa')
                        THEN (n.tentativa - 1) * 7
                    ELSE (n.tentativa - 1) * 30
                END DAY
            ),
            INTERVAL 1 DAY
        )
        ELSE NULL
    END,

    CASE
        WHEN MOD((a.id - 1) * 4 + (n.tentativa - 1), 20) BETWEEN 0 AND 2
            THEN 'pendente'
        WHEN MOD((a.id - 1) * 4 + (n.tentativa - 1), 20) BETWEEN 3 AND 6
            THEN 'recusado'
        ELSE 'aprovado'
    END

FROM assinaturas a

INNER JOIN planos pl
    ON a.id_plano = pl.id

CROSS JOIN (
    SELECT 1 AS tentativa
    UNION ALL SELECT 2
    UNION ALL SELECT 3
    UNION ALL SELECT 4
) n

ORDER BY a.id, n.tentativa;