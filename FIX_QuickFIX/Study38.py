prior = {"E1": 40}
fix = {150: "G", 17: "E2", 19: "E1", 32: 45}
delta = fix[32] - prior[fix[19]]
print(delta)
