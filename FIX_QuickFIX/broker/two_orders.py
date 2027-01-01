"""Chapter 10. Identify the owner of a fill when two orders share one symbol."""
from broker import Broker

with Broker() as desk:
    desk.buy("A1", "ACME", 10, "24.99")
    first = desk.receive()
    desk.buy("B1", "ACME", 3, "25.00")
    second = desk.receive()
    fill = desk.receive()
    assert first.order_id != second.order_id
    assert fill.order_id == second.order_id
    assert fill.cum_qty == 3
    desk.cancel("K1", "A1")
    final = desk.receive()
    assert final.order_id == first.order_id
    assert final.orig_cl_ord_id == "A1"
    assert final.cum_qty == 0
    assert final.leaves_qty == 0
    print(fill.kind, fill.cl_ord_id, fill.cum_qty)
    print(final.kind, final.orig_cl_ord_id, final.cum_qty)
