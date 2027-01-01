WITH quotes(at_time) AS (
  VALUES ('2027-01-04 10:00:00+01:00'),
         ('2027-01-04 09:30:00Z')
)
SELECT at_time, datetime(at_time)
FROM quotes
ORDER BY datetime(at_time);
