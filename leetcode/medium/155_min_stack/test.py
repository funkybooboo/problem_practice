import unittest

from solution import MinStack


class TestMinStack(unittest.TestCase):

    def test_lc_example(self):
        stack = MinStack()
        stack.push(-2)
        stack.push(0)
        stack.push(-3)
        self.assertEqual(stack.getMin(), -3)
        stack.pop()
        self.assertEqual(stack.top(), 0)
        self.assertEqual(stack.getMin(), -2)

    def test_single_element(self):
        stack = MinStack()
        stack.push(5)
        self.assertEqual(stack.top(), 5)
        self.assertEqual(stack.getMin(), 5)
        stack.pop()

    def test_pop_to_empty_and_refill(self):
        stack = MinStack()
        stack.push(1)
        stack.pop()
        stack.push(2)
        self.assertEqual(stack.top(), 2)
        self.assertEqual(stack.getMin(), 2)

    def test_duplicates_of_minimum(self):
        stack = MinStack()
        for v in (3, 1, 1, 2):
            stack.push(v)
        self.assertEqual(stack.getMin(), 1)
        stack.pop()  # removes 2
        self.assertEqual(stack.getMin(), 1)
        stack.pop()  # removes a 1
        self.assertEqual(stack.getMin(), 1)
        stack.pop()  # removes the other 1
        self.assertEqual(stack.getMin(), 3)

    def test_minimum_resurfaces(self):
        stack = MinStack()
        stack.push(2)
        stack.push(1)
        stack.pop()
        self.assertEqual(stack.getMin(), 2)

    def test_negative_and_positive_mix(self):
        stack = MinStack()
        stack.push(10)
        stack.push(-10)
        stack.push(0)
        self.assertEqual(stack.getMin(), -10)
        self.assertEqual(stack.top(), 0)


if __name__ == "__main__":
    unittest.main()
