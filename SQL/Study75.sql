WITH raw(doc) AS (
  VALUES ('{"bid":101,"ask":103}')
)
SELECT json_extract(doc, '$.bid'),
       typeof(json_extract(doc, '$.bid'))
FROM raw;
