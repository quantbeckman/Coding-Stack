PRAGMA foreign_keys = OFF;
CREATE TABLE asset(id TEXT PRIMARY KEY);
CREATE TABLE tape(
  id TEXT REFERENCES asset(id)
);
INSERT INTO asset VALUES ('A'), ('Z');
INSERT INTO tape VALUES ('A'), ('Z');
SELECT count(*) FROM pragma_foreign_key_check;
