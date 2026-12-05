import unittest

from solution import DynamicArray


class TestDynamicArray(unittest.TestCase):

    def test_initial_state(self):
        arr = DynamicArray(4)
        self.assertEqual(arr.getSize(), 0)
        self.assertEqual(arr.getCapacity(), 4)

    def test_pushback_and_get(self):
        arr = DynamicArray(1)
        arr.pushback(1)
        self.assertEqual(arr.get(0), 1)
        arr.pushback(2)
        self.assertEqual(arr.get(1), 2)
        self.assertEqual(arr.getSize(), 2)

    def test_capacity_doubles_on_resize(self):
        arr = DynamicArray(1)
        self.assertEqual(arr.getCapacity(), 1)
        arr.pushback(1)
        arr.pushback(2)  # triggers resize 1 -> 2
        self.assertEqual(arr.getCapacity(), 2)
        arr.pushback(3)
        arr.pushback(4)  # triggers resize 2 -> 4
        self.assertEqual(arr.getCapacity(), 4)

    def test_set_updates_value(self):
        arr = DynamicArray(2)
        arr.pushback(10)
        arr.set(0, 99)
        self.assertEqual(arr.get(0), 99)

    def test_popback(self):
        arr = DynamicArray(2)
        arr.pushback(1)
        arr.pushback(2)
        self.assertEqual(arr.popback(), 2)
        self.assertEqual(arr.getSize(), 1)
        self.assertEqual(arr.popback(), 1)
        self.assertEqual(arr.getSize(), 0)

    def test_get_out_of_bounds_raises(self):
        arr = DynamicArray(2)
        arr.pushback(5)
        with self.assertRaises(IndexError):
            arr.get(1)
        with self.assertRaises(IndexError):
            arr.get(-1)

    def test_set_out_of_bounds_raises(self):
        arr = DynamicArray(2)
        with self.assertRaises(IndexError):
            arr.set(0, 1)

    def test_popback_empty_raises(self):
        arr = DynamicArray(2)
        with self.assertRaises(IndexError):
            arr.popback()

    def test_non_positive_capacity_raises(self):
        with self.assertRaises(ValueError):
            DynamicArray(0)
        with self.assertRaises(ValueError):
            DynamicArray(-3)


if __name__ == "__main__":
    unittest.main()
