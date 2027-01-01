CREATE TABLE deal(
  px INTEGER, qty INTEGER,
  cash INTEGER GENERATED ALWAYS AS (px * qty)
    VIRTUAL
);
INSERT INTO deal(px, qty) VALUES (103, 5);
UPDATE deal SET px = 104;
SELECT px, qty, cash FROM deal;
