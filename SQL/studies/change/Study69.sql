WITH v(k, px) AS (
  VALUES (1, 100), (4, 101), (7, 99)
), spans AS (
  SELECT k, px, lead(k, 1, 99) OVER (ORDER BY k) AS e
  FROM v
)
SELECT k, px FROM spans
WHERE k <= 4 AND 4 <= e
ORDER BY k;
