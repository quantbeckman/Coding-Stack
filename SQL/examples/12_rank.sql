WITH dates AS (
  SELECT day, LAG(day) OVER (ORDER BY day) AS prior
  FROM (SELECT DISTINCT day FROM bar) AS sessions
), ranked AS (
  SELECT r.day, r.symbol, r.ret,
         RANK() OVER (
           PARTITION BY r.day ORDER BY r.ret DESC
         ) AS pos,
         COUNT(*) OVER (PARTITION BY r.day) AS n
  FROM returns AS r JOIN dates AS d ON r.day = d.day
  WHERE r.prev_day = d.prior
)
SELECT day, symbol, ROUND(100 * ret, 3) AS pct, pos, n
FROM ranked WHERE pos = 1 ORDER BY day, symbol;
