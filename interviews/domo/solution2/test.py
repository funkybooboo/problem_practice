import random
import unittest

from solution import Solution


class CountingList(list):
    """List that records how many indexed writes it receives."""

    def __init__(self, *args):
        super().__init__(*args)
        self.writes = 0

    def __setitem__(self, key, value):
        self.writes += 1
        super().__setitem__(key, value)


class TestMoveNulls(unittest.TestCase):
    def setUp(self):
        self.solution = Solution()

    # --- core behaviour -------------------------------------------------

    def test_interleaved(self):
        nums = [1, None, 3, None, 7, None, 2]
        self.solution.move_nulls(nums)
        self.assertEqual([1, 3, 7, 2, None, None, None], nums)

    def test_nulls_at_front(self):
        nums = [None, None, 5]
        self.solution.move_nulls(nums)
        self.assertEqual([5, None, None], nums)

    def test_single_null(self):
        nums = [None]
        self.solution.move_nulls(nums)
        self.assertEqual([None], nums)

    def test_single_value(self):
        nums = [42]
        self.solution.move_nulls(nums)
        self.assertEqual([42], nums)

    # --- boundaries -----------------------------------------------------

    def test_empty(self):
        nums = []
        self.solution.move_nulls(nums)
        self.assertEqual([], nums)

    def test_all_nulls(self):
        nums = [None, None, None]
        self.solution.move_nulls(nums)
        self.assertEqual([None, None, None], nums)

    def test_no_nulls(self):
        nums = [4, 8, 15, 16]
        self.solution.move_nulls(nums)
        self.assertEqual([4, 8, 15, 16], nums)

    def test_nulls_already_at_end(self):
        nums = [1, 2, 3, None, None]
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, 3, None, None], nums)

    # --- stability and null detection -----------------------------------

    def test_preserves_order_with_duplicates(self):
        nums = [2, None, 1, 2, None, 1, 3]
        self.solution.move_nulls(nums)
        self.assertEqual([2, 1, 2, 1, 3, None, None], nums)

    def test_zero_is_not_null(self):
        nums = [0, None, 0, None]
        self.solution.move_nulls(nums)
        self.assertEqual([0, 0, None, None], nums)

    def test_negative_values(self):
        nums = [-1, None, -2]
        self.solution.move_nulls(nums)
        self.assertEqual([-1, -2, None], nums)

    # --- in-place contract ----------------------------------------------

    def test_mutates_in_place(self):
        nums = [1, None, 2]
        alias = nums
        self.solution.move_nulls(nums)
        self.assertIs(alias, nums, "nums was rebound instead of mutated")
        self.assertEqual([1, 2, None], nums)

    def test_returns_none(self):
        self.assertIsNone(self.solution.move_nulls([1, None]))

    def test_length_preserved(self):
        nums = [None, 1, None, 2, None]
        self.solution.move_nulls(nums)
        self.assertEqual(5, len(nums))

    # --- regressions: bugs from earlier drafts --------------------------

    def test_two_adjacent_values(self):
        nums = [1, 2]
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2], nums)

    def test_ascending_run(self):
        nums = [1, 2, 3]
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, 3], nums)

    def test_leading_value_then_null(self):
        nums = [1, None, 2]
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, None], nums)

    def test_leading_value_then_nulls(self):
        nums = [1, None, None, 2]
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, None, None], nums)

    def test_leading_nulls_run(self):
        nums = [None, None, 1]
        self.solution.move_nulls(nums)
        self.assertEqual([1, None, None], nums)

    def test_adjacent_null_pairs(self):
        nums = [None, None, None, 1, None, 2]
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, None, None, None, None], nums)

    # --- write economy --------------------------------------------------

    def test_clean_array_does_zero_writes(self):
        nums = CountingList([1, 2, 3])
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, 3], nums)
        self.assertEqual(0, nums.writes)

    def test_nulls_already_at_end_does_zero_writes(self):
        nums = CountingList([1, 2, None, None])
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, None, None], nums)
        self.assertEqual(0, nums.writes)

    def test_no_self_swaps(self):
        # every write must land a different value, so total writes is even
        nums = CountingList([None, 1, None, 2, None, 3])
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, 3, None, None, None], nums)
        self.assertEqual(0, nums.writes % 2)

    def test_writes_bounded_by_two_per_null(self):
        nums = CountingList([None, 1, None, 2, None, 3])
        self.solution.move_nulls(nums)
        self.assertEqual([1, 2, 3, None, None, None], nums)
        self.assertLessEqual(nums.writes, 6)

    # --- fuzz -----------------------------------------------------------

    def test_fuzz_against_oracle(self):
        rng = random.Random(0)
        for _ in range(500):
            size = rng.randint(0, 12)
            nums = [rng.choice([None, 0, 1, 2, 3]) for _ in range(size)]
            expected = [x for x in nums if x is not None]
            expected += [None] * (size - len(expected))
            self.solution.move_nulls(nums)
            self.assertEqual(expected, nums)

    def test_fuzz_mutates_in_place(self):
        rng = random.Random(1)
        for _ in range(200):
            size = rng.randint(2, 10)
            nums = [rng.choice([None, 1, 2]) for _ in range(size)]
            alias = nums
            self.solution.move_nulls(nums)
            self.assertIs(alias, nums)
            self.assertEqual(size, len(nums))


if __name__ == "__main__":
    unittest.main()
