import csv
from datetime import datetime, timezone
from pathlib import Path

path = Path("demo_quotes.csv")
with path.open("w", newline="", encoding="utf-8") as f:
    out = csv.writer(f)
    out.writerow(["time", "name", "price"])
    out.writerow(["2026-01-08T09:31:00-05:00", "A, Inc", 51])
    out.writerow(["2026-01-08T14:30:00+00:00", "A, Inc", 50])
rows = []
with path.open(newline="", encoding="utf-8") as f:
    for row in csv.DictReader(f):
        t = datetime.fromisoformat(row["time"])
        rows.append((t.astimezone(timezone.utc), row["price"]))
for t, p in sorted(rows):
    print(t.isoformat(), p)
