BEGIN;
UPDATE bar SET vol = 80
WHERE symbol = 'ALFA' AND day = '2027-01-05';
SELECT changes() AS updated;
SAVEPOINT checked;
DELETE FROM bar
WHERE symbol = 'ALFA' AND day = '2027-01-06';
ROLLBACK TO checked;
RELEASE checked;
SELECT COUNT(*) AS n, SUM(vol) AS shares
FROM bar WHERE symbol = 'ALFA';
ROLLBACK;
