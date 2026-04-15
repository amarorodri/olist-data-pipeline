CREATE OR REPLACE TABLE silver.customers_clean
AS SELECT
	customer_id,
	customer_unique_id,

-- localização
	customer_zip_code_prefix,
	LOWER(customer_city) AS customer_city,
	UPPER(customer_state) AS customer_state,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.customer_raw
WHERE customer_id IS NOT NULL;