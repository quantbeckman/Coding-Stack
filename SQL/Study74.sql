WITH batches(payload) AS (
  VALUES ('[20,5,15]')
)
SELECT j.key, j.value
FROM batches b, json_each(b.payload) AS j
WHERE j.key >= 0
ORDER BY j.key;
