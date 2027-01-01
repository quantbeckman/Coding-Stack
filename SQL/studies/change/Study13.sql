WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id FROM q
WHERE (px < 100 OR px > 101)
  AND vol > 0
ORDER BY id;
