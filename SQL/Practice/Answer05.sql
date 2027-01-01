WITH log(seen, px) AS (
  VALUES (10,103), (15,NULL), (35,102)
),
reviews(cut) AS (VALUES (5), (10), (17), (35))
SELECT r.cut,
  CASE WHEN l.seen IS NULL THEN 'none'
       WHEN l.px IS NULL THEN 'withdrawn'
       ELSE 'valid' END,
  COALESCE(l.px, -1)
FROM reviews AS r
LEFT JOIN log AS l ON l.seen = (
  SELECT MAX(seen) FROM log
  WHERE seen <= r.cut AND px IS NOT NULL
)
ORDER BY r.cut;
