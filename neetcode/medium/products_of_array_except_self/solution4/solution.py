class Solution:
    def productExceptSelf(self, nums: list[int]) -> list[int]:
        n: int = len(nums)
        r: list[int] = [1] * n

        p: int = 1
        for i in range(n):  # i = 0..n-1
            r[i] = p
            p *= nums[i]

        s: int = 1
        for i in range(n - 1, -1, -1):  # i = n-1..0
            r[i] *= s
            s *= nums[i]

        return r
