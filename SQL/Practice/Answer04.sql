WITH feed(sym, day, seen, seq, px) AS (
  VALUES ('A',4,20,7,100), ('A',4,20,8,103),
         ('B',4,18,6,42), ('A',4,25,9,105)
),
ranked AS (
  SELECT sym, day, seq, px,
    ROW_NUMBER() OVER (
      PARTITION BY sym, day
      ORDER BY seen DESC, seq DESC
    ) AS pos
  FROM feed WHERE (seen, seq) <= (20, 7)
)
SELECT sym, day, seq, px
FROM ranked WHERE pos = 1
ORDER BY sym, day;
