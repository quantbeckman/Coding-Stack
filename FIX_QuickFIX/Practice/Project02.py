import json, sqlite3
from pathlib import Path
rows = json.loads(Path("reports.json").read_text())
db = sqlite3.connect("orders.db")
with db:
    db.execute("DROP TABLE IF EXISTS fills")
    db.execute("""CREATE TABLE fills(
      ord TEXT, ex TEXT, qty INTEGER,
      PRIMARY KEY(ord, ex))""")
    r = rows[1]
    assert r["kind"] == "PARTIAL"
    db.execute("INSERT INTO fills VALUES(?,?,?)",
      (r["order_id"], r["exec_id"], r["last_qty"]))
db.close()
print(r["cum_qty"], r["leaves_qty"])
