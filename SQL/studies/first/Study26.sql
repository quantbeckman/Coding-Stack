WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, o.qty,
  (SELECT sum(n) FROM fills f
   WHERE f.id = o.id) AS executed
FROM orders o ORDER BY o.id;
