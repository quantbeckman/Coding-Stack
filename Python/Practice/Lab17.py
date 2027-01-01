import asyncio

async def feed(q):
    for size in [4, -1, 6, None]:
        await q.put(size)

async def record(q):
    shares = 0
    while True:
        size = await q.get()
        if size is None:
            return shares
        shares += size
        print(shares)

async def main():
    q = asyncio.Queue(maxsize=1)
    _, final = await asyncio.gather(
        feed(q), record(q)
    )
    print("end", final)

asyncio.run(main())
