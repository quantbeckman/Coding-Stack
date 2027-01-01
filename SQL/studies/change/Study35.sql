WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, count(*) AS n,
       count(*) FILTER (WHERE px >= 101) AS hits
FROM t GROUP BY asset ORDER BY asset;
