SELECT day, vol, vol > 200 AS active,
       CASE
         WHEN vol IS NULL THEN 'missing'
         WHEN vol = 0 THEN 'zero'
         ELSE 'reported'
       END AS status,
       ROUND(px * 1.0 / NULLIF(vol, 0), 2) AS ratio
FROM bar
WHERE symbol = 'ALFA'
ORDER BY day;
