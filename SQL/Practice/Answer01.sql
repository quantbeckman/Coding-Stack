WITH names(symbol, id, first, stop) AS (
  VALUES ('ALFA',17,1,5), ('ALFA',29,5,12)
),
tickets(day, symbol) AS (
  VALUES (4,'ALFA'), (5,'ALFA'),
         (6,'ALFA'), (8,'ALFA')
)
SELECT t.day, COALESCE(n.id, -1) AS security
FROM tickets AS t
LEFT JOIN names AS n
  ON n.symbol = t.symbol
 AND n.first <= t.day
 AND t.day < n.stop
ORDER BY t.day;
