WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
, ids AS (
  SELECT id FROM orders UNION ALL
  SELECT id FROM fills
)
SELECT id, count(*) FROM ids GROUP BY id ORDER BY id;
