import json, sqlite3
from pathlib import Path
rows = json.loads(Path("reports.json").read_text())
db = sqlite3.connect("orders.db")
r, final = rows[1:]
old = db.execute(
    "SELECT qty FROM fills WHERE ord=? AND ex=?",
    (r["order_id"], r["exec_id"])).fetchone()
assert old == (r["last_qty"],)
assert r["order_id"] == final["order_id"]
assert final["kind"] == "CANCELED"
assert old[0] == final["cum_qty"]
print(old[0], final["leaves_qty"])
db.close()
