-- Objetivo: Gerar a tabela final com as predições
CREATE OR REPLACE TABLE `my-project-sql-444420.projeto_ml.resultados_predicao` AS
SELECT
  *
FROM
  ML.PREDICT(MODEL `my-project-sql-444420.projeto_ml.modelo_pinguins`,
    (SELECT * FROM `bigquery-public-data.ml_datasets.penguins` WHERE culmen_length_mm IS NOT NULL)
  );