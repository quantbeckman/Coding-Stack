SELECT
  '12.75' AS raw,
  CAST('12.75' AS REAL) AS qty,
  4 * CAST('12.75' AS REAL) AS value,
  typeof(CAST('12.75' AS REAL)) AS kind;
