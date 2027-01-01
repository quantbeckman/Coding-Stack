WITH bars(day, px) AS (
  VALUES ('2027-02-01', 100),
         ('2027-10-01', 103)
)
SELECT day, px FROM bars
ORDER BY day;
