CREATE VIEW report AS
WITH totals AS (
  SELECT oid, SUM(qty) AS done, SUM(qty * px) AS cash
  FROM fill GROUP BY oid
)
SELECT o.id, o.symbol, o.wanted,
       COALESCE(t.done, 0) AS bought,
       o.wanted - COALESCE(t.done, 0) AS pending,
       t.cash * 1.0 / NULLIF(t.done, 0) AS avg_cents,
       t.cash - o.ref * t.done AS extra_cents
FROM orders AS o
LEFT JOIN totals AS t ON o.id = t.oid;

SELECT * FROM report ORDER BY id;
