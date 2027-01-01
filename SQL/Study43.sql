CREATE TABLE tape (
  venue TEXT NOT NULL, seq INTEGER NOT NULL,
  PRIMARY KEY (venue, seq)
);
INSERT OR IGNORE INTO tape VALUES
  ('X', 1), ('Y', 1), ('X', 1);
SELECT * FROM tape ORDER BY venue, seq;
