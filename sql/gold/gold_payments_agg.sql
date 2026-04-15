-- Tabela agregada de pagamentos (nível: 1 linha por pedido)
-- Evita duplicação ao juntar com items (1:N)

CREATE OR REPLACE TABLE gold.payments_agg AS
SELECT
  order_id,

  -- soma total paga por pedido
  SUM(payment_value) AS total_payment_value,

  CURRENT_TIMESTAMP() AS updated_at

FROM silver.payments_clean

GROUP BY order_id;