-- name: sales_detail
SELECT o.order_id, o.order_date, o.customer_id, c.region, p.product_name, p.category,
       o.quantity, o.quantity * p.price AS revenue, o.quantity * (p.price - p.cost) AS profit
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN products p ON o.product_id = p.product_id;

-- name: monthly_growth
WITH m AS (
  SELECT EXTRACT(MONTH FROM o.order_date) AS month, SUM(o.quantity * p.price) AS revenue
  FROM orders o JOIN products p ON o.product_id = p.product_id
  GROUP BY 1
)
SELECT month, revenue,
       ROUND(100.0 * (revenue - LAG(revenue) OVER (ORDER BY month))
             / LAG(revenue) OVER (ORDER BY month), 2) AS growth_pct
FROM m ORDER BY month;

-- name: category_profit
SELECT p.category, SUM(o.quantity * p.price) AS revenue,
       SUM(o.quantity * (p.price - p.cost)) AS profit,
       ROUND(100.0 * SUM(o.quantity * (p.price - p.cost)) / SUM(o.quantity * p.price), 2) AS margin_pct
FROM orders o JOIN products p ON o.product_id = p.product_id
GROUP BY p.category ORDER BY profit DESC;

-- name: top_customers_by_region
WITH s AS (
  SELECT c.region, c.customer_id, SUM(o.quantity * p.price) AS revenue
  FROM orders o
  JOIN customers c ON o.customer_id = c.customer_id
  JOIN products p ON o.product_id = p.product_id
  GROUP BY c.region, c.customer_id
), r AS (
  SELECT *, RANK() OVER (PARTITION BY region ORDER BY revenue DESC) AS rnk FROM s
)
SELECT * FROM r WHERE rnk <= 3 ORDER BY region, rnk;
