CREATE TABLE holding(
  id TEXT PRIMARY KEY, qty INTEGER
);
INSERT INTO holding VALUES ('A', 10);
INSERT INTO holding VALUES ('A', 3)
ON CONFLICT(id) DO UPDATE
SET qty = holding.qty + excluded.qty;
SELECT * FROM holding;
