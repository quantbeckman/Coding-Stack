"""Run three independent limit orders through the loopback session."""
import sys
from broker import Broker, Report


def show(r: Report) -> None:
    print(r.kind, r.cl_ord_id, r.order_id, r.exec_id or "-",
          f"{r.exec_type or '-'}/{r.ord_status}",
          *("-" if x is None else x for x in
            (r.last_qty, r.cum_qty, r.leaves_qty)))


if __name__ == "__main__":
    if len(sys.argv) > 2:
        raise SystemExit("usage: python3 demo.py [session.cfg]")
    profile = sys.argv[1] if len(sys.argv) == 2 else None
    with Broker(profile) as desk:
        print("Event Client Order Exec Type/Status Last Cum Leaves")
        desk.buy("A1", "ACME", 10, "25.00")
        show(desk.receive())
        show(desk.receive())
        desk.cancel("C1", "A1")
        show(desk.receive())

        desk.buy("B1", "ACME", 3, "25.00")
        show(desk.receive())
        show(desk.receive())
        desk.cancel("C2", "B1")
        show(desk.receive())

        desk.buy("Z1", "BAD", 1, "25.00")
        show(desk.receive())
