import unittest

from solution1 import Solution


class TestTopKFrequent(unittest.TestCase):

    def test_example_1(self):
        # Any order is acceptable for ties in count, but here counts differ
        result = Solution().topKFrequent([1, 2, 2, 3, 3, 3], 2)
        self.assertEqual(sorted(result), [2, 3])

    def test_single_element(self):
        self.assertEqual(Solution().topKFrequent([7], 1), [7])

    def test_k_equals_unique_count(self):
        result = Solution().topKFrequent([1, 1, 2, 2, 3], 3)
        self.assertEqual(sorted(result), [1, 2, 3])

    def test_tie_counts(self):
        # 1 and 2 both appear twice; either order is valid
        result = Solution().topKFrequent([1, 1, 2, 2, 3], 2)
        self.assertEqual(sorted(result), [1, 2])

    def test_k_one_most_frequent(self):
        result = Solution().topKFrequent([5, 5, 5, 9, 9, 2], 1)
        self.assertEqual(result, [5])

    def test_negative_numbers(self):
        result = Solution().topKFrequent([-1, -1, -2], 1)
        self.assertEqual(result, [-1])


if __name__ == "__main__":
    unittest.main()
