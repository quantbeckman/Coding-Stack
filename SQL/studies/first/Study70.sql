WITH tape(event, receipt, px) AS (
  VALUES (1, 1, 100), (3, 3, 102),
         (2, 4, 101), (5, 6, 105)
)
SELECT event, receipt, px
FROM tape WHERE receipt <= 4
ORDER BY receipt DESC LIMIT 1;
