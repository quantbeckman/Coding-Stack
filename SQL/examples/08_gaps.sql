WITH calendar(day) AS (
  VALUES ('2027-01-04'), ('2027-01-05'),
         ('2027-01-06'), ('2027-01-07')
)
SELECT a.symbol, c.day
FROM asset AS a CROSS JOIN calendar AS c
WHERE NOT EXISTS (
  SELECT 1 FROM bar AS b
  WHERE b.symbol = a.symbol AND b.day = c.day
)
ORDER BY a.symbol, c.day;
