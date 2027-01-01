CREATE TABLE stage(sym TEXT, px INTEGER);
CREATE TABLE final(
  sym TEXT PRIMARY KEY, px INTEGER NOT NULL
) STRICT;
INSERT INTO stage VALUES ('A',100), ('B',101);

BEGIN IMMEDIATE;
WITH expected(sym) AS (VALUES ('A'), ('B')),
bad AS (
  SELECT e.sym
  FROM expected AS e
  LEFT JOIN stage AS s ON e.sym = s.sym
  GROUP BY e.sym HAVING COUNT(s.px) <> 1
)
INSERT INTO final
SELECT sym, px FROM stage
WHERE NOT EXISTS (SELECT 1 FROM bad)
  AND (SELECT COUNT(*) FROM stage) = 2;
SELECT changes();
ROLLBACK;
SELECT COUNT(*) FROM final;
