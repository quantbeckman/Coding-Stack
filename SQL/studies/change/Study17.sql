WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT count(nullif(vol, 0)) AS n,
       avg(nullif(vol, 0)) AS mean_volume
FROM q;
