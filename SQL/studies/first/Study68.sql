WITH releases(known, value) AS (
  VALUES ('09:00', 11), ('11:30', 15), ('15:00', 12)
)
SELECT known, value
FROM releases
WHERE known <= '11:30'
ORDER BY known DESC LIMIT 1;
