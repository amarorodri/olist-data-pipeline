CREATE OR REPLACE TABLE silver.products_clean
AS SELECT
	product_id,
	product_category_name,

-- tratar valores nulos
	COALESCE(product_weight_g, 0) AS product_weight_g,
	COALESCE(product_length_cm, 0) AS product_length_cm,
	COALESCE(product_height_cm, 0) AS product_height_cm,
	COALESCE(product_width_cm, 0) AS product_width_cm,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.products_raw
WHERE product_id IS NOT NULL;