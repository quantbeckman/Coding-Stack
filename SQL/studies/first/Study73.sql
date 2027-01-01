WITH RECURSIVE edge(parent, child) AS (
  VALUES ('Fund','ETF'), ('ETF','A'), ('ETF','B')
), reach(id) AS (
  VALUES ('Fund')
  UNION
  SELECT e.child FROM reach r
  JOIN edge e ON e.parent = r.id
)
SELECT id FROM reach ORDER BY id;
