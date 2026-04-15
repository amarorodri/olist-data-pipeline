CREATE OR REPLACE TABLE silver.category_translation_clean
AS SELECT

	LOWER(TRIM(string_field_0)) AS category_pt,
	LOWER(TRIM(string_field_1)) AS category_en,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.product_category_raw
WHERE string_field_0 IS NOT NULL 
	AND string_field_1 IS NOT NULL;