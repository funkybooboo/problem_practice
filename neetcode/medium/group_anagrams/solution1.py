class Solution:
    def groupAnagrams(self, strs: list[str]) -> list[list[str]]:

        lm: list[dict[str, int]] = []  # [ { char: count } ]

        for s in strs:
            m: dict[str, int] = {}
            for c in s:
                if c not in m:
                    m[c] = 1
                else:
                    m[c] += 1
            if m not in lm:
                lm.append(m)

        ga: list[list[str]] = [[] for _ in range(len(lm))]

        for s in strs:
            m: dict[str, int] = {}
            for c in s:
                if c not in m:
                    m[c] = 1
                else:
                    m[c] += 1

            for i, cm in enumerate(lm):
                if m == cm:
                    break

            ga[i].append(s)

        return ga


print(Solution().groupAnagrams(["act", "pots", "tops", "cat", "stop", "hat"]))
