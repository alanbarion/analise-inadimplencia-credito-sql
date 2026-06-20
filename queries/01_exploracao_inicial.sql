-- 01 - EXPLORAÇÃO INICIAL
-- =====================================================================
-- Objetivo: visualizar uma amostra dos dados para entender a estrutura
-- da tabela antes de iniciar qualquer análise.
-- =====================================================================

SELECT *
FROM `analise-credito.credito_risco.emprestimos`
LIMIT 10;


-- Visão geral: total de registros e variedade de categorias
-- =====================================================================
-- Objetivo: entender o tamanho da base e quantos valores distintos
-- existem nas principais colunas.
-- =====================================================================

SELECT
  COUNT(*) AS total_registros,
  COUNT(DISTINCT loan_status) AS status_distintos,
  COUNT(DISTINCT loan_intent) AS intencoes_distintas,
  COUNT(DISTINCT person_home_ownership) AS tipos_moradia
FROM `analise-credito.credito_risco.emprestimos`;
