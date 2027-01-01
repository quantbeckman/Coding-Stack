"""Integration checks. Each context starts a new pair of FIX sessions."""
from decimal import Decimal
import unittest

from broker import Broker


class SessionTests(unittest.TestCase):
    def test_partial_then_cancel(self):
        with Broker() as desk:
            desk.buy("A1", "ACME", 10, "25.00")
            ack, partial = desk.receive(), desk.receive()
            self.assertIn("|35=D|", desk.requests[0])
            self.assertIn("|49=DESK|", desk.requests[0])
            self.assertIn("|56=SIM|", desk.requests[0])
            self.assertIn("|35=8|", ack.wire)
            self.assertIn("|49=SIM|", ack.wire)
            self.assertIn("|56=DESK|", ack.wire)
            self.assertEqual((ack.kind, ack.exec_type, ack.ord_status), ("NEW", "0", "0"))
            self.assertEqual((ack.last_qty, ack.cum_qty, ack.leaves_qty), (None, 0, 10))
            self.assertEqual((partial.kind, partial.exec_type, partial.ord_status),
                             ("PARTIAL", "F", "1"))
            self.assertEqual((partial.last_qty, partial.cum_qty, partial.leaves_qty), (4, 4, 6))
            self.assertEqual(partial.avg_px, Decimal("25.00"))
            self.assertIn("|32=4|", partial.wire)

            desk.cancel("C1", "A1")
            canceled = desk.receive()
            self.assertIn("|35=F|", desk.requests[-1])
            self.assertIn("|41=A1|", desk.requests[-1])
            self.assertIn("|38=10|", desk.requests[-1])
            self.assertEqual((canceled.cl_ord_id, canceled.orig_cl_ord_id), ("C1", "A1"))
            self.assertEqual(canceled.kind, "CANCELED")
            self.assertEqual((canceled.last_qty, canceled.cum_qty, canceled.leaves_qty),
                             (None, 4, 0))
            self.assertNotIn("|32=", canceled.wire)
            self.assertEqual({r.order_id for r in (ack, partial, canceled)}, {"O1"})
            self.assertEqual([r.exec_id for r in (ack, partial, canceled)], ["E1", "E2", "E3"])

    def test_full_then_late_cancel(self):
        with Broker() as desk:
            desk.buy("B1", "ACME", 3, "25.01")
            self.assertEqual(desk.receive().kind, "NEW")
            fill = desk.receive()
            self.assertEqual((fill.kind, fill.last_qty, fill.leaves_qty), ("FILLED", 3, 0))
            self.assertEqual(fill.avg_px, Decimal("25"))
            desk.cancel("C2", "B1")
            late = desk.receive()
            self.assertEqual((late.kind, late.ord_status), ("CANCEL_REJECT", "2"))
            self.assertEqual(late.orig_cl_ord_id, "B1")
            self.assertEqual(late.text, "Too late to cancel")
            self.assertIn("|35=9|", late.wire)
            self.assertIsNone(late.exec_type)
            self.assertIsNone(late.cum_qty)

    def test_wrong_symbol(self):
        with Broker() as desk:
            desk.buy("Z1", "BAD", 1, "25.00")
            r = desk.receive()
            self.assertEqual((r.kind, r.exec_type, r.ord_status), ("REJECTED", "8", "8"))
            self.assertEqual(r.text, "Unknown symbol")
            self.assertIn("|103=1|", r.wire)

    def test_passive_order_and_timeout(self):
        with Broker() as desk:
            desk.buy("P1", "ACME", 4, "24.99")
            self.assertEqual(desk.receive().kind, "NEW")
            with self.assertRaises(TimeoutError):
                desk.receive(timeout=0.1)
            desk.cancel("C3", "P1")
            r = desk.receive()
            self.assertEqual((r.kind, r.cum_qty, r.leaves_qty), ("CANCELED", 0, 0))

    def test_local_checks_and_id_reuse(self):
        with Broker() as desk:
            for qty, limit in [(0, "25"), (True, "25"), (1, "25.001"), (1, 25.0)]:
                with self.assertRaises(ValueError):
                    desk.buy("A", "ACME", qty, limit)
            with self.assertRaises(ValueError):
                desk.buy("A", "A\nB", 2, "25")
            with self.assertRaises(ValueError):
                desk.cancel("C", "A")
            desk.buy("A", "ACME", 4, "25")
            with self.assertRaises(ValueError):
                desk.buy("A", "ACME", 4, "25")
            self.assertEqual(desk.receive().kind, "NEW")
            self.assertEqual(desk.receive().kind, "FILLED")
            self.assertEqual(len(desk.requests), 1)
        with self.assertRaises(ConnectionError):
            desk.receive()


if __name__ == "__main__":
    unittest.main()
