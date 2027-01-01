WITH quotes(t, px) AS (
  VALUES (0,100), (9,110), (9.5,110)
),
spans AS (
  SELECT t, px,
    LEAD(t, 1, 10) OVER (ORDER BY t) - t AS dt
  FROM quotes
)
SELECT SUM(dt), ROUND(AVG(px), 2),
       1.0 * SUM(dt * px) / SUM(dt)
FROM spans;
