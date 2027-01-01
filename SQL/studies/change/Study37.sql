WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT count(*), total(qty), typeof(total(qty))
FROM t
WHERE asset = 'C';
