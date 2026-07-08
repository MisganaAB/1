import unittest

def safe_divide(a: float, b: float) -> float:
    if b ==0:
        raise ValueError("Division by zero is not allowed")
    return a/b


# test cases 

class TestSafeDivide(unittest.TestCase):

    def test_positive_numbers(self):
        self.assertEqual(safe_divide(10, 2), 5)

    def test_negative_numbers(self):
        self.assertEqual(safe_divide(-12, 3), -4)

    def test_decimal_result(self):
        self.assertEqual(safe_divide(5, 2), 2.5)

    def test_zero_numerator(self):
        self.assertEqual(safe_divide(0, 10), 0)

    def test_large_numbers(self):
        self.assertEqual(safe_divide(1000000, 1000), 1000)

    def test_division_by_zero(self):
        with self.assertRaises(ValueError):
            safe_divide(5, 0)

if __name__ == "__main__":
    unittest.main()