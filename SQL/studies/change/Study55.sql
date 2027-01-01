WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       dense_rank() OVER (ORDER BY px DESC) AS place
FROM p ORDER BY px DESC, k;
