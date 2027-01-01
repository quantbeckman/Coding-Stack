"""Reproduce the session overlap and the five-share bill in DuckDB."""
from decimal import Decimal
from pathlib import Path
from tempfile import TemporaryDirectory

import duckdb


def check(db, folder):
    # Day, ticket, shares and cents. All tickets concern the same stock.
    files = {
        "east.parquet": [(1, "A", 4, 400), (2, "B", 8, 820), (3, "X", 3, 301)],
        "west.parquet": [(3, "Y", 2, 202), (4, "C", 5, 550)],
    }
    for name, rows in files.items():
        db.execute("CREATE TABLE batch(day INT, id VARCHAR, qty INT, cash INT)")
        db.executemany("INSERT INTO batch VALUES (?, ?, ?, ?)", rows)
        db.table("batch").write_parquet(str(folder / name))
        db.execute("DROP TABLE batch")

    # Read the saved files again. Day 3 has two sources, but two distinct tickets.
    db.read_parquet(str(folder / "*.parquet"), filename=True).create_view("fills")
    counts = db.execute("""
        SELECT d, COUNT(DISTINCT filename)
        FROM range(2, 6) AS days(d)
        LEFT JOIN fills ON d = day
        GROUP BY d ORDER BY d
    """).fetchall()
    if counts != [(2, 1), (3, 2), (4, 1), (5, 0)]:
        raise ValueError(counts)
    print("files", *[n for d, n in counts])

    tickets = db.execute("SELECT id FROM fills WHERE day = 3 ORDER BY id").fetchall()
    if tickets != [("X",), ("Y",)]:
        raise ValueError(tickets)
    db.execute(Path(__file__).with_name("report.sql").read_text(encoding="utf-8"))
    bill = db.execute("SELECT * FROM bill").fetchone()
    if bill != (5, 503, Decimal("100.6")):
        raise ValueError(bill)
    print(*bill, sep="|")


if __name__ == "__main__":
    with TemporaryDirectory() as folder, duckdb.connect(":memory:") as db:
        check(db, Path(folder))
