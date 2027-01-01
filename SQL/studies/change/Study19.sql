WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px, px / 2 AS bucket
FROM q
ORDER BY bucket DESC, id DESC
LIMIT 2;
