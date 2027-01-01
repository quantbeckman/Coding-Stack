WITH feed(stamp) AS (
  VALUES (1700000000000)
)
SELECT stamp,
   coalesce(datetime(stamp, 'unixepoch'), 'bad')
FROM feed;
