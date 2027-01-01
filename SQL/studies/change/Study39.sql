WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT x.asset, x.px, x.qty FROM t x
WHERE x.px = (
  SELECT min(y.px) FROM t y
  WHERE y.asset = x.asset
)
ORDER BY x.asset, x.qty;
