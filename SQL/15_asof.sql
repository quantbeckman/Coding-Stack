CREATE TABLE revision (
  symbol TEXT, day TEXT, known TEXT, vol INTEGER,
  PRIMARY KEY (symbol, day, known),
  FOREIGN KEY (symbol, day) REFERENCES bar(symbol, day)
) STRICT;
INSERT INTO revision VALUES
  ('ALFA','2027-01-05','2027-01-05 17:00',NULL),
  ('ALFA','2027-01-05','2027-01-06 09:00',80);
WITH cuts(ts) AS (
  VALUES ('2027-01-05 18:00'), ('2027-01-06 10:00')
)
SELECT ts, (
  SELECT vol FROM revision
  WHERE symbol = 'ALFA' AND day = '2027-01-05'
    AND known <= cuts.ts
  ORDER BY known DESC LIMIT 1
) AS visible FROM cuts ORDER BY ts;
