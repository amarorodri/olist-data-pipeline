CREATE OR REPLACE TABLE silver.geolocation_clean
AS SELECT

geolocation_zip_code_prefix,

-- coordenadas
	CAST(geolocation_lat AS FLOAT64) AS geolocation_lat,
	CAST(geolocation_lng AS FLOAT64) AS geolocation_lng,
	LOWER(geolocation_city) AS geolocation_city,
	UPPER(geolocation_state) AS geolocation_state,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.geolocation_raw;