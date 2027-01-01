BEGIN;

CREATE TEMP TABLE fills (
  day INTEGER NOT NULL,
  id TEXT NOT NULL,
  qty INTEGER NOT NULL,
  cash INTEGER NOT NULL,
  PRIMARY KEY(day, id)
);

INSERT INTO fills VALUES
  (1,'A',4,400), (2,'B',8,820), (3,'X',3,301),
  (3,'Y',2,202), (4,'C',5,550);

CREATE TEMP VIEW bill AS
WITH totals AS (
  SELECT SUM(qty) AS shares, SUM(cash) AS cents
  FROM fills
  WHERE day = 3
)
SELECT shares, cents,
       CAST(1.0 * cents / NULLIF(shares, 0)
            AS DECIMAL(12, 1)) AS avg_cents
FROM totals;

CREATE TEMP TABLE verified (
  ok BOOLEAN NOT NULL CHECK (ok)
);

INSERT INTO verified
SELECT shares = 5 AND cents = 503 AND avg_cents = 100.6
FROM bill;

SELECT * FROM bill;

ROLLBACK;

