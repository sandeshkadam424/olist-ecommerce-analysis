USE olist;

CREATE OR REPLACE VIEW vw_monthly_sales AS
SELECT
  CAST(DATE_FORMAT(o.order_purchase_timestamp, '%Y-%m-01') AS DATE) AS order_month,
  COUNT(DISTINCT o.order_id) AS total_orders,
  ROUND(SUM(i.price), 2) AS revenue,
  ROUND(SUM(i.price) / COUNT(DISTINCT o.order_id), 2) AS avg_order_value
FROM orders_clean o
JOIN order_items_clean i ON o.order_id = i.order_id
GROUP BY order_month;

CREATE OR REPLACE VIEW vw_delivery_by_state AS
SELECT
  c.customer_state AS state,
  COUNT(DISTINCT o.order_id) AS total_orders,
  ROUND(AVG(o.delivery_days), 1) AS avg_delivery_days,
  ROUND(AVG(o.is_late) * 100, 1) AS late_pct,
  ROUND(100 - AVG(o.is_late) * 100, 1) AS on_time_pct
FROM orders_clean o
JOIN customers_clean c ON o.customer_id = c.customer_id
GROUP BY c.customer_state;

CREATE OR REPLACE VIEW vw_customer_orders AS
SELECT
  c.customer_unique_id,
  MAX(c.customer_state) AS customer_state,
  COUNT(DISTINCT o.order_id) AS order_count
FROM orders_clean o
JOIN customers_clean c ON o.customer_id = c.customer_id
GROUP BY c.customer_unique_id;

CREATE OR REPLACE VIEW vw_top_categories_by_state AS
WITH category_sales AS (
  SELECT
    c.customer_state AS state,
    i.category,
    ROUND(SUM(i.price), 2) AS revenue
  FROM orders_clean o
  JOIN customers_clean c ON o.customer_id = c.customer_id
  JOIN order_items_clean i ON o.order_id = i.order_id
  GROUP BY c.customer_state, i.category
)
SELECT
  state,
  category,
  revenue,
  RANK() OVER (PARTITION BY state ORDER BY revenue DESC) AS category_rank
FROM category_sales;


SELECT * FROM vw_monthly_sales ORDER BY order_month;
SELECT * FROM vw_delivery_by_state ORDER BY late_pct DESC;
SELECT COUNT(*) AS unique_customers, SUM(order_count > 1) AS repeat_customers FROM vw_customer_orders;
SELECT * FROM vw_top_categories_by_state WHERE category_rank <= 3 LIMIT 15;


