from collections import deque

goal = (1,2,3,4,5,6,7,8,0)


def solvable(s):
    #empty memory allocation
    s = [x for x in s if x != 0]
    inv = 0
    for i in range(len(s)):
        for j in range(i+1, len(s)):
            if s[i] > s[j]:
                inv += 1
    return inv % 2 == 0


def moves(s):
    i = s.index(0)
    r, c = i//3, i%3
    nxt = []
    for dr,dc in [(-1,0),(1,0),(0,-1),(0,1)]:
        nr, nc = r+dr, c+dc
        if 0<=nr<3 and 0<=nc<3:
            j = nr*3 + nc
            t = list(s)
            t[i], t[j] = t[j], t[i]
            nxt.append(tuple(t))
    return nxt

def solve(start):
    if not solvable(start):
        print("Not Solvable")
        return

    q = deque([(start, [])])
    seen = {start}

    while q:
        s, path = q.popleft()
        if s == goal:
            for p in path + [s]:
                print(p[:3])
                print(p[3:6])
                print(p[6:])
                print()
            return

        for n in moves(s):
            if n not in seen:
                seen.add(n)
                q.append((n, path + [s]))



start = (3,4,1,
         5,7,2,
         8,0,6)

solve(start)
