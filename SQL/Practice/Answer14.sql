WITH fills(id, qty, cash) AS (
  VALUES ('X',6,602), ('Y',4,404)
),
bill AS (
  SELECT SUM(qty) AS shares, SUM(cash) AS cents
  FROM fills
)
SELECT shares, cents,
       1.0 * cents / NULLIF(shares, 0)
FROM bill;
