WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px FROM q
WHERE id NOT IN ('A', 'C')
ORDER BY id;
