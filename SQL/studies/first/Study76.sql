CREATE TABLE orders(id TEXT, live INTEGER);
CREATE UNIQUE INDEX one_live ON orders(id)
WHERE live = 1;
INSERT OR IGNORE INTO orders VALUES
  ('A', 0), ('A', 0), ('A', 1), ('A', 1);
SELECT live, count(*) FROM orders
GROUP BY live ORDER BY live;
