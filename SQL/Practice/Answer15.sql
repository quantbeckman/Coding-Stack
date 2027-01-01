WITH q(sent, seen, ask) AS (
  VALUES (100,115,2500), (150,190,2504),
         (205,212,2503)
),
orders(id, t) AS (VALUES (1,170), (2,210))
SELECT o.id, q.ask, o.t - q.sent, o.t - q.seen
FROM orders AS o
JOIN q ON q.seen = (
  SELECT MAX(seen) FROM q
  WHERE sent <= o.t
)
ORDER BY o.id;
