SELECT symbol, day, px
FROM bar
WHERE symbol = COALESCE(:ticker, 'ALFA')
ORDER BY day DESC LIMIT 2;
