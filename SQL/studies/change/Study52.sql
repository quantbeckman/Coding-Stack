WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       lag(px, 2, -1) OVER (ORDER BY k) AS prior
FROM p ORDER BY k;
