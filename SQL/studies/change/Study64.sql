WITH feed(stamp) AS (
  VALUES (1700000000000)
)
SELECT stamp,
   coalesce(datetime(stamp / 1000, 'unixepoch'), 'bad')
FROM feed;
