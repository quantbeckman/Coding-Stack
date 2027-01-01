WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, avg(px)
FROM t GROUP BY asset
HAVING count(qty) >= 2
ORDER BY asset;
