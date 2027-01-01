WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, o.qty FROM orders o
WHERE NOT EXISTS (
  SELECT 1 FROM fills f WHERE f.id = o.id
)
ORDER BY o.id;
