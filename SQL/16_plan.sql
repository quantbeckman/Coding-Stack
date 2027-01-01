EXPLAIN QUERY PLAN
SELECT symbol, px FROM bar WHERE day = '2027-01-07';

CREATE INDEX by_day ON bar(day, symbol, px);

EXPLAIN QUERY PLAN
SELECT symbol, px FROM bar WHERE day = '2027-01-07';

SELECT symbol, px FROM bar
WHERE day = '2027-01-07' ORDER BY symbol;
