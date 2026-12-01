-- =====================================================================
-- Projeto : Análise de Dados AgroTech (repositório analise_de_dados_agrotech)
-- Arquivo : analise_agrotech.sql
-- SGBD    : MySQL 8.x (testado também com a lógica equivalente em SQLite)
-- Conteúdo:
--   1. Criação do banco e da tabela
--   2. Carga dos dados (50 registros válidos + 25 registros com problemas)
--   3. Tratamento de dados  (10 questões)
--   4. Relatório gerencial  (10 consultas)
--   5. KPIs                 (10 consultas)
-- Execução: rodar o arquivo inteiro, de cima para baixo, em um banco novo.
-- =====================================================================

-- Necessário para permitir UPDATE/DELETE com WHERE que não usa a chave primária
SET SQL_SAFE_UPDATES = 0;


-- =====================================================================
-- 1. CRIAÇÃO DO BANCO E DA TABELA
-- =====================================================================
CREATE DATABASE IF NOT EXISTS agropecuaria_db;
USE agropecuaria_db;

DROP TABLE IF EXISTS tb_vendas;

CREATE TABLE tb_vendas (
    id             INT PRIMARY KEY,
    produto        VARCHAR(100),
    categoria      VARCHAR(50),
    fornecedor     VARCHAR(100),
    estado         VARCHAR(50),
    quantidade     INT,
    valor_unitario DECIMAL(10,2),
    data_venda     DATE,
    estoque        BOOLEAN
);


-- =====================================================================
-- 2. CARGA DOS DADOS
-- =====================================================================

-- 2.1 Registros válidos (ids 1 a 50)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(1, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-01-10', true),
(2, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-01-15', true),
(3, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-01-18', true),
(4, 'Fertilizante NPK', 'Fertilizantes', 'AgroMax', 'GO', 50, 320.75, '2025-01-22', false),
(5, 'Herbicida ForteMax', 'Defensivos', 'BioPlant', 'MS', 30, 450.00, '2025-01-25', true),
(6, 'Calcário Agrícola', 'Minerais', 'Solo Forte', 'PR', 300, 45.90, '2025-01-27', true),
(7, 'Semente de Trigo', 'Sementes', 'AgroSul', 'RS', 90, 99.99, '2025-02-01', false),
(8, 'Inseticida Power', 'Defensivos', 'Campo Verde', 'MT', 25, 599.00, '2025-02-03', true),
(9, 'Farelo de Soja', 'Rações', 'NutriCampo', 'SC', 110, 76.50, '2025-02-05', true),
(10, 'Adubo Orgânico', 'Fertilizantes', 'BioPlant', 'SP', 60, 180.00, '2025-02-08', true),
(11, 'Milheto', 'Sementes', 'AgroSul', 'GO', 70, 88.80, '2025-02-10', false),
(12, 'Sal Mineral Bovino', 'Minerais', 'NutriCampo', 'MG', 95, 67.40, '2025-02-12', true),
(13, 'Soja Convencional', 'Grãos', 'Campo Verde', 'MT', 180, 139.00, '2025-02-15', true),
(14, 'Ração Suína 20kg', 'Rações', 'NutriCampo', 'SC', 55, 98.00, '2025-02-17', false),
(15, 'Fungicida Max', 'Defensivos', 'AgroMax', 'PR', 22, 799.90, '2025-02-20', true),
(16, 'Semente de Aveia', 'Sementes', 'AgroSul', 'RS', 65, 72.30, '2025-02-22', true),
(17, 'Ureia Agrícola', 'Fertilizantes', 'Solo Forte', 'GO', 140, 210.00, '2025-02-25', true),
(18, 'Milho Híbrido', 'Grãos', 'Campo Verde', 'MS', 210, 155.90, '2025-03-01', false),
(19, 'Ração Equina', 'Rações', 'NutriCampo', 'SP', 40, 132.75, '2025-03-04', true),
(20, 'Herbicida Select', 'Defensivos', 'BioPlant', 'MT', 28, 499.90, '2025-03-06', true),
(21, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 310, 55.50, '2025-03-08', true),
(22, 'Semente de Pastagem', 'Sementes', 'AgroSul', 'GO', 85, 120.00, '2025-03-10', false),
(23, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 260, 160.00, '2025-03-12', true),
(24, 'Fertilizante Potássico', 'Fertilizantes', 'AgroMax', 'MS', 48, 420.00, '2025-03-14', true),
(25, 'Inseticida Ultra', 'Defensivos', 'BioPlant', 'SP', 18, 890.00, '2025-03-16', false),
(26, 'Ração Avícola', 'Rações', 'NutriCampo', 'SC', 130, 89.50, '2025-03-18', true),
(27, 'Milho Orgânico', 'Grãos', 'AgroSul', 'PR', 95, 110.00, '2025-03-20', true),
(28, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 75, 275.00, '2025-03-22', true),
(29, 'Semente de Arroz', 'Sementes', 'Campo Verde', 'RS', 60, 140.00, '2025-03-24', false),
(30, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 15, 950.00, '2025-03-26', true),
(31, 'Farelo Bovino', 'Rações', 'NutriCampo', 'MG', 120, 82.30, '2025-03-28', true),
(32, 'Soja Safra 2025', 'Grãos', 'Campo Verde', 'MS', 230, 150.00, '2025-03-30', false),
(33, 'Calcário Fino', 'Minerais', 'Solo Forte', 'PR', 340, 42.00, '2025-04-01', true),
(34, 'Herbicida AgroPlus', 'Defensivos', 'BioPlant', 'GO', 26, 620.00, '2025-04-03', true),
(35, 'Ração Premium Bovina', 'Rações', 'NutriCampo', 'SC', 88, 145.00, '2025-04-05', false),
(36, 'Semente de Feijão', 'Sementes', 'AgroSul', 'PR', 77, 115.90, '2025-04-07', true),
(37, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', 170, 100.00, '2025-04-10', true),
(38, 'Fertilizante Especial', 'Fertilizantes', 'AgroMax', 'SP', 54, 380.00, '2025-04-12', true),
(39, 'Inseticida Verde', 'Defensivos', 'BioPlant', 'MS', 19, 720.00, '2025-04-15', false),
(40, 'Sal Mineral Premium', 'Minerais', 'Solo Forte', 'MG', 105, 92.00, '2025-04-18', true),
(41, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 66, 118.00, '2025-04-20', true),
(42, 'Soja Natural', 'Grãos', 'Campo Verde', 'GO', 190, 148.00, '2025-04-22', false),
(43, 'Semente Especial', 'Sementes', 'AgroSul', 'PR', 59, 132.50, '2025-04-24', true),
(44, 'Fungicida Rural', 'Defensivos', 'AgroMax', 'MT', 24, 845.00, '2025-04-26', true),
(45, 'Adubo Premium', 'Fertilizantes', 'Solo Forte', 'SC', 81, 299.90, '2025-04-28', false),
(46, 'Milho Exportação', 'Grãos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-01', true),
(47, 'Ração Campo Forte', 'Rações', 'NutriCampo', 'GO', 74, 136.40, '2025-05-03', true),
(48, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2025-05-05', false),
(49, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SP', 17, 980.00, '2025-05-07', true),
(50, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2025-05-10', true);

-- 2.2 Registros com problemas, inseridos para a etapa de limpeza (ids 51 a 75)

-- Produtos duplicados (ids 51 a 53)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(51, 'Milho Safrinha', 'Grãos', 'AgroSul', 'PR', 120, 89.90, '2025-05-12', true),
(52, 'Soja Premium', 'Grãos', 'Campo Verde', 'MT', 200, 145.50, '2025-05-12', true),
(53, 'Ração Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 80, 110.00, '2025-05-12', true);
-- Nomes incorretos de produtos (ids 54 a 58)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(54, 'Milhho Safrinha', 'Grãos', 'AgroSul', 'PR', 95, 88.00, '2025-05-13', true),
(55, 'Sojjja Premium', 'Grãos', 'Campo Verde', 'MT', 180, 140.00, '2025-05-13', true),
(56, 'Racão Bovina 25kg', 'Rações', 'NutriCampo', 'SC', 70, 105.00, '2025-05-13', true),
(57, 'Fertilizanti NPK', 'Fertilizantes', 'AgroMax', 'GO', 45, 310.00, '2025-05-13', false),
(58, 'Insetcida Power', 'Defensivos', 'Campo Verde', 'MT', 20, 580.00, '2025-05-13', true);

-- Fornecedores escritos errado (ids 59 a 61)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(59, 'Milho Híbrido', 'Grãos', 'Campo Vrede', 'MS', 190, 150.00, '2025-05-14', true),
(60, 'Ração Equina', 'Rações', 'NutriCamp', 'SP', 38, 130.00, '2025-05-14', true),
(61, 'Herbicida Select', 'Defensivos', 'Bio Planti', 'MT', 27, 495.00, '2025-05-14', true);

-- Preços incorretos ou suspeitos (ids 62 a 65)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(62, 'Soja Exportação', 'Grãos', 'Campo Verde', 'MT', 250, 1.99, '2025-05-15', true),
(63, 'Fungicida Premium', 'Defensivos', 'AgroMax', 'MT', 12, 99999.99, '2025-05-15', true),
(64, 'Calcário Premium', 'Minerais', 'Solo Forte', 'PR', 300, -45.00, '2025-05-15', true),
(65, 'Adubo Nitrogenado', 'Fertilizantes', 'Solo Forte', 'GO', 70, 0.00, '2025-05-15', true);

-- Quantidades incorretas (ids 66 e 67)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(66, 'Milho Tradicional', 'Grãos', 'Campo Verde', 'MT', -10, 100.00, '2025-05-16', true),
(67, 'Ração Ovina', 'Rações', 'NutriCampo', 'RS', 0, 118.00, '2025-05-16', true);

-- Estados incorretos (ids 68 e 69)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(68, 'Semente Especial', 'Sementes', 'AgroSul', 'PARANA', 59, 132.50, '2025-05-16', true),
(69, 'Herbicida Platinum', 'Defensivos', 'BioPlant', 'SÃO PAULO', 17, 980.00, '2025-05-16', true);

-- Categorias incorretas (ids 70 e 71)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(70, 'Milho Exportação', 'Graos', 'Campo Verde', 'MS', 250, 170.00, '2025-05-17', true),
(71, 'Ração Campo Forte', 'Racao', 'NutriCampo', 'GO', 74, 136.40, '2025-05-17', true);

-- Datas inconsistentes (ids 72 e 73)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(72, 'Calcário Rural', 'Minerais', 'Solo Forte', 'PR', 330, 48.90, '2035-01-01', false),
(73, 'Semente Premium', 'Sementes', 'AgroSul', 'RS', 68, 155.00, '2028-12-30', true);

-- Registros completamente inconsistentes (ids 74 e 75)
INSERT INTO tb_vendas
(id, produto, categoria, fornecedor, estado, quantidade, valor_unitario, data_venda, estoque)
VALUES
(74, 'XXXXX', 'ERRO', 'DESCONHECIDO', 'XX', -999, -500.00, '2040-01-01', false),
(75, 'TESTE PRODUTO', 'TESTE', 'TESTE', 'TT', 99999, 999999.99, '2099-01-01', true);


-- Conferência da carga: 50 válidos + 25 com problemas = 75 registros
SELECT COUNT(*) AS total_apos_carga FROM tb_vendas;


-- =====================================================================
-- 3. TRATAMENTO DE DADOS (10 questões)
-- =====================================================================

-- ---------------------------------------------------------------------
-- Questão 1 - Produtos duplicados
-- Os ids 51, 52 e 53 repetem produto, categoria, fornecedor, estado,
-- quantidade e valor dos ids 1, 2 e 3 (muda só a data). Removem-se as cópias.
-- ---------------------------------------------------------------------
SELECT id, produto, fornecedor, quantidade, valor_unitario, data_venda
FROM tb_vendas
WHERE id IN (1, 2, 3, 51, 52, 53)
ORDER BY produto, id;

BEGIN;
DELETE FROM tb_vendas
WHERE id IN (51, 52, 53);
COMMIT;

SELECT * FROM tb_vendas WHERE id IN (51, 52, 53);   -- esperado: 0 linhas


-- ---------------------------------------------------------------------
-- Questão 2 - Nomes incorretos de produtos
-- ---------------------------------------------------------------------
SELECT id, produto FROM tb_vendas WHERE id BETWEEN 54 AND 58;

UPDATE tb_vendas SET produto = 'Milho Safrinha'     WHERE id = 54;
UPDATE tb_vendas SET produto = 'Soja Premium'       WHERE id = 55;
UPDATE tb_vendas SET produto = 'Ração Bovina 25kg'  WHERE id = 56;
UPDATE tb_vendas SET produto = 'Fertilizante NPK'   WHERE id = 57;
UPDATE tb_vendas SET produto = 'Inseticida Power'   WHERE id = 58;

SELECT id, produto FROM tb_vendas WHERE id BETWEEN 54 AND 58;


-- ---------------------------------------------------------------------
-- Questão 3 - Fornecedores escritos errado
-- ---------------------------------------------------------------------
SELECT id, produto, fornecedor FROM tb_vendas WHERE id BETWEEN 59 AND 61;

UPDATE tb_vendas SET fornecedor = 'Campo Verde' WHERE id = 59;
UPDATE tb_vendas SET fornecedor = 'NutriCampo'  WHERE id = 60;
UPDATE tb_vendas SET fornecedor = 'BioPlant'    WHERE id = 61;

SELECT id, produto, fornecedor FROM tb_vendas WHERE id BETWEEN 59 AND 61;


-- ---------------------------------------------------------------------
-- Questão 4 - Preços incorretos ou suspeitos
-- Ids 62 a 65 têm preço absurdo (1,99 / 99.999,99), negativo (-45) ou zero.
-- Critério: usar o preço do registro original do mesmo produto
-- (ids 23, 30, 21 e 28).
-- ---------------------------------------------------------------------
SELECT id, produto, valor_unitario
FROM tb_vendas
WHERE valor_unitario <= 0 OR id IN (62, 63, 64, 65)
ORDER BY id;

UPDATE tb_vendas SET valor_unitario = 160.00 WHERE id = 62;   -- Soja Exportação      (id 23)
UPDATE tb_vendas SET valor_unitario = 950.00 WHERE id = 63;   -- Fungicida Premium    (id 30)
UPDATE tb_vendas SET valor_unitario = 55.50  WHERE id = 64;   -- Calcário Premium     (id 21)
UPDATE tb_vendas SET valor_unitario = 275.00 WHERE id = 65;   -- Adubo Nitrogenado    (id 28)

SELECT id, produto, valor_unitario FROM tb_vendas WHERE id BETWEEN 62 AND 65;


-- ---------------------------------------------------------------------
-- Questão 5 - Quantidades incorretas
-- Id 66 com quantidade negativa e id 67 com quantidade zero.
-- Critério: usar a quantidade do registro original (ids 37 e 41).
-- ---------------------------------------------------------------------
SELECT id, produto, quantidade
FROM tb_vendas
WHERE quantidade <= 0;

UPDATE tb_vendas SET quantidade = 170 WHERE id = 66;   -- Milho Tradicional (id 37)
UPDATE tb_vendas SET quantidade = 66  WHERE id = 67;   -- Ração Ovina       (id 41)

SELECT id, produto, quantidade FROM tb_vendas WHERE id IN (66, 67);


-- ---------------------------------------------------------------------
-- Questão 6 - Estados incorretos
-- Padrão do campo: sigla da UF com 2 letras.
-- ---------------------------------------------------------------------
SELECT id, produto, estado
FROM tb_vendas
WHERE CHAR_LENGTH(estado) <> 2;

UPDATE tb_vendas SET estado = 'PR' WHERE id = 68;   -- 'PARANA'
UPDATE tb_vendas SET estado = 'SP' WHERE id = 69;   -- 'SÃO PAULO'

SELECT id, produto, estado FROM tb_vendas WHERE id IN (68, 69);


-- ---------------------------------------------------------------------
-- Questão 7 - Categorias incorretas
-- ---------------------------------------------------------------------
SELECT id, produto, categoria
FROM tb_vendas
WHERE categoria IN ('Graos', 'Racao');

UPDATE tb_vendas SET categoria = 'Grãos'  WHERE id = 70;
UPDATE tb_vendas SET categoria = 'Rações' WHERE id = 71;

SELECT id, produto, categoria FROM tb_vendas WHERE id IN (70, 71);


-- ---------------------------------------------------------------------
-- Questão 8 - Datas inconsistentes
-- A base cobre vendas de 2025; datas em 2028 e 2035 são futuras/inválidas.
-- ---------------------------------------------------------------------
SELECT id, produto, data_venda
FROM tb_vendas
WHERE data_venda > '2025-12-31';

DELETE FROM tb_vendas
WHERE id IN (72, 73);

SELECT * FROM tb_vendas WHERE data_venda > '2025-12-31';   -- esperado: 0 linhas


-- ---------------------------------------------------------------------
-- Questão 9 - Registros completamente inconsistentes
-- Ids 74 e 75 não têm nenhum campo confiável: removem-se.
-- ---------------------------------------------------------------------
DELETE FROM tb_vendas
WHERE produto IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria IN ('ERRO', 'TESTE')
   OR fornecedor IN ('DESCONHECIDO', 'TESTE');

SELECT * FROM tb_vendas
WHERE produto IN ('XXXXX', 'TESTE PRODUTO')
   OR categoria IN ('ERRO', 'TESTE')
   OR fornecedor IN ('DESCONHECIDO', 'TESTE');          -- esperado: 0 linhas


-- ---------------------------------------------------------------------
-- Questão 10 - Defensivos de alto valor marcados como indisponíveis
-- Defensivos com valor unitário >= 800 passam a constar como sem estoque.
-- ---------------------------------------------------------------------
SELECT id, produto, valor_unitario, estoque
FROM tb_vendas
WHERE valor_unitario >= 800
  AND categoria = 'Defensivos';

UPDATE tb_vendas
SET estoque = false
WHERE valor_unitario >= 800
  AND categoria = 'Defensivos';

SELECT id, produto, valor_unitario, estoque
FROM tb_vendas
WHERE valor_unitario >= 800
  AND categoria = 'Defensivos';


-- Conferência final do tratamento: esperado 68 registros
SELECT COUNT(*) AS total_apos_tratamento FROM tb_vendas;


-- =====================================================================
-- 4. RELATÓRIO GERENCIAL (10 consultas)
-- =====================================================================

-- 1. Produtos disponíveis
SELECT COUNT(*) AS produtos_disponiveis
FROM tb_vendas
WHERE estoque = true;


-- 2. Participação dos fornecedores
SELECT
    fornecedor,
    COUNT(*) AS quantidade_registros
FROM tb_vendas
GROUP BY fornecedor
ORDER BY quantidade_registros DESC;


-- 3. Produtos de maior valor unitário
SELECT
    produto,
    categoria,
    valor_unitario,
    estado
FROM tb_vendas
ORDER BY valor_unitario DESC
LIMIT 10;


-- 4. Valor médio por categoria
SELECT
    categoria,
    ROUND(AVG(valor_unitario), 2) AS valor_medio
FROM tb_vendas
GROUP BY categoria;


-- 5. Distribuição por estado
SELECT
    estado,
    COUNT(*) AS quantidade_registros
FROM tb_vendas
GROUP BY estado
ORDER BY quantidade_registros DESC;


-- 6. Sementes e grãos disponíveis
SELECT
    produto,
    categoria,
    quantidade,
    valor_unitario,
    estado
FROM tb_vendas
WHERE categoria IN ('Sementes', 'Grãos')
  AND estoque = true;


-- 7. Produtos com grande quantidade armazenada
SELECT
    produto,
    quantidade,
    estado
FROM tb_vendas
WHERE quantidade > 200
ORDER BY quantidade DESC;


-- 8. Valor potencial do estoque disponível
SELECT
    ROUND(SUM(quantidade * valor_unitario), 2) AS valor_total_estoque
FROM tb_vendas
WHERE estoque = true;


-- 9. Produtos indisponíveis por categoria
SELECT
    categoria,
    COUNT(*) AS quantidade_indisponivel
FROM tb_vendas
WHERE estoque = false
GROUP BY categoria
HAVING quantidade_indisponivel > 0;


-- 10. Vendas entre março e maio de 2025
SELECT
    produto,
    categoria,
    data_venda,
    valor_unitario,
    estado
FROM tb_vendas
WHERE data_venda BETWEEN '2025-03-01' AND '2025-05-31'
ORDER BY data_venda ASC;


-- =====================================================================
-- 5. KPIs (10 indicadores)
-- =====================================================================

-- KPI 01 - Percentual de registros disponíveis em estoque
SELECT
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM tb_vendas), 2) AS percentual_disponivel
FROM tb_vendas
WHERE estoque = true;


-- KPI 02 - Unidades disponíveis para comercialização
SELECT
    SUM(quantidade) AS total_unidades
FROM tb_vendas
WHERE estoque = true;


-- KPI 03 - Valor financeiro do estoque disponível
SELECT
    ROUND(SUM(quantidade * valor_unitario), 2) AS valor_total
FROM tb_vendas
WHERE estoque = true;


-- KPI 04 - Fornecedor com mais registros
SELECT
    fornecedor,
    COUNT(*) AS quantidade
FROM tb_vendas
GROUP BY fornecedor
ORDER BY quantidade DESC;


-- KPI 05 - Valor médio dos produtos cadastrados (quantidade x valor unitário, por registro)
SELECT
    ROUND(AVG(quantidade * valor_unitario), 2) AS valor_medio
FROM tb_vendas;


-- KPI 06 - Percentual de registros por categoria
SELECT
    categoria,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM tb_vendas), 2) AS percentual
FROM tb_vendas
GROUP BY categoria
ORDER BY percentual DESC;


-- KPI 07 - Categoria com maior preço médio
SELECT
    categoria,
    ROUND(AVG(valor_unitario), 2) AS valor_medio
FROM tb_vendas
GROUP BY categoria
ORDER BY valor_medio DESC;


-- KPI 08 - Estado com maior quantidade de unidades cadastradas
SELECT
    estado,
    SUM(quantidade) AS total_unidades
FROM tb_vendas
GROUP BY estado
ORDER BY total_unidades DESC;


-- KPI 09 - Produto disponível com maior valor unitário
SELECT
    produto,
    ROUND(valor_unitario, 2) AS valor_unitario
FROM tb_vendas
WHERE estoque = true
ORDER BY valor_unitario DESC
LIMIT 1;


-- KPI 10 - Percentual de registros indisponíveis
SELECT
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM tb_vendas), 2) AS percentual_indisponivel
FROM tb_vendas
WHERE estoque = false;
