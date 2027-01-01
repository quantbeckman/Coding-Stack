WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k,
       lag(px) OVER w AS prior,
       lead(px) OVER w AS following
FROM p
WINDOW w AS (ORDER BY px, k)
ORDER BY k;
