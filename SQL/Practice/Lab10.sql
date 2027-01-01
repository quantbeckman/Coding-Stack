WITH saved(id, qty) AS (
  VALUES ('X',30), ('Y',12), ('Z',NULL)
),
incoming(id, qty) AS (
  VALUES ('X',30), ('Y',15),
         ('Z',6), ('W',5)
)
SELECT i.id, CASE
  WHEN s.id IS NULL THEN 'new'
  WHEN s.qty IS NOT i.qty THEN 'review'
  ELSE 'repeat'
END
FROM incoming AS i
LEFT JOIN saved AS s ON s.id = i.id
ORDER BY i.id;
