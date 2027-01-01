CREATE TABLE stock (
  id TEXT PRIMARY KEY,
  currency TEXT DEFAULT 'EUR'
);
INSERT INTO stock(id, currency) VALUES ('A', NULL);
SELECT id, currency, currency IS NULL FROM stock;
