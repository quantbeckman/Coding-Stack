WITH files(path, first, stop) AS (
  VALUES ('east.parquet',1,4),
         ('west.parquet',3,5)
),
days(d) AS (VALUES (2), (3), (4), (5))
SELECT d, COUNT(path),
       CASE COUNT(path)
         WHEN 0 THEN 'gap'
         WHEN 1 THEN 'single'
         ELSE 'overlap' END
FROM days
LEFT JOIN files ON first <= d AND d < stop
GROUP BY d ORDER BY d;
