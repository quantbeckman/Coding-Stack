"""Chapter 10. Run this file from the broker directory after make."""
from broker import Broker


def inspect_order():
    with Broker() as desk:
        desk.buy("A1", "ACME", 10, "25.00")
        ack = desk.receive()
        trade = desk.receive()
        desk.cancel("C1", "A1")
        final = desk.receive()

        print(ack.kind, ack.leaves_qty)
        print(trade.kind, trade.last_qty,
              trade.cum_qty, trade.leaves_qty)
        print(final.kind, final.cum_qty,
              final.leaves_qty)

        print(desk.requests[0])
        print(ack.wire)
        print(trade.wire)
        print(desk.requests[1])
        print(final.wire)
        assert trade.order_id == final.order_id
        assert final.orig_cl_ord_id == "A1"
        assert final.cum_qty == 4
        assert final.leaves_qty == 0


def passive_order():
    with Broker() as desk:
        desk.buy("P1", "ACME", 10, "24.99")
        ack = desk.receive()
        print(ack.kind, ack.leaves_qty)
        try:
            desk.receive(timeout=0.1)
        except TimeoutError:
            print("No further report yet")
        desk.cancel("C3", "P1")
        final = desk.receive()
        print(final.kind, final.cum_qty,
              final.leaves_qty)
        assert final.kind == "CANCELED"
        assert final.cum_qty == 0


if __name__ == "__main__":
    inspect_order()
    passive_order()
