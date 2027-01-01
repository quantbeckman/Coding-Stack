import sys, json
from pathlib import Path
from dataclasses import asdict
sys.path.insert(0, str(Path("../broker").resolve()))
from broker import Broker

with Broker() as desk:
    desk.buy("A1", "ACME", 10, "25.00")
    rows = [desk.receive(), desk.receive()]
    desk.cancel("C1", "A1")
    rows.append(desk.receive())
data = [asdict(r) for r in rows]
Path("reports.json").write_text(
    json.dumps(data, default=str))
for r in rows:
    print(r.kind, r.cum_qty, r.leaves_qty)
