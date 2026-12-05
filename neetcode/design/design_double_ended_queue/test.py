import unittest

from solution import Deque


class TestDeque(unittest.TestCase):

    def test_new_deque_is_empty(self):
        self.assertTrue(Deque().isEmpty())

    def test_append_and_pop(self):
        d = Deque()
        d.append(1)
        d.append(2)
        self.assertFalse(d.isEmpty())
        self.assertEqual(d.pop(), 2)
        self.assertEqual(d.pop(), 1)
        self.assertTrue(d.isEmpty())

    def test_appendleft_and_popleft(self):
        d = Deque()
        d.appendleft(1)
        d.appendleft(2)
        self.assertEqual(d.popleft(), 2)
        self.assertEqual(d.popleft(), 1)
        self.assertTrue(d.isEmpty())

    def test_mixed_ends(self):
        d = Deque()
        d.append(1)       # [1]
        d.appendleft(2)   # [2, 1]
        d.append(3)       # [2, 1, 3]
        self.assertEqual(d.popleft(), 2)
        self.assertEqual(d.pop(), 3)
        self.assertEqual(d.popleft(), 1)
        self.assertTrue(d.isEmpty())

    def test_pop_empty_returns_minus_one(self):
        self.assertEqual(Deque().pop(), -1)

    def test_popleft_empty_returns_minus_one(self):
        self.assertEqual(Deque().popleft(), -1)

    def test_interleaved_lifo_fifo(self):
        d = Deque()
        d.append(1)
        d.append(2)
        d.append(3)
        self.assertEqual(d.pop(), 3)      # right end
        self.assertEqual(d.popleft(), 1)  # left end
        self.assertEqual(d.pop(), 2)
        self.assertTrue(d.isEmpty())

    def test_reuse_after_emptied(self):
        d = Deque()
        d.append(1)
        d.pop()
        self.assertTrue(d.isEmpty())
        d.appendleft(2)
        self.assertEqual(d.pop(), 2)


if __name__ == "__main__":
    unittest.main()
