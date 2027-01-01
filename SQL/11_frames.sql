SELECT symbol, day, px,
       COUNT(px) OVER past AS n,
       CASE WHEN COUNT(px) OVER past = 2
            THEN AVG(px) OVER past END AS prior_mean,
       SUM(vol) OVER (
         PARTITION BY symbol ORDER BY day
         ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
       ) AS known_shares
FROM bar
WINDOW past AS (
  PARTITION BY symbol ORDER BY day
  ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING
)
ORDER BY symbol, day;
