WITH ids(code) AS (
  VALUES ('AAA'), ('aaa'), ('BBB')
)
SELECT count(DISTINCT code COLLATE NOCASE)
FROM ids;
