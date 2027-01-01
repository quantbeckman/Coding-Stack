WITH calendar(day) AS (
  VALUES (1), (2), (3), (4)
),
prices(day, px) AS (
  VALUES (1,100), (3,106), (4,104)
),
panel AS (
  SELECT c.day, p.px,
    LAG(p.px) OVER (ORDER BY c.day) AS prev
  FROM calendar AS c
  LEFT JOIN prices AS p ON c.day = p.day
)
SELECT day, COALESCE(prev, -1), COALESCE(px, -1),
  CASE WHEN prev IS NULL OR px IS NULL
       THEN 'gap' ELSE 'pair' END
FROM panel ORDER BY day;
