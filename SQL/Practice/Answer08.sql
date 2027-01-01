WITH orders(id) AS (VALUES (7), (8)),
fills(id, cash) AS (VALUES (7,400), (7,600)),
fees(id, cost) AS (VALUES (7,4), (7,6), (7,2), (8,3)),
purchases AS (
  SELECT id, SUM(cash) AS bill
  FROM fills GROUP BY id
),
charges AS (
  SELECT id, SUM(cost) AS extra
  FROM fees GROUP BY id
)
SELECT o.id, COALESCE(p.bill, 0),
       COALESCE(c.extra, 0),
       COALESCE(p.bill, 0) + COALESCE(c.extra, 0)
FROM orders AS o
LEFT JOIN purchases AS p ON p.id = o.id
LEFT JOIN charges AS c ON c.id = o.id
ORDER BY o.id;
