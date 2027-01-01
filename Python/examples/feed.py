import asyncio

def above(limit):
    def accept(price):
        return price > limit
    return accept

async def quotes():
    for value in [49, 51, 50, 52]:
        await asyncio.sleep(0)
        yield value

async def collect(test):
    return [p async for p in quotes() if test(p)]

if __name__ == "__main__":
    print(asyncio.run(collect(above(50))))
