PRAGMA foreign_keys = ON;
CREATE TABLE asset (
  symbol TEXT PRIMARY KEY,
  currency TEXT NOT NULL DEFAULT 'EUR',
  CHECK (length(symbol) > 0)
) STRICT;

INSERT INTO asset(symbol)
VALUES ('ALFA'), ('BETA'), ('GAMA');

SELECT * FROM asset ORDER BY symbol;
