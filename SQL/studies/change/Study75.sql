WITH raw(doc) AS (
  VALUES ('{"bid":101,"ask":103}')
)
SELECT json_extract(doc, '$.last'),
       typeof(json_extract(doc, '$.last'))
FROM raw;
