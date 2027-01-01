WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       last_value(px) OVER (
         ORDER BY k
       ) AS last_px
FROM p ORDER BY k;
