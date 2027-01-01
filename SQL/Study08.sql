SELECT
  'Traders'' Fund' AS desk,
  length('Traders'' Fund') AS n,
  substr('Traders'' Fund', 8, 1) AS mark,
  instr('Traders'' Fund', 'F') AS first_f;
