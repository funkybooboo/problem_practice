from typing import List


class Solution:
    def minCostClimbingStairs(self, cost: List[int]) -> int:
        # Iterative bottom-up DP. best[i] = min cost to reach the top
        # starting from step i, so best[i] = cost[i] + min(best[i+1],
        # best[i+2]). The top (steps n and n+1) costs nothing.
        one_step = 0
        two_steps = 0
        for i in range(len(cost) - 1, -1, -1):
            current = cost[i] + min(one_step, two_steps)
            two_steps = one_step
            one_step = current
        # You may start at step 0 or step 1
        return min(one_step, two_steps)
