want, bought = 42, 4
waiting = {44: 6}
gap = {34: 42, 123: "Y", 36: 44}
if gap[123] != "Y" or gap[34] != want:
    raise ValueError("unexpected gap")
if gap[36] <= want:
    raise ValueError("no advance")
want = gap[36]
while want in waiting:
    bought += waiting.pop(want)
    want += 1
print(bought, want)
print(sorted(waiting))
