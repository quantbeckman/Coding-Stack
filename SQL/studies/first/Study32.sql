WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, count(px) AS observations,
       count(DISTINCT px) AS levels
FROM t GROUP BY asset ORDER BY asset;
