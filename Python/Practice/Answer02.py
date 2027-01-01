from bisect import bisect_left

minutes = [520, 540]
closes = [49, 52]

def known(cut):
    stop = bisect_left(minutes, cut)
    if stop == 0:
        return None
    return closes[stop - 1]

for t in [515, 530, 540, 550]:
    print(t, known(t))
