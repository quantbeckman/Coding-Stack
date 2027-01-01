WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px FROM q
WHERE px >= 100 AND px < 102
ORDER BY id;
