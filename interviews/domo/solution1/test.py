import unittest

from solution import Solution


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


if __name__ == "__main__":
    unittest.main()
