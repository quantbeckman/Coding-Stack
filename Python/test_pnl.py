import unittest
from pnl import profit

class CheckTrade(unittest.TestCase):
    def test_round_trip(self):
        self.assertEqual(profit(12, 5000, 5125, fees=70), 1430)
        self.assertEqual(profit(2, 5100, 5000), -200)
        with self.assertRaises(ValueError):
            profit(1, 50, 50, fees=-1)
