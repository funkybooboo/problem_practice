# 283-N. Move Nulls to the End

**Difficulty:** Easy
**Tags:** Array, Two Pointers, In-Place
**Asked at:** Domo

---

## Problem

Given an array `nums` containing integers and `null` values, move every `null` to the end of the array while preserving the relative order of all non-null elements.

You must do this **in place**, operating only on the array you are given. No allocating a new array, no slicing copies, no `filter`, no `sorted` with a key, no `deque` staging. Extra space must be **O(1)**.

Return nothing — the array is mutated in place.

---

## Examples

**Example 1**
```
Input:  nums = [1, null, 3, null, 7, null, 2]
Output:        [1, 3, 7, 2, null, null, null]
```
Non-null elements keep the order `1, 3, 7, 2`.

**Example 2**
```
Input:  nums = [null, null, 5]
Output:        [5, null, null]
```

**Example 3**
```
Input:  nums = [4, 8, 15, 16]
Output:        [4, 8, 15, 16]
```
No nulls — array is unchanged. A correct solution should do zero unnecessary writes here.

**Example 4**
```
Input:  nums = []
Output:        []
```

---

## Constraints

- `0 <= nums.length <= 10^5`
- `nums[i]` is either an integer in `[-2^31, 2^31 - 1]` or `null`
- Space complexity must be `O(1)` — no auxiliary data structures
- Time complexity target: `O(n)` single pass
- **Stability required:** the relative order of non-null elements must be preserved
- Elements are compared by identity with `null`; `0`, `""`, and `false` are *not* nulls

---

## Follow-up questions

1. **Can you do it in one pass with two pointers?** Describe the loop invariant that guarantees the unread region is never corrupted.
2. **Minimize total writes.** Example 3 should perform `0` writes, and a naive swap-everything approach does far more work than necessary. What is the minimum number of writes your approach needs as a function of the input?
3. **Drop the stability requirement.** Now order doesn't matter — how does the optimal solution change, and what does that buy you in write count? (This is the "unstable partition" variant.)
4. **Generalize the predicate.** Replace `null` with an arbitrary `isBad(x)` function. What changes?
5. **Linked list variant.** The same problem is given as a singly linked list instead of an array. Which approach survives, and which one doesn't? Why?
6. **Streaming variant.** Elements arrive one at a time and you cannot rewind. What's the best you can do?

---

## Edge cases the interviewer is watching for

- Empty array, single element
- All nulls, all non-nulls
- Nulls already at the end (expect no work)
- Nulls at the very front
- Interleaved with duplicates of the same non-null value

---

## Solution notes

**Approach — write pointer (stable, optimal):** keep a `write` index marking the next slot for a non-null element. Scan with `read`. When `nums[read]` is non-null, write it at `nums[write]` and advance both; otherwise advance only `read`. After the scan, fill `nums[write..n-1]` with `null`. This is `O(n)` time, `O(1)` space, and writes each surviving element at most once — zero writes when the array is already clean.

**Approach — swap from both ends (unstable, fewer writes):** `left` scans forward for a null, `right` scans backward for a non-null, swap, repeat. Fewer total writes, but element order is destroyed.

**The trap:** `nums.remove(null)` in a loop, or `while (null in nums)`, is `O(n^2)` and violates the "no copies" spirit even though it *looks* in-place. Also watch out for using `is` vs `==` for null detection in Python, and for `undefined` holes if the interviewer says "list" but hands you a sparse array.

