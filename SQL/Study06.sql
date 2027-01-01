SELECT
  '12.75' AS raw,
  CAST('12.75' AS INTEGER) AS qty,
  4 * CAST('12.75' AS INTEGER) AS value,
  typeof(CAST('12.75' AS INTEGER)) AS kind;
