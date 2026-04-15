CREATE OR REPLACE TABLE silver.payments_clean
AS SELECT
	order_id,

-- tipo de pagamento padronizado
	LOWER(payment_type) AS payment_type,

-- valor tratado
	COALESCE(CAST(payment_value AS FLOAT64), 0) AS payment_value,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.payments_raw
WHERE order_id IS NOT NULL;