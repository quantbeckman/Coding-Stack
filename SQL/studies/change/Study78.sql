CREATE TABLE trades(q INTEGER);
INSERT INTO trades VALUES (7), ('n/a');
SELECT q, typeof(q)
FROM trades
ORDER BY q;
