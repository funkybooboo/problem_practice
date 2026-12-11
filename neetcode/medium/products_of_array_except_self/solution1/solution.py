class Solution:
    def productExceptSelf(self, nums: list[int]) -> list[int]:
        if len(nums) == 0:
            return []

        r: list[int] = []

        for i, num1 in enumerate(nums):
            p: int = 1
            for j, num2 in enumerate(nums):
                if i == j:
                    continue
                p *= num2
            r.append(p)

        return r
