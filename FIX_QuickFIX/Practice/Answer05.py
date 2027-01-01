import sqlite3
from pathlib import Path
from tempfile import TemporaryDirectory

with TemporaryDirectory() as d:
    path = Path(d) / "fills.db"
    for eid, q in [("E2", 4), ("E3", 6)]:
        db = sqlite3.connect(path)
        db.execute("CREATE TABLE IF NOT EXISTS f("
                   "id TEXT PRIMARY KEY, q INT)")
        row = db.execute("SELECT q FROM f "
                         "WHERE id=?", (eid,))
        old = row.fetchone()
        if old is None:
            db.execute("INSERT INTO f VALUES(?,?)",
                       (eid, q))
        elif old != (q,):
            raise ValueError("quantity conflict")
        db.commit()
        print(db.execute("SELECT sum(q) FROM f")
                .fetchone()[0])
        db.close()
