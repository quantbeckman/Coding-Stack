CREATE TABLE trades(q INTEGER) STRICT;
INSERT INTO trades VALUES (7), ('12');
SELECT q, typeof(q)
FROM trades
ORDER BY q;
