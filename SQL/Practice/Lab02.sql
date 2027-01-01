WITH names(id, symbol, start, stop) AS (
  VALUES (17,'A',1,10), (21,'A',3,5),
         (29,'A',6,9), (44,'A',10,13)
),
span AS (
  SELECT id, start,
    MAX(stop) OVER (
      PARTITION BY symbol ORDER BY start, id
      ROWS BETWEEN UNBOUNDED PRECEDING
      AND 1 PRECEDING
    ) AS prior_stop
  FROM names
)
SELECT id, start, prior_stop
FROM span WHERE start < prior_stop
ORDER BY start, id;
