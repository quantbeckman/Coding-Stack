CREATE TABLE queue(id TEXT, done INTEGER);
INSERT INTO queue VALUES ('A', 1), ('B', 0);
BEGIN;
DELETE FROM queue WHERE done = 1
RETURNING id;
ROLLBACK;
SELECT count(*) FROM queue;
