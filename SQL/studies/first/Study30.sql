WITH sizes(q) AS (
  VALUES (10), (50)
), fees(cents) AS (
  VALUES (1), (3)
)
SELECT q, cents, q * cents AS charge
FROM sizes CROSS JOIN fees
ORDER BY q, cents;
