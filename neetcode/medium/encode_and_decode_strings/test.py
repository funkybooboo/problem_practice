import random
import unittest

from solution import Solution


class TestEncodeDecode(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def roundtrip(self, strs):
        return self.sol.decode(self.sol.encode(strs))

    # --- examples ---------------------------------------------------------

    def test_example_1(self):
        self.assertEqual(self.roundtrip(["Hello", "World"]), ["Hello", "World"])

    def test_example_2(self):
        self.assertEqual(self.roundtrip([""]), [""])

    # --- boundaries -------------------------------------------------------

    def test_empty_list(self):
        self.assertEqual(self.roundtrip([]), [])

    def test_empty_list_is_not_single_empty_string(self):
        self.assertNotEqual(self.sol.encode([]), self.sol.encode([""]))
        self.assertEqual(self.sol.decode(self.sol.encode([])), [])
        self.assertEqual(self.sol.decode(self.sol.encode([""])), [""])

    def test_encode_returns_str(self):
        self.assertIsInstance(self.sol.encode(["a", "b"]), str)

    def test_99_strings_of_max_length(self):
        strs = ["a" * 199 for _ in range(99)]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_99_single_character_strings(self):
        strs = [chr(ord("a") + i % 26) for i in range(99)]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_single_max_length_string(self):
        strs = ["x" * 199]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_order_is_preserved(self):
        strs = ["z", "y", "x", "w"]
        self.assertEqual(self.roundtrip(strs), strs)

    # --- delimiter and format collisions ----------------------------------

    def test_delimiter_characters_inside_strings(self):
        strs = ["#", "##", "a#b", "##a##", "3#abc", "#12", "12#"]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_string_that_looks_like_a_length_prefix(self):
        self.assertEqual(self.roundtrip(["3#abc"]), ["3#abc"])
        self.assertNotEqual(self.sol.encode(["3#abc"]), self.sol.encode(["abc"]))

    def test_leading_and_trailing_digits(self):
        strs = ["123", "123abc", "abc123", "0", "00"]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_explicit_decode_of_known_encoding(self):
        self.assertEqual(self.sol.decode("5#Hello5#World"), ["Hello", "World"])
        self.assertEqual(self.sol.decode(""), [])
        self.assertEqual(self.sol.decode("0#"), [""])

    # --- arbitrary characters (the follow-up) -----------------------------

    def test_all_256_ascii_characters(self):
        all_chars = "".join(chr(c) for c in range(256))
        strs = [all_chars, all_chars[::-1], all_chars]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_whitespace_and_null_bytes(self):
        strs = ["a\nb", "\x00", "\x00\x00", "line1\r\nline2", "tab\there", "  ", "\t"]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_unicode_and_emoji(self):
        strs = ["héllo", "日本語", "🐍🎉", "𝔘𝔫𝔦𝔠𝔬𝔡𝔢", "a🐍b", "\u0301"]
        self.assertEqual(self.roundtrip(strs), strs)

    def test_emoji_length_is_counted_in_code_points(self):
        strs = ["🐍" * 199]
        self.assertEqual(self.roundtrip(strs), strs)

    # --- structural properties --------------------------------------------

    def test_concatenated_encodings_decode_to_concatenated_lists(self):
        a, b = ["one", "", "#two"], ["three#", ""]
        self.assertEqual(
            self.sol.decode(self.sol.encode(a) + self.sol.encode(b)), a + b
        )

    def test_decoded_length_matches(self):
        strs = ["", "a", "", "bb", ""]
        self.assertEqual(len(self.roundtrip(strs)), len(strs))

    # --- randomized property test -----------------------------------------

    def test_randomized_roundtrip(self):
        rng = random.Random(2024)
        alphabet = [chr(c) for c in range(256)] + ["é", "日", "🐍", "#"]
        for case in range(300):
            with self.subTest(case=case):
                strs = [
                    "".join(rng.choice(alphabet) for _ in range(rng.randint(0, 25)))
                    for _ in range(rng.randint(0, 25))
                ]
                encoded = self.sol.encode(strs)
                self.assertIsInstance(encoded, str)
                self.assertEqual(self.sol.decode(encoded), strs)


if __name__ == "__main__":
    unittest.main(verbosity=2)
