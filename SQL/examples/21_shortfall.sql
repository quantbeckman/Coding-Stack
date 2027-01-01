WITH fills(qty, px) AS (
  VALUES (40, 2500), (60, 2505)
), report AS (
  SELECT SUM(qty) AS shares,
         SUM(qty * (px - 2502)) AS impact,
         COUNT(*) * 10 AS fees
  FROM fills
)
SELECT shares, impact, fees, impact + fees AS cents,
       ROUND(10000.0 * (impact + fees) /
             NULLIF(2502 * shares, 0), 2) AS bps
FROM report;
