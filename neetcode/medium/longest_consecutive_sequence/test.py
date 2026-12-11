import random
import time
import unittest

from solution import Solution


class TestLongestConsecutive(unittest.TestCase):
    def setUp(self) -> None:
        self.sol = Solution()

    def test_example_1(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([2, 20, 4, 10, 3, 4, 5]), 4)

    def test_example_2(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([0, 3, 2, 5, 4, 6, 1, 1]), 7)

    def test_empty(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([]), 0)

    def test_single_element(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([42]), 1)

    def test_single_negative_element(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([-7]), 1)

    def test_all_duplicates(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([5, 5, 5, 5, 5]), 1)

    def test_no_consecutive_pairs(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([1, 3, 5, 7, 9]), 1)

    def test_two_runs_of_length_two(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([1, 2, 10, 11]), 2)

    def test_chooses_longer_run(self) -> None:
        self.assertEqual(
            self.sol.longestConsecutive([1, 2, 3, 10, 11, 12, 13, 14, 15]), 6
        )

    def test_duplicates_inside_run(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([1, 1, 2, 2, 3, 3, 3]), 3)

    def test_duplicates_do_not_extend_run(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([1, 1, 1, 2, 4]), 2)

    def test_negative_run(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([-3, -2, -1, 0]), 4)

    def test_run_crossing_zero(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([-2, -1, 0, 1, 2]), 5)

    def test_run_at_end_of_array(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([100, 1, 2, 3]), 3)

    def test_unsorted_input(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([4, 1, 3, 2, 7, 8]), 4)

    def test_extreme_values_at_upper_bound(self) -> None:
        upper = 10**9
        nums = [upper - 2, upper, upper - 1]
        self.assertEqual(self.sol.longestConsecutive(nums), 3)

    def test_extreme_values_at_lower_bound(self) -> None:
        lower = -(10**9)
        nums = [lower, lower + 2, lower + 1]
        self.assertEqual(self.sol.longestConsecutive(nums), 3)

    def test_gap_breaks_run(self) -> None:
        self.assertEqual(self.sol.longestConsecutive([1, 2, 4, 5, 6]), 3)

    def test_does_not_mutate_input(self) -> None:
        nums = [3, 1, 2]
        original = nums[:]
        self.sol.longestConsecutive(nums)
        self.assertEqual(nums, original)

    def test_large_sequence(self) -> None:
        n = 100_000
        nums = list(range(n))
        random.Random(0).shuffle(nums)
        self.assertEqual(self.sol.longestConsecutive(nums), n)

    def test_large_sequence_with_duplicates(self) -> None:
        n = 50_000
        nums = list(range(n)) * 2
        random.Random(1).shuffle(nums)
        self.assertEqual(self.sol.longestConsecutive(nums), n)

    def test_runs_in_linear_time(self) -> None:
        n = 100_000
        nums = list(range(0, 2 * n, 2))
        random.Random(2).shuffle(nums)
        start = time.perf_counter()
        result = self.sol.longestConsecutive(nums)
        elapsed = time.perf_counter() - start
        self.assertEqual(result, 1)
        self.assertLess(elapsed, 2.0, f"took {elapsed:.2f}s, expected O(n)")


if __name__ == "__main__":
    unittest.main()
