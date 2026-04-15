-- Tabela agregada de reviews (nível: 1 linha por pedido)
-- Evita inconsistência caso haja múltiplos reviews por pedido

CREATE OR REPLACE TABLE gold.reviews_agg AS
SELECT
  order_id,

  -- média da avaliação
  AVG(review_score) AS avg_review_score,

  -- flag de boa avaliação
  SAFE_DIVIDE(
    SUM(CASE WHEN review_score >= 4 THEN 1 ELSE 0 END),
    COUNT(review_score)
  ) AS good_review_ratio,

  CURRENT_TIMESTAMP() AS updated_at

FROM silver.reviews_clean

GROUP BY order_id;