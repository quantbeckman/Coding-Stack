CREATE VIEW returns AS
WITH pairs AS (
  SELECT symbol, day, px,
         LAG(px) OVER w AS prev_px,
         LAG(day) OVER w AS prev_day
  FROM bar
  WINDOW w AS (PARTITION BY symbol ORDER BY day)
)
SELECT symbol, day, prev_day, px,
       1.0 * px / prev_px - 1 AS ret
FROM pairs;

SELECT symbol, day, prev_day, ROUND(100 * ret, 3) AS pct
FROM returns ORDER BY symbol, day;
