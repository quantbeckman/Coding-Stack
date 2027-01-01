SELECT symbol, day, px / 100.0 AS euros
FROM bar
WHERE symbol IN ('ALFA', 'BETA')
  AND day >= '2027-01-05' AND day < '2027-01-08'
  AND (vol >= 200 OR vol IS NULL)
ORDER BY day DESC, symbol ASC
LIMIT 3;
