WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id,
       vol IS NULL AS missing,
       vol IS NULL AS test
FROM q ORDER BY id;
