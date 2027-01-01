from concurrent.futures import ProcessPoolExecutor
from multiprocessing import get_context

def replay(limit):
    closes = [51, 49, 53]
    moves = [-3, 3, 1]
    return sum(
        m for c, m in zip(closes, moves, strict=True)
        if c > limit
    )

if __name__ == "__main__":
    ctx = get_context("spawn")
    with ProcessPoolExecutor(
        max_workers=1, mp_context=ctx
    ) as pool:
        for x in pool.map(replay, [53, 51, 50]):
            print(x)
