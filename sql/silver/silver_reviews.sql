CREATE OR REPLACE TABLE silver.reviews_clean
AS SELECT

	review_id,
	order_id,

-- nota válida
	CAST(review_score AS INT64) AS review_score,

-- texto tratado 
	review_comment_title,
	review_comment_message,
	DATE(review_creation_date) AS review_creation_date,
	DATE(review_answer_timestamp) AS review_answer_date,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.reviews_raw
WHERE order_id IS NOT NULL;