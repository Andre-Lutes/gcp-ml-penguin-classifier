-- Objetivo: Avaliar a performance estatística do modelo
-- No teste realizado, atingiu 99.41% de acurácia
SELECT
  *
FROM
  ML.EVALUATE(MODEL `my-project-sql-444420.projeto_ml.modelo_pinguins`);