import cProfile
import pstats
from functools import lru_cache

rates = {"East": 2, "West": 3}
places = ["East", "West", "East", "East"]

@lru_cache(maxsize=2)
def rate(place):
    return rates[place]

with cProfile.Profile() as profile:
    cost = sum(rate(p) for p in places)

stats = pstats.Stats(profile).stats
calls = sum(
    data[1] for key, data in stats.items()
    if key[2] == "rate"
)
print(cost, calls)
