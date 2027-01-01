CREATE TABLE trade (
  qty INTEGER NOT NULL CHECK(qty >= 0)
);
INSERT OR IGNORE INTO trade VALUES
  (-1), (0), (3), (NULL);
SELECT count(*), sum(qty) FROM trade;
