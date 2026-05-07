-- Objetivo: Treinar o modelo de classificação Random Forest
CREATE OR REPLACE MODEL `my-project-sql-444420.projeto_ml.modelo_pinguins`
OPTIONS(
  MODEL_TYPE = 'RANDOM_FOREST_CLASSIFIER',
  INPUT_LABEL_COLS = ['species'],
  NUM_PARALLEL_TREE = 50,
  TREE_METHOD = 'HIST'
) AS
SELECT
  species, island, culmen_length_mm, culmen_depth_mm,
  flipper_length_mm, body_mass_g, sex
FROM
  `bigquery-public-data.ml_datasets.penguins`
WHERE
  culmen_length_mm IS NOT NULL;