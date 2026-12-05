import unittest

from solution import Solution


class Test(unittest.TestCase):

    def test_1(self):
        result = Solution().groupAnagrams(["eat", "tea", "tan", "ate", "nat", "bat"])
        expected = [["bat"], ["nat", "tan"], ["ate", "eat", "tea"]]
        # The problem allows groups and members in any order: compare
        # both sides in a canonical (sorted) form.
        canonical = lambda groups: sorted(sorted(g) for g in groups)
        self.assertEqual(canonical(result), canonical(expected))

    def test_2(self):
        result = Solution().groupAnagrams([""])
        self.assertEqual(result, [[""]])

    def test_3(self):
        result = Solution().groupAnagrams(["a"])
        self.assertEqual(result, [["a"]])


if __name__ == "__main__":
    unittest.main()
