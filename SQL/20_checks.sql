BEGIN;
INSERT INTO fill VALUES ('Z',2,5,4901);
SELECT pending, extra_cents FROM report WHERE id = 2;

INSERT INTO fill VALUES ('W',2,16,4900);
SELECT id, pending FROM report WHERE pending < 0;
ROLLBACK;

SELECT (SELECT COUNT(*) FROM report) =
       (SELECT COUNT(*) FROM orders) AS same_size;

SELECT id FROM report
WHERE bought + pending <> wanted OR pending < 0;
