import unittest

from solution import Solution


class TestTwoSum(unittest.TestCase):

    def test_example_1(self):
        self.assertEqual(Solution().twoSum([3, 4, 5, 6], 7), [0, 1])

    def test_example_2(self):
        self.assertEqual(Solution().twoSum([4, 5, 6], 10), [0, 2])

    def test_example_3(self):
        self.assertEqual(Solution().twoSum([5, 5], 10), [0, 1])

    def test_answer_deep_in_array(self):
        self.assertEqual(Solution().twoSum([1, 2, 3, 4, 5], 9), [3, 4])

    def test_negative_numbers(self):
        self.assertEqual(Solution().twoSum([-3, 4, 3, 90], 0), [0, 2])

    def test_smallest_indices_returned(self):
        # The complement is seen before the current index
        self.assertEqual(Solution().twoSum([2, 7, 11, 15], 9), [0, 1])


if __name__ == "__main__":
    unittest.main()
