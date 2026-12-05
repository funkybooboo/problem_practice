import unittest

from solution import addBinary


class TestAddBinary(unittest.TestCase):

    def test_lc_example_1(self):
        # 11 (3) + 1 (1) = 100 (4)
        self.assertEqual(addBinary("11", "1"), "100")

    def test_lc_example_2(self):
        # 1010 (10) + 1011 (11) = 10101 (21)
        self.assertEqual(addBinary("1010", "1011"), "10101")

    def test_zeros(self):
        self.assertEqual(addBinary("0", "0"), "0")

    def test_one_plus_one(self):
        self.assertEqual(addBinary("1", "1"), "10")

    def test_same_length_carry_chain(self):
        # 111 (7) + 111 (7) = 1110 (14)
        self.assertEqual(addBinary("111", "111"), "1110")

    def test_unequal_lengths(self):
        # 1 (1) + 111 (7) = 1000 (8)
        self.assertEqual(addBinary("1", "111"), "1000")

    def test_long_strings(self):
        a = "1" * 500
        b = "1"
        # 2^500 - 1 + 1 = 2^500 -> 1 followed by 500 zeros
        self.assertEqual(addBinary(a, b), "1" + "0" * 500)

    def test_max_length_inputs(self):
        # (2^n - 1) + (2^n - 1) = 2^(n+1) - 2 -> n ones followed by a zero
        a = "1" * 10000
        self.assertEqual(addBinary(a, a), "1" * 10000 + "0")


if __name__ == "__main__":
    unittest.main()
