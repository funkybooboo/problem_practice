import unittest

from solution import Solution


class Base(unittest.TestCase):
    def setUp(self):
        self.sol = Solution()

    def check(self, s, expected):
        self.assertIs(self.sol.isPalindrome(s), expected, msg=f"input={s!r}")


class TestBasicPalindromes(Base):
    def test_single_character(self):
        self.check("a", True)

    def test_two_identical(self):
        self.check("aa", True)

    def test_two_different(self):
        self.check("ab", False)

    def test_three_char_palindrome(self):
        self.check("aba", True)

    def test_three_char_non_palindrome(self):
        self.check("abc", False)

    def test_even_palindrome(self):
        self.check("abba", True)

    def test_even_non_palindrome(self):
        self.check("abca", False)

    def test_odd_palindrome(self):
        self.check("abcba", True)

    def test_longer_palindrome(self):
        self.check("abcdedcba", True)


class TestCaseInsensitivity(Base):
    def test_same_letter_mixed_case(self):
        self.check("Aa", True)

    def test_reverse_mixed_case(self):
        self.check("aA", True)

    def test_mixed_case_palindrome(self):
        self.check("AbBa", True)

    def test_single_upper(self):
        self.check("A", True)

    def test_camel_palindrome(self):
        self.check("RaceCar", True)

    def test_camel_non_palindrome(self):
        self.check("RaceCars", False)


class TestNonAlphanumericIgnored(Base):
    def test_single_space(self):
        self.check(" ", True)

    def test_only_punctuation(self):
        self.check(".,;:'", True)

    def test_only_brackets(self):
        self.check("(())", True)

    def test_trailing_punctuation(self):
        self.check("a.", True)

    def test_leading_punctuation(self):
        self.check(".a", True)

    def test_punctuation_splits_pair(self):
        self.check("a.b", False)

    def test_punctuation_between_same(self):
        self.check("a.a", True)

    def test_classic_sentence(self):
        self.check("A man, a plan, a canal: Panama", True)

    def test_question_sentence(self):
        self.check("Was it a car or a cat I saw?", True)

    def test_non_palindrome_sentence(self):
        self.check("tab a cat", False)

    def test_race_a_car(self):
        self.check("race a car", False)

    def test_nixon(self):
        self.check("No 'x' in Nixon", True)

    def test_underscore_ignored(self):
        self.check("ab_a", True)

    def test_tabs_and_newlines(self):
        self.check("a\tb\nb\ta", True)


class TestDigits(Base):
    def test_numeric_palindrome(self):
        self.check("121", True)

    def test_numeric_non_palindrome(self):
        self.check("123", False)

    def test_single_digit(self):
        self.check("7", True)

    def test_zero_and_p(self):
        self.check("0P", False)

    def test_zero_p_zero(self):
        self.check("0p0", True)

    def test_digits_with_letters(self):
        self.check("1a2a1", True)

    def test_letter_digit_letter(self):
        self.check("a1a", True)

    def test_leading_zero_palindrome(self):
        self.check("0110", True)

    def test_ten(self):
        self.check("10", False)

    def test_mixed_case_digit(self):
        self.check("Aa1aA", True)


class TestEdgeCases(Base):
    def test_min_length_letter(self):
        self.check("z", True)

    def test_min_length_digit(self):
        self.check("0", True)

    def test_min_length_punct(self):
        self.check("!", True)

    def test_only_whitespace(self):
        self.check("   ", True)

    def test_all_same_long(self):
        self.check("a" * 500, True)

    def test_long_non_palindrome(self):
        self.check("a" * 499 + "b", False)

    def test_max_length_palindrome(self):
        half = "abcde" * 100
        self.check(half + half[::-1], True)

    def test_max_length_non_palindrome(self):
        self.check("a" * 999 + "b", False)

    def test_max_length_with_punctuation(self):
        half = "xyz" * 166
        self.check(half + ".." + half[::-1], True)


class TestCrossCheck(Base):
    @staticmethod
    def reference(s):
        filtered = [c.lower() for c in s if c.isalnum()]
        return filtered == filtered[::-1]

    CASES = [
        "a",
        "ab",
        "aba",
        "abba",
        "abcba",
        "abca",
        "Aa",
        "aA",
        "AbBa",
        "RaceCar",
        " ",
        ".,",
        "a.",
        "a.b",
        "a.a",
        "(())",
        "A man, a plan, a canal: Panama",
        "Was it a car or a cat I saw?",
        "tab a cat",
        "race a car",
        "No 'x' in Nixon",
        "121",
        "123",
        "0P",
        "0p0",
        "1a2a1",
        "a1a",
        "0110",
        "ab2a",
        "a!b@b#a",
        "1 2 1",
        "12 21",
        "12 31",
        "Zz",
        "zZz",
        "...a...",
        "a_b_c",
    ]

    def test_against_reference(self):
        for case in self.CASES:
            with self.subTest(case=case):
                self.assertIs(
                    self.sol.isPalindrome(case),
                    self.reference(case),
                    msg=f"mismatch for {case!r}",
                )


if __name__ == "__main__":
    unittest.main()
