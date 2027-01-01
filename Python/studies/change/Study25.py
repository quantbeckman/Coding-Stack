queues = [[] for _ in range(2)]
queues[0].append("E1")
print(queues)
print(queues[0] is queues[1])
