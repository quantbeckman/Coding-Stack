WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       lead(px) OVER (ORDER BY k DESC) - px AS move
FROM p ORDER BY k;
