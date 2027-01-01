CREATE TABLE mark(sym TEXT PRIMARY KEY, px INT);
INSERT INTO mark VALUES ('A',100);
CREATE VIEW latest AS SELECT * FROM mark;

BEGIN;
CREATE TEMP TABLE snapshot AS SELECT * FROM mark;
SELECT px FROM snapshot;
UPDATE mark SET px = 103 WHERE sym = 'A';

SELECT s.px, l.px, 20 * (l.px - s.px)
FROM snapshot AS s JOIN latest AS l USING(sym);
ROLLBACK;
SELECT px FROM latest;
