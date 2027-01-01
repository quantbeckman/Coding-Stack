WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px, avg(px) OVER (
  ORDER BY k
  ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
) AS neighbors
FROM p ORDER BY k;
