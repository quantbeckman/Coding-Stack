WITH d(day) AS (
  VALUES ('2027-01-03'), ('2027-01-04')
)
SELECT day, date(day, '+1 day', 'weekday 1')
FROM d ORDER BY day;
