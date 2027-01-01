from datetime import datetime, timezone

t = datetime.fromisoformat("2025-01-02T09:30-05:00")
u = t.replace(tzinfo=timezone.utc)
print(u.isoformat(), t == u)
