import unittest

def positions(prices):
    return [False] + [p > 50 for p in prices[:-1]]

class Timing(unittest.TestCase):
    def test_revision(self):
        closes = [51, 49, 53, 55]
        original = positions(closes)
        closes[2] = 47
        revised = positions(closes)
        self.assertEqual(original[:3], revised[:3])
        self.assertTrue(original[3])
        self.assertFalse(revised[3])

case = Timing("test_revision")
result = case.run()
print(result.testsRun, len(result.failures))
print(result.wasSuccessful())
