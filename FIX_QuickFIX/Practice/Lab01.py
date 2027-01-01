new = {150: "0", 14: 0, 151: 10}
fill = {150: "F", 32: 4, 14: 4, 151: 6}
end = {150: "4", 14: 4, 151: 0}
history = [new, fill, end]

bought = sum(r[32] for r in history
             if r[150] == "F")
last = history[-1]
print(bought, last[151])
print(last[14] - bought)
