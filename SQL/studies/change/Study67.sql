WITH flows(day, n) AS (
  VALUES ('2026-01-15', 40), ('2027-01-15', 70)
)
SELECT strftime('%Y-%m', day) AS bucket, sum(n)
FROM flows
GROUP BY bucket ORDER BY bucket;
