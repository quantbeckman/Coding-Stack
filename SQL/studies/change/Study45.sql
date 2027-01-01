PRAGMA foreign_keys = ON;
CREATE TABLE asset(id TEXT PRIMARY KEY);
CREATE TABLE position(
  id TEXT REFERENCES asset(id) ON UPDATE SET NULL
);
INSERT INTO asset VALUES ('A');
INSERT INTO position VALUES ('A');
UPDATE asset SET id = 'B' WHERE id = 'A';
SELECT id, id IS NULL FROM position;
