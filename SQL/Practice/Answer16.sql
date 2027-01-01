WITH buys(qty, age, premium) AS (
  VALUES (10,100,1), (20,700,4), (70,1400,8)
),
limits(ms) AS (VALUES (50), (1000), (2000)),
totals AS (
  SELECT ms, SUM(qty) AS requested,
    SUM(qty) FILTER (WHERE age <= ms) AS kept,
    SUM(qty * premium)
      FILTER (WHERE age <= ms) AS extra
  FROM limits CROSS JOIN buys
  GROUP BY ms
)
SELECT ms, COALESCE(kept, 0),
       100.0 * COALESCE(kept, 0) / requested,
       1.0 * extra / NULLIF(kept, 0)
FROM totals ORDER BY ms;
