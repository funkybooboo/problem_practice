class Solution:
    def move_nulls(self, nums: list[int | None]) -> None:
        n: int = len(nums)
        if n == 0 or n == 1:
            return
        i: int = 0
        j: int = 1
        while i < n and j < n:
            if nums[i] == None and nums[j] == None:
                pass
            elif (nums[i] != None and nums[j] != None) or (
                nums[i] != None and nums[j] == None
            ):
                i += 1
            elif nums[i] == None and nums[j] != None:
                tmp: int | None = nums[j]
                nums[j] = nums[i]
                nums[i] = tmp
                i += 1
            j += 1
