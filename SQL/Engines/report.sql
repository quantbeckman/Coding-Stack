-- The decision day is shared by the two supplier files in Lab13.
CREATE TEMP VIEW bill AS
WITH totals AS (
  SELECT SUM(qty) AS shares, SUM(cash) AS cents
  FROM fills
  WHERE day = 3
)
SELECT shares, cents,
       CAST(1.0 * cents / NULLIF(shares, 0)
            AS DECIMAL(12, 1)) AS avg_cents
FROM totals;
