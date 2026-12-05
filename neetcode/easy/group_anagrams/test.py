import unittest

import solution1
import solution2


def canonical(groups):
    # The problem allows groups and members in any order
    return sorted(sorted(g) for g in groups)


SOLUTIONS = [solution1.Solution(), solution2.Solution()]


class TestGroupAnagrams(unittest.TestCase):

    def test_example(self):
        strs = ["act", "pots", "tops", "cat", "stop", "hat"]
        expected = [["hat"], ["act", "cat"], ["pots", "tops", "stop"]]
        for sol in SOLUTIONS:
            with self.subTest(sol=type(sol).__module__):
                self.assertEqual(canonical(sol.groupAnagrams(strs)), canonical(expected))

    def test_classic_example(self):
        strs = ["eat", "tea", "tan", "ate", "nat", "bat"]
        expected = [["bat"], ["nat", "tan"], ["ate", "eat", "tea"]]
        for sol in SOLUTIONS:
            with self.subTest(sol=type(sol).__module__):
                self.assertEqual(canonical(sol.groupAnagrams(strs)), canonical(expected))

    def test_single_empty_string(self):
        for sol in SOLUTIONS:
            with self.subTest(sol=type(sol).__module__):
                self.assertEqual(canonical(sol.groupAnagrams([""])), [[""]])

    def test_single_char(self):
        for sol in SOLUTIONS:
            with self.subTest(sol=type(sol).__module__):
                self.assertEqual(canonical(sol.groupAnagrams(["a"])), [["a"]])

    def test_all_identical(self):
        strs = ["abc", "abc", "abc"]
        for sol in SOLUTIONS:
            with self.subTest(sol=type(sol).__module__):
                self.assertEqual(canonical(sol.groupAnagrams(strs)), [["abc", "abc", "abc"]])

    def test_no_anagrams(self):
        strs = ["a", "b", "c"]
        expected = [["a"], ["b"], ["c"]]
        for sol in SOLUTIONS:
            with self.subTest(sol=type(sol).__module__):
                self.assertEqual(canonical(sol.groupAnagrams(strs)), canonical(expected))


if __name__ == "__main__":
    unittest.main()
