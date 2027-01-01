# Python

Open [the notebook](00_Python.ipynb) in Jupyter. You need Python 3.11 or later. The opening example on page 16 uses [trade.py](trade.py).

To run [Section 1.1](Study01.py) from page 19, open a terminal in this folder and enter the command below.

```sh
python3 Study01.py
```

The final line in Study 79 uses `await main()` in Jupyter. Run the file as printed from a terminal, where `asyncio.run(main())` starts the event loop.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Names, types and operators | 19 | [Study01.py](Study01.py) |
| 2. Strings and numeric formats | 42 | [Study11.py](Study11.py) |
| 3. Lists, dictionaries and sets | 65 | [Study21.py](Study21.py) |
| 4. Conditions and loops | 88 | [Study31.py](Study31.py) |
| 5. Functions, arguments and scope | 111 | [Study41.py](Study41.py) |
| 6. Comprehensions and iterators | 134 | [Study51.py](Study51.py) |
| 7. Classes and special methods | 157 | [Study61.py](Study61.py) |
| 8. Exceptions, I/O and concurrency | 180 | [Study71.py](Study71.py) |

## Chapter 9

Keep the modules beside the scripts that import them. Sections 9.15 and 9.16 use NumPy and pandas. Section 9.15 gives the installation commands. Run `python3 -m unittest test_pnl` to check the calculation, then `python3 check_replay.py` after the replay exercise.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | [lots.py](lots.py) |
| 9.2 | 203 | [parse.py](parse.py) |
| 9.3 | 205 | [decision.py](decision.py) |
| 9.4 | 206 | [closes.py](closes.py) |
| 9.5 | 207 | [returns.py](returns.py) |
| 9.6 | 209 | [breach.py](breach.py) |
| 9.7 | 210 | [positions.py](positions.py) |
| 9.8 | 211 | [measure.py](measure.py) |
| 9.9 | 213 | [pairing.py](pairing.py) |
| 9.10 | 214 | [quality.py](quality.py) |
| 9.11 | 215 | [clock.py](clock.py) |
| 9.12 | 216 | [ledger.py](ledger.py) |
| 9.13 | 218 | [window.py](window.py) |
| 9.14 | 219 | [pnl.py](pnl.py) · [test_pnl.py](test_pnl.py) |
| 9.15 | 221 | [vectors.py](vectors.py) |
| 9.16 | 222 | [sessions.py](sessions.py) |
| 9.17 | 223 | [replay.py](replay.py) |
| 9.18 | 225 | [check_replay.py](check_replay.py) |
| 9.19 | 226 | [feed.py](feed.py) |
| 9.20 | 227 | [shortfall.py](shortfall.py) |
| 9.21 | 229 | See the book |

[MIT license for code](../LICENSE) · [Text for personal study](../LICENSE-TEXT.md)
