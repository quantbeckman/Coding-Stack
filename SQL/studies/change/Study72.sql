WITH RECURSIVE path(k, wealth) AS (
  VALUES (0, 100.0)
  UNION ALL
  SELECT k + 1, wealth + 10
  FROM path WHERE k < 3
)
SELECT k, round(wealth, 2) FROM path ORDER BY k;
