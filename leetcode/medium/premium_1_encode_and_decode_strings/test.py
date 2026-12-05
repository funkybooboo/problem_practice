import unittest

from typing import List

from solution import Solution


class TestEncodeDecode(unittest.TestCase):

    def test_round_trip_words(self):
        strs: List[str] = ["lint", "code", "love", "you"]
        self.assertEqual(Solution().decode(Solution().encode(strs)), strs)

    def test_round_trip_mixed_lengths(self):
        strs: List[str] = ["we", "say", ":", "yes"]
        self.assertEqual(Solution().decode(Solution().encode(strs)), strs)

    def test_empty_list(self):
        strs: List[str] = []
        self.assertEqual(Solution().decode(Solution().encode(strs)), [])

    def test_empty_string_member(self):
        strs: List[str] = [""]
        self.assertEqual(Solution().decode(Solution().encode(strs)), strs)

    def test_strings_with_delimiter_and_digits(self):
        # The encoding must not be confused by embedded # or numbers
        strs: List[str] = ["3#", "12#abc", "", "#4#"]
        self.assertEqual(Solution().decode(Solution().encode(strs)), strs)

    def test_single_characters(self):
        strs: List[str] = ["a", "b", "c"]
        self.assertEqual(Solution().decode(Solution().encode(strs)), strs)

    def test_encode_is_a_string(self):
        encoded = Solution().encode(["abc", "de"])
        self.assertIsInstance(encoded, str)


if __name__ == "__main__":
    unittest.main()
