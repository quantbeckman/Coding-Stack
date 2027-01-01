SELECT
  'AB' || '/' || 'C' AS first,
  'A' || '/' || 'BC' AS second,
  ('AB' || '/' || 'C') =
  ('A' || '/' || 'BC') AS collision;
