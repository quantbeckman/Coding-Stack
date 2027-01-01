def record(x, log=None):
    if log is None:
        log = []
    log.append(x)
    return log

print(record(4))
print(record(9))
