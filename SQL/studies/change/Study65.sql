WITH times(t0, t1) AS (
  VALUES ('2027-01-04 23:59:30',
          '2027-01-05 00:01:00')
)
SELECT round((julianday(t1) - julianday(t0))
             * 86400, 3) FROM times;
