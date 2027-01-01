WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       row_number() OVER (ORDER BY k) AS seq
FROM p ORDER BY k DESC;
