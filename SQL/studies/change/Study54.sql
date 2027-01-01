WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       sum(px) OVER (
         ORDER BY k
       ) AS running
FROM p ORDER BY k;
