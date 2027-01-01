WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT group_concat(px, ' / ')
FROM (
  SELECT px FROM t
  WHERE asset = 'A'
  ORDER BY px DESC
);
