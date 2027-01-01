WITH report(day) AS (
  VALUES ('2028-03-16')
)
SELECT day,
       date(day, '-1 day', 'start of month')
FROM report;
