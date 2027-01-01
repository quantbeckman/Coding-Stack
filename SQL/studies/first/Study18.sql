WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, CASE
  WHEN px >= 100 THEN 'normal'
  WHEN px >= 102 THEN 'high'
  ELSE 'low' END AS band
FROM q ORDER BY id;
