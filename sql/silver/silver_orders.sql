CREATE OR REPLACE TABLE silver.orders_clean
AS SELECT 

	order_id,
	customer_id,

-- status válido order_status
-- datas padronizadas

	DATE(order_purchase_timestamp) AS order_date,
	DATE(order_approved_at) AS approved_date,
	DATE(order_delivered_customer_date) AS delivered_date, 
	DATE(order_estimated_delivery_date) AS estimated_delivery_date, 

-- flag de entrega

	CASE WHEN order_delivered_customer_date IS NOT NULL THEN 1 ELSE 0 END AS delivered_flag,
	CURRENT_TIMESTAMP() AS updated_at

FROM bronze.orders_raw
WHERE order_id IS NOT NULL
	AND customer_id IS NOT NULL;