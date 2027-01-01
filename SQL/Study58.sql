WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT px, count(*) OVER (
  ORDER BY px
  RANGE BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
) AS n
FROM p ORDER BY px, n;
