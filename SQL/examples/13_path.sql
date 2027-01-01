WITH RECURSIVE steps AS (
  SELECT day, ret, ROW_NUMBER() OVER (ORDER BY day) AS k
  FROM returns WHERE symbol = 'ALFA'
), path(k, day, wealth) AS (
  SELECT k, day, 100.0 FROM steps WHERE k = 1
  UNION ALL
  SELECT s.k, s.day, p.wealth * (1 + s.ret)
  FROM path AS p JOIN steps AS s ON s.k = p.k + 1
)
SELECT day, ROUND(wealth, 2) AS balance
FROM path ORDER BY k;
