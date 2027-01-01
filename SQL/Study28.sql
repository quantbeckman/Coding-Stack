WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT id FROM orders
INTERSECT
SELECT id FROM fills
ORDER BY id;
