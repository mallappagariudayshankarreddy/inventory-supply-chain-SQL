-- 1. Products that need reordering
SELECT name, stock_qty, reorder_level
FROM products
WHERE stock_qty <= reorder_level
ORDER BY stock_qty;

-- 2. Supplier on-time delivery rate
SELECT s.name,
       COUNT(*) AS orders_received,
       ROUND(100.0 * COUNT(*) FILTER (WHERE po.received_date <= po.expected_date)
             / COUNT(*), 1) AS on_time_percent
FROM purchase_orders po
JOIN products p USING (product_id)
JOIN suppliers s USING (supplier_id)
WHERE po.received_date IS NOT NULL
GROUP BY s.supplier_id, s.name
ORDER BY on_time_percent DESC;

-- 3. Top-selling products, ranked (window function)
SELECT p.name,
       -SUM(m.change_qty) AS units_sold,
       RANK() OVER (ORDER BY -SUM(m.change_qty) DESC) AS sales_rank
FROM stock_movements m
JOIN products p USING (product_id)
WHERE m.change_qty < 0
GROUP BY p.product_id, p.name
ORDER BY sales_rank;

-- 4. Products in stock with no sales in 90 days
SELECT p.name, p.stock_qty
FROM products p
WHERE p.stock_qty > 0
  AND NOT EXISTS (
    SELECT 1 FROM stock_movements m
    WHERE m.product_id = p.product_id
      AND m.change_qty < 0
      AND m.moved_at >= now() - interval '90 days');

-- 5. Monthly net stock change with running total (CTE)
WITH monthly AS (
  SELECT date_trunc('month', moved_at)::date AS month, SUM(change_qty) AS net_change
  FROM stock_movements
  GROUP BY 1
)
SELECT month, net_change,
       SUM(net_change) OVER (ORDER BY month) AS total_stock
FROM monthly
ORDER BY month;
