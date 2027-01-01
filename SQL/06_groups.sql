SELECT symbol, COUNT(*) AS days,
       COUNT(vol) AS known,
       SUM(vol) AS shares, ROUND(AVG(vol), 2) AS mean_vol,
       MIN(px) AS low, MAX(px) AS high
FROM bar
GROUP BY symbol
HAVING COUNT(vol) >= 3
ORDER BY symbol;
