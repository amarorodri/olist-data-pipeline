-- TABELA PRINCIPAL ANALÍTICA
-- Grain: 1 linha por ITEM de pedido (order_id + product_id)
-- Contém dados de cliente, produto, seller, pagamento e review

CREATE OR REPLACE TABLE gold.sales_order_level AS
SELECT
  -- Identificação
  o.order_id,
  o.customer_id,

  -- Datas
  o.order_date,
  DATE_TRUNC(o.order_date, MONTH) AS order_month,

  -- Status do pedido
  o.order_status,
  o.delivered_flag,

  -- Cliente
  c.customer_city,
  c.customer_state,

  -- Produto (nível item)
  i.product_id,
  p.category_pt,
  p.category_en,

  -- Seller
  s.seller_id,
  s.seller_state,

  -- Valores do item
  i.price AS item_price,
  i.freight_value,

  -- Valor total do pedido (corrigido via agregação)
  pmt.total_payment_value,

  -- Review agregada
  r.avg_review_score,
  r.good_review_ratio,

  -- Métrica derivada
  (i.price + i.freight_value) AS total_item_value,

  -- controle
  CURRENT_TIMESTAMP() AS updated_at

FROM silver.orders_clean o

-- cliente
LEFT JOIN silver.customers_clean c
  ON o.customer_id = c.customer_id

-- itens (define granularidade)
LEFT JOIN silver.items_clean i
  ON o.order_id = i.order_id

-- produto enriquecido
LEFT JOIN silver.products_enriched p
  ON i.product_id = p.product_id

-- seller
LEFT JOIN silver.sellers_clean s
  ON i.seller_id = s.seller_id

-- pagamento agregado (evita duplicidade)
LEFT JOIN gold.payments_agg pmt
  ON o.order_id = pmt.order_id

-- review agregada (padroniza granularidade)
LEFT JOIN gold.reviews_agg r
  ON o.order_id = r.order_id;


-- granularidade clara a nivel de item)
-- pagamento correto sem duplicação por conta das agregações
-- review consistente
-- dimensão de produto enriquecida

-- possíveis explorações para BI
-- Receita total
-- Ticket médio
-- Receita por categoria
-- Receita por estado
-- Correlação: review vs vendas
-- Performance por seller
-- Evolução mensal