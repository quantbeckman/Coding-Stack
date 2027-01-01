WITH feed AS (
  SELECT symbol, day, px FROM bar WHERE day = '2027-01-07'
  UNION ALL
  SELECT 'ALFA', '2027-01-07', 2600
  UNION ALL
  SELECT 'BETA', '2027-01-07', 4899
)
SELECT symbol, day, COUNT(*) AS copies,
       COUNT(DISTINCT px) AS prices
FROM feed
GROUP BY symbol, day
ORDER BY symbol;
