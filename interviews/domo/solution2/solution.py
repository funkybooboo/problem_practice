class Solution:
    def move_nulls(self, nums: list[int | None]) -> None:
        n: int = len(nums)
        if n == 0 or n == 1:
            return

        i: int = 0
        for j in range(1, n):
            if nums[i] != None:
                i += 1
            elif nums[i] == None and nums[j] != None:
                nums[i], nums[j] = nums[j], nums[i]
                i += 1
