goal = (1, 2, 3,
        4, 5, 6,
        7, 8, 0)

def reachable(start):
    s = [x for x in start if x != 0]
    inv = 0
    for i in range(len(s)):
        for j in range(i + 1, len(s)):
            if s[i] > s[j]:
                inv += 1
    return inv % 2 == 0


start = (3, 4, 1,
         5, 7, 2,
         8, 0, 6)

if reachable(start):
    result = goal
    print(result)
else:
    print("Goal state not reachable")
