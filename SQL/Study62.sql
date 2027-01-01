WITH report(day) AS (
  VALUES ('2028-03-16')
)
SELECT day,
       date(day, 'start of month', '-1 day')
FROM report;
