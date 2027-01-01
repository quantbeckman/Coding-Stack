CREATE TABLE assets(code TEXT);
CREATE UNIQUE INDEX symbols
ON assets(upper(trim(code)));
INSERT OR IGNORE INTO assets VALUES
  ('AB'), ('ab'), (' AB ');
SELECT count(*) FROM assets;
