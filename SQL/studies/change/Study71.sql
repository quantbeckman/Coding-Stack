WITH RECURSIVE horizon(k) AS (
  SELECT 1
  UNION ALL
  SELECT k + 1 FROM horizon WHERE k <= 4
)
SELECT k FROM horizon ORDER BY k;
