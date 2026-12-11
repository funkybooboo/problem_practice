import ast
import inspect
import random
import unittest
from math import prod

from solution import Solution


def brute(nums):
    """Reference implementation: O(n^2), no division."""
    return [prod(nums[:i] + nums[i + 1 :]) for i in range(len(nums))]


class TestProductExceptSelfExamples(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def test_example_1(self):
        self.assertEqual(self.sol.productExceptSelf([1, 2, 4, 6]), [48, 24, 12, 8])

    def test_example_2(self):
        self.assertEqual(self.sol.productExceptSelf([-1, 0, 1, 2, 3]), [0, -6, 0, 0, 0])


class TestProductExceptSelfBasics(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def test_two_elements(self):
        self.assertEqual(self.sol.productExceptSelf([2, 3]), [3, 2])

    def test_two_negatives(self):
        self.assertEqual(self.sol.productExceptSelf([-2, -3]), [-3, -2])

    def test_all_ones(self):
        self.assertEqual(self.sol.productExceptSelf([1, 1, 1, 1]), [1, 1, 1, 1])

    def test_single_zero(self):
        self.assertEqual(self.sol.productExceptSelf([1, 2, 0, 4]), [0, 0, 8, 0])

    def test_single_zero_with_negatives(self):
        self.assertEqual(self.sol.productExceptSelf([-1, 0, -2]), [0, 2, 0])

    def test_two_zeros(self):
        self.assertEqual(self.sol.productExceptSelf([0, 5, 0, 7]), [0, 0, 0, 0])

    def test_all_zeros(self):
        self.assertEqual(self.sol.productExceptSelf([0, 0, 0]), [0, 0, 0])

    def test_leading_and_trailing_negatives(self):
        self.assertEqual(self.sol.productExceptSelf([-2, 3, -4]), [-12, 8, -6])

    def test_result_is_list_of_ints(self):
        out = self.sol.productExceptSelf([1, 2, 3])
        self.assertIsInstance(out, list)
        self.assertTrue(all(isinstance(x, int) for x in out))

    def test_length_matches_input(self):
        nums = [3, 1, 4, 1, 5, 9, 2, 6]
        self.assertEqual(len(self.sol.productExceptSelf(nums)), len(nums))

    def test_input_not_mutated(self):
        nums = [1, 2, 3, 4]
        original = list(nums)
        self.sol.productExceptSelf(nums)
        self.assertEqual(nums, original)


class TestProductExceptSelfEdgeValues(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def test_min_value_boundary(self):
        self.assertEqual(self.sol.productExceptSelf([-30, 1]), [1, -30])

    def test_max_value_boundary(self):
        self.assertEqual(self.sol.productExceptSelf([30, -1]), [-1, 30])

    def test_all_thirty(self):
        self.assertEqual(self.sol.productExceptSelf([30, 30]), [30, 30])

    def test_mixed_extremes(self):
        nums = [-30, 30, -1, 1]
        self.assertEqual(self.sol.productExceptSelf(nums), brute(nums))

    def test_large_but_safe_products(self):
        nums = [2] * 20
        self.assertEqual(self.sol.productExceptSelf(nums), [2**19] * 20)


class TestProductExceptSelfRandomized(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def test_matches_brute_force(self):
        rng = random.Random(1234)
        for _ in range(100):
            n = rng.randint(2, 12)
            nums = [rng.randint(-5, 5) for _ in range(n)]
            with self.subTest(nums=nums):
                self.assertEqual(self.sol.productExceptSelf(nums), brute(nums))

    def test_matches_brute_force_with_zeros(self):
        rng = random.Random(99)
        for _ in range(50):
            n = rng.randint(2, 10)
            nums = [rng.choice([0, 0, 1, -1, 2, -3]) for _ in range(n)]
            with self.subTest(nums=nums):
                self.assertEqual(self.sol.productExceptSelf(nums), brute(nums))


class TestProductExceptSelfConstraints(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def test_no_division_operator(self):
        tree = ast.parse(inspect.getsource(Solution))
        divs = [
            n
            for n in ast.walk(tree)
            if isinstance(n, ast.BinOp) and isinstance(n.op, ast.Div)
        ]
        self.assertEqual(divs, [], "solution should avoid the division operator")

    def test_moderate_size_input(self):
        nums = [(-1) ** i for i in range(2_000)]
        out = self.sol.productExceptSelf(nums)
        # 1000 negatives: excluding a -1 leaves an odd count, so the sign flips
        self.assertEqual(out, nums)

    def test_moderate_size_with_zeros(self):
        nums = [0] + [1] * 1_999
        out = self.sol.productExceptSelf(nums)
        self.assertEqual(out, [1] + [0] * 1_999)


if __name__ == "__main__":
    unittest.main(verbosity=2)
