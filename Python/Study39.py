from collections import deque
q = deque(["A", "B", "C"])
while q:
    print(q.popleft())
