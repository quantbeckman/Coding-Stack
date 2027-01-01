import asyncio
async def price(q):
    return 60 // q
async def main():
    jobs = [price(3), price(4)]
    out = await asyncio.gather(
        *jobs, return_exceptions=True)
    print([type(x).__name__ for x in out])
asyncio.run(main())
