WITH RECURSIVE edge(parent, child) AS (
  VALUES ('Fund','ETF'), ('ETF','A'), ('ETF','B'),
         ('A','ETF')
), reach(id) AS (
  VALUES ('ETF')
  UNION
  SELECT e.child FROM reach r
  JOIN edge e ON e.parent = r.id
)
SELECT id FROM reach ORDER BY id;
