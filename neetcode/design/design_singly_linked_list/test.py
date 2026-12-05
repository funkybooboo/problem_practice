import unittest

from solution import LinkedList


class TestLinkedList(unittest.TestCase):

    def test_insert_head_and_get(self):
        ll = LinkedList()
        ll.insertHead(1)
        ll.insertHead(2)
        self.assertEqual(ll.get(0), 2)
        self.assertEqual(ll.get(1), 1)

    def test_insert_tail(self):
        ll = LinkedList()
        ll.insertTail(1)
        ll.insertTail(2)
        ll.insertTail(3)
        self.assertEqual(ll.getValues(), [1, 2, 3])

    def test_mixed_inserts(self):
        ll = LinkedList()
        ll.insertHead(1)
        ll.insertTail(2)
        ll.insertHead(0)
        self.assertEqual(ll.getValues(), [0, 1, 2])

    def test_get_out_of_range_returns_minus_one(self):
        ll = LinkedList()
        self.assertEqual(ll.get(0), -1)
        ll.insertTail(5)
        self.assertEqual(ll.get(1), -1)
        self.assertEqual(ll.get(-1), -1)

    def test_remove_head(self):
        ll = LinkedList()
        ll.insertTail(1)
        ll.insertTail(2)
        self.assertTrue(ll.remove(0))
        self.assertEqual(ll.getValues(), [2])

    def test_remove_tail(self):
        ll = LinkedList()
        ll.insertTail(1)
        ll.insertTail(2)
        ll.insertTail(3)
        self.assertTrue(ll.remove(2))
        self.assertEqual(ll.getValues(), [1, 2])

    def test_remove_middle(self):
        ll = LinkedList()
        ll.insertTail(1)
        ll.insertTail(2)
        ll.insertTail(3)
        self.assertTrue(ll.remove(1))
        self.assertEqual(ll.getValues(), [1, 3])

    def test_remove_only_element(self):
        ll = LinkedList()
        ll.insertTail(9)
        self.assertTrue(ll.remove(0))
        self.assertEqual(ll.getValues(), [])
        self.assertEqual(ll.get(0), -1)

    def test_remove_out_of_range_returns_false(self):
        ll = LinkedList()
        self.assertFalse(ll.remove(0))
        ll.insertTail(1)
        self.assertFalse(ll.remove(5))
        self.assertFalse(ll.remove(-1))

    def test_insert_after_full_removal(self):
        ll = LinkedList()
        ll.insertTail(1)
        ll.remove(0)
        ll.insertTail(2)
        self.assertEqual(ll.getValues(), [2])


if __name__ == "__main__":
    unittest.main()
