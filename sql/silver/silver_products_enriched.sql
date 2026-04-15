CREATE OR REPLACE TABLE silver.products_enriched AS
SELECT
  p.product_id,

  -- original
  p.product_category_name AS category_pt,

  -- tradução
  COALESCE(t.category_en, 'unknown') AS category_en,

  -- dimensões
  COALESCE(p.product_weight_g, 0) AS product_weight_g,
  COALESCE(p.product_length_cm, 0) AS product_length_cm,
  COALESCE(p.product_height_cm, 0) AS product_height_cm,
  COALESCE(p.product_width_cm, 0) AS product_width_cm,

  CURRENT_TIMESTAMP() AS updated_at

FROM silver.products_clean p

LEFT JOIN silver.category_translation_clean t
  ON LOWER(p.product_category_name) = t.category_pt;