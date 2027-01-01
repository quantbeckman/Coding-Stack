WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       sum(px) OVER (
         PARTITION BY k % 2 ORDER BY k
       ) AS running
FROM p ORDER BY k;
