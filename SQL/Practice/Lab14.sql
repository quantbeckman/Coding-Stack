WITH fills(id, qty, cash) AS (
  VALUES ('X',3,301), ('Y',2,202)
),
bill AS (
  SELECT SUM(qty) AS shares, SUM(cash) AS cents
  FROM fills
)
SELECT shares, cents,
       1.0 * cents / NULLIF(shares, 0)
FROM bill;
