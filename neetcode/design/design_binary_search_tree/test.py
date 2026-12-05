import unittest

from solution import TreeMap


class TestTreeMap(unittest.TestCase):

    def test_insert_and_get(self):
        tm = TreeMap()
        tm.insert(1, 2)
        self.assertEqual(tm.get(1), 2)

    def test_get_missing_key(self):
        tm = TreeMap()
        tm.insert(1, 2)
        self.assertEqual(tm.get(2), -1)

    def test_insert_overwrites_existing_key(self):
        tm = TreeMap()
        tm.insert(1, 2)
        tm.insert(1, 3)
        self.assertEqual(tm.get(1), 3)

    def test_min_and_max(self):
        tm = TreeMap()
        for key in (5, 2, 8, 1, 9):
            tm.insert(key, key * 10)
        self.assertEqual(tm.getMin(), 10)
        self.assertEqual(tm.getMax(), 90)

    def test_min_max_on_empty(self):
        tm = TreeMap()
        self.assertEqual(tm.getMin(), -1)
        self.assertEqual(tm.getMax(), -1)

    def test_inorder_keys_sorted(self):
        tm = TreeMap()
        for key in (5, 2, 8, 1, 9, 3):
            tm.insert(key, key)
        self.assertEqual(tm.getInorderKeys(), [1, 2, 3, 5, 8, 9])

    def test_remove_leaf(self):
        tm = TreeMap()
        for key in (5, 2, 8):
            tm.insert(key, key)
        tm.remove(8)
        self.assertEqual(tm.getInorderKeys(), [2, 5])
        self.assertEqual(tm.get(8), -1)

    def test_remove_node_with_two_children(self):
        tm = TreeMap()
        for key in (5, 2, 8, 1, 3):
            tm.insert(key, key)
        tm.remove(2)
        self.assertEqual(tm.getInorderKeys(), [1, 3, 5, 8])

    def test_remove_root(self):
        tm = TreeMap()
        for key in (5, 2, 8):
            tm.insert(key, key)
        tm.remove(5)
        self.assertEqual(tm.getInorderKeys(), [2, 8])

    def test_remove_missing_is_noop(self):
        tm = TreeMap()
        tm.insert(1, 1)
        tm.remove(99)
        self.assertEqual(tm.getInorderKeys(), [1])

    def test_min_updates_after_removal(self):
        tm = TreeMap()
        for key in (3, 1, 2):
            tm.insert(key, key)
        tm.remove(1)
        self.assertEqual(tm.getMin(), 2)


if __name__ == "__main__":
    unittest.main()
