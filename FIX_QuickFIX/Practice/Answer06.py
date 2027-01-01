import sqlite3

db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE fills(id TEXT, q INT)")
db.execute("CREATE TABLE reader(pos INT)")
db.execute("INSERT INTO reader VALUES(41)")
db.commit()
stop = False
try:
    with db:
        db.execute("INSERT INTO fills "
                   "VALUES('E2',4)")
        if stop:
            raise RuntimeError("interrupted")
        db.execute("UPDATE reader SET pos=42")
except RuntimeError:
    print("rolled back")
print(db.execute("SELECT count(*) FROM fills")
        .fetchone()[0])
print(db.execute("SELECT pos FROM reader")
        .fetchone()[0])
db.close()
