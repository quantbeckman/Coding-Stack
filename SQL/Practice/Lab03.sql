WITH notices(known, entry) AS (
  VALUES (3,5), (7,6)
),
review(cut, day) AS (
  VALUES (4,5), (5,5), (7,5)
)
SELECT cut, day,
  (SELECT CASE WHEN entry <= r.day
          THEN 'member' ELSE 'outside' END
   FROM notices
   WHERE known <= r.cut
   ORDER BY known DESC LIMIT 1)
FROM review AS r
ORDER BY cut;
