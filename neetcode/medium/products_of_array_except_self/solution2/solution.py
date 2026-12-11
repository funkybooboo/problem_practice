class Solution:
    def productExceptSelf(self, nums: list[int]) -> list[int]:
        if len(nums) == 0:
            return []

        r: list[int] = [1 for _ in nums]

        for i, num in enumerate(nums):
            for j in range(len(r)):
                if i == j:
                    continue
                r[j] *= num

        return r
