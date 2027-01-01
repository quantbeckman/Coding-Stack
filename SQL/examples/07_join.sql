SELECT a.symbol, a.currency, COUNT(b.day) AS n,
       COUNT(*) AS joined_rows
FROM asset AS a
LEFT JOIN bar AS b ON a.symbol = b.symbol
                  AND b.day >= '2027-01-05'
GROUP BY a.symbol, a.currency
ORDER BY a.symbol;
