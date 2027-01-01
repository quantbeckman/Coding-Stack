WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, f.n
FROM orders o
LEFT JOIN fills f ON o.id = f.id
  AND f.n >= 3
ORDER BY o.id, f.n;
