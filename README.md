# Análise de Dados AgroTech

Projeto da disciplina de **Banco de Dados** (Senac – São José) que trata uma base de vendas/estoque do agronegócio em SQL e extrai um relatório gerencial e 10 KPIs para apoiar decisões da diretoria da AgroTech.

## Integrantes

| Integrante |
|---|
| João Portes |
| Luan Pires |

**Disciplina:** Banco de dados · **Professor(a):** Lucas · **Instituição:** Senac – São José

## Objetivo

Carregar uma base de 75 registros com erros propositais, limpá-la com SQL (10 questões de tratamento), responder 10 perguntas de um relatório gerencial e calcular 10 KPIs de estoque (disponibilidade, valor financeiro, fornecedores, categorias, preços e distribuição por estado).

## Conteúdo do repositório

| Arquivo | Descrição |
|---|---|
| `analise_agrotech.sql` | Script único: criação do banco e da tabela, carga, tratamento (10 questões), relatório gerencial (10 consultas) e KPIs (10 consultas) |
| `AgroTech_KPIs_Integrantes.pptx` | Apresentação com os 10 KPIs, resultados, interpretações e conclusão gerencial |
| `README.md` | Este documento |

## Como executar

Requisito: MySQL 8.x (Workbench ou linha de comando).

1. Clone o repositório.
2. Execute o script inteiro, de cima para baixo, em um servidor limpo:
   - Linha de comando: `mysql -u <usuario> -p < analise_agrotech.sql`
   - MySQL Workbench: abra `analise_agrotech.sql` e execute tudo.
3. O script cria o banco `agropecuaria_db`, recria a tabela `tb_vendas` (`DROP TABLE IF EXISTS`), então pode ser executado mais de uma vez.
4. Conferências de contagem durante a execução: **75** registros após a carga e **68** após o tratamento.

O script usa `SET SQL_SAFE_UPDATES = 0;` no início para permitir `UPDATE`/`DELETE` com `WHERE` fora da chave primária.

## Dicionário de dados

Tabela `tb_vendas`:

| Campo | Tipo | Descrição | Observação |
|---|---|---|---|
| `id` | INT (PK) | Identificador do registro | Único |
| `produto` | VARCHAR(100) | Nome do produto | Ex.: Soja Premium |
| `categoria` | VARCHAR(50) | Categoria do produto | Grãos, Rações, Fertilizantes, Defensivos, Minerais, Sementes |
| `fornecedor` | VARCHAR(100) | Fornecedor | AgroSul, Campo Verde, NutriCampo, AgroMax, BioPlant, Solo Forte |
| `estado` | VARCHAR(50) | UF do registro | Sigla com 2 letras (PR, MT, MS, GO, SC, RS, MG, SP) |
| `quantidade` | INT | Quantidade de unidades | Deve ser maior que zero |
| `valor_unitario` | DECIMAL(10,2) | Preço por unidade, em R$ | Deve ser maior que zero |
| `data_venda` | DATE | Data do registro | Base cobre 2025 |
| `estoque` | BOOLEAN | Disponibilidade em estoque | `true` = disponível, `false` = indisponível |

## Principais resultados do tratamento

A carga tem 50 registros válidos (ids 1–50) e 25 com problemas (ids 51–75). Após o tratamento a base fica com **68 registros**: 7 removidos e 18 corrigidos, além de 5 Defensivos marcados como indisponíveis.

| Questão | Problema | Tratamento | Resultado |
|---|---|---|---|
| 1 | Duplicados (ids 51–53, cópias dos ids 1–3) | `DELETE` das cópias | 3 removidos |
| 2 | Nomes de produto errados (ex.: "Sojjja Premium") | `UPDATE` pelo nome correto | 5 corrigidos (ids 54–58) |
| 3 | Fornecedores errados (ex.: "Campo Vrede") | `UPDATE` pelo nome correto | 3 corrigidos (ids 59–61) |
| 4 | Preços absurdos, negativo ou zero (ids 62–65) | Preço do registro original do mesmo produto (ids 23, 30, 21 e 28) | 4 corrigidos |
| 5 | Quantidade negativa ou zero (ids 66–67) | Quantidade do registro original (ids 37 e 41) | 2 corrigidos |
| 6 | Estados fora do padrão ("PARANA", "SÃO PAULO") | Sigla da UF | 2 corrigidos |
| 7 | Categorias sem acento ("Graos", "Racao") | Nome padrão da categoria | 2 corrigidos |
| 8 | Datas futuras (2028 e 2035) | `DELETE` | 2 removidos |
| 9 | Registros totalmente inconsistentes (ids 74–75) | `DELETE` | 2 removidos |
| 10 | Defensivos com valor unitário ≥ R$ 800 | `estoque = false` | 5 registros passam a indisponíveis |

## Principais resultados do relatório gerencial

Base tratada, 68 registros.

| # | Consulta | Resultado |
|---|---|---|
| 1 | Produtos disponíveis | 48 registros |
| 2 | Participação dos fornecedores | Campo Verde 16, NutriCampo 14, AgroSul 11, Solo Forte 10, BioPlant 9, AgroMax 8 |
| 3 | Maiores valores unitários | Herbicida Platinum (R$ 980,00), Fungicida Premium (R$ 950,00) e Inseticida Ultra (R$ 890,00) lideram o top 10, todos Defensivos |
| 4 | Valor médio por categoria | Defensivos R$ 739,91 · Fertilizantes R$ 296,74 · Grãos R$ 136,02 · Sementes R$ 117,44 · Rações R$ 113,68 · Minerais R$ 58,17 |
| 5 | Registros por estado | MT 14 · PR 12 · GO 11 · MS 8 · SP 7 · SC 7 · RS 6 · MG 3 |
| 6 | Sementes e grãos disponíveis | 18 registros |
| 7 | Quantidade acima de 200 | 11 registros, liderados por Calcário Fino (340, PR) |
| 8 | Valor potencial do estoque disponível | R$ 769.784,00 |
| 9 | Indisponíveis por categoria | Defensivos 7 · Sementes 4 · Fertilizantes 3 · Grãos 3 · Rações 2 · Minerais 1 (total 20) |
| 10 | Vendas de mar a mai/2025 | 51 registros |

## Documentação dos 10 KPIs

| KPI | Indicador | Regra de cálculo | Resultado | Interpretação |
|---|---|---|---|---|
| 01 | Registros disponíveis em estoque | (registros com `estoque = true` ÷ total) × 100 | **70,59%** | A maioria dos registros está disponível |
| 02 | Unidades disponíveis para comercialização | `SUM(quantidade)` com `estoque = true` | **5.681 unidades** | Capacidade atual de atendimento da demanda |
| 03 | Valor financeiro do estoque disponível | `SUM(quantidade × valor_unitario)` com `estoque = true` | **R$ 769.784,00** | Capital aplicado em produtos disponíveis |
| 04 | Fornecedor com mais registros | `COUNT(*)` por fornecedor, em ordem decrescente | **Campo Verde, 16 registros** (NutriCampo 14, AgroSul 11) | Maior participação no cadastro; avaliar concentração |
| 05 | Valor médio dos produtos cadastrados | `AVG(quantidade × valor_unitario)` sobre todos os registros | **R$ 16.124,63** | Valor médio por registro (não é o preço unitário médio) |
| 06 | Registros por categoria | (registros da categoria ÷ total) × 100 | **Grãos 23,53%** · Defensivos 20,59% · Rações 19,12% · Sementes 13,24% · Fertilizantes 13,24% · Minerais 10,29% | Grãos lideram a composição da base |
| 07 | Categoria com maior preço médio | `AVG(valor_unitario)` por categoria | **Defensivos, R$ 739,91** | Diferença expressiva para as demais categorias |
| 08 | Estado com mais unidades cadastradas | `SUM(quantidade)` por estado | **PR, 2.107 unidades** (MT 1.561, MS 1.227) | Concentração regional no Paraná |
| 09 | Produto disponível de maior valor unitário | Maior `valor_unitario` com `estoque = true` | **Fungicida Max, R$ 799,90** | Os Defensivos ≥ R$ 800 foram marcados como indisponíveis na questão 10 |
| 10 | Registros indisponíveis | (registros com `estoque = false` ÷ total) × 100 | **29,41%** | Cerca de 3 em cada 10 registros pedem reposição |

**Conclusão gerencial:** 70,59% dos registros estão disponíveis (5.681 unidades; R$ 769.784,00 em estoque), mas 29,41% estão indisponíveis. Defensivos têm o maior preço médio e 7 das 20 indisponibilidades, o que pede reposição priorizada e controle financeiro próximo.
