CREATE TABLE quote(
  sym TEXT, seen INTEGER, px INTEGER
);
INSERT INTO quote VALUES
  ('A',12,99), ('A',24,101),
  ('A',32,98), ('B',23,50);
CREATE INDEX lookup ON quote(sym, seen, px);

SELECT seqno, name
FROM pragma_index_info('lookup')
ORDER BY seqno;

SELECT px FROM quote
WHERE sym = 'A' AND seen <= 30
ORDER BY seen DESC LIMIT 1;
