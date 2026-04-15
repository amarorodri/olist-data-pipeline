CREATE OR REPLACE TABLE silver.items_clean
AS SELECT

	order_id,
	order_item_id,
	product_id,
	seller_id,

-- preço e frete tratados
	COALESCE(CAST(price AS FLOAT64), 0) AS price,
	COALESCE(CAST(freight_value AS FLOAT64), 0) AS freight_value,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.items_raw
WHERE order_id IS NOT NULL
	AND product_id IS NOT NULL;