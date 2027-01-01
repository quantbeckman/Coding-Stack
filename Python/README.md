# Python | Prototyping

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/Python) with *How to read this book* on page 11. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 201 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

`python3 trade.py` prints `15.0`. Use Python 3.11 or later. Two later examples require NumPy and pandas.

Run the scripts from a terminal or use a fresh notebook. Keep the files that import each other together in `examples`. Set up the environment for `vectors.py` and `sessions.py` in this same directory as shown in Section 9.15.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
python3 Study01.py
```

Windows users with the Python launcher can type `py Study01.py`. If you prefer a notebook, paste the program into an empty cell. Restart the runtime before changing studies so old names cannot affect a new result. Study 79 uses `asyncio.run` and works as printed in a script. Inside a notebook with an active event loop, use `await` on the same coroutine.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Run `python3 -m unittest test_pnl` and `python3 check_replay.py` from the same directory as the modules they import.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| Setup | 16 | First program | [trade.py](examples/trade.py) |
| 9.1 | 202 | Integer arithmetic with divmod() | [lots.py](examples/lots.py) |
| 9.2 | 204 | String methods and Decimal conversion | [parse.py](examples/parse.py) |
| 9.3 | 205 | Boolean expressions and None | [decision.py](examples/decision.py) |
| 9.4 | 206 | List slicing, copying and aliasing | [closes.py](examples/closes.py) |
| 9.5 | 208 | Iteration with range() and for | [returns.py](examples/returns.py) |
| 9.6 | 209 | Nested tests and loop termination | [breach.py](examples/breach.py) |
| 9.7 | 210 | Set membership and dictionary updates | [positions.py](examples/positions.py) |
| 9.8 | 211 | Type hints and keyword arguments | [measure.py](examples/measure.py) |
| 9.9 | 213 | Comprehensions and strict zip() | [pairing.py](examples/pairing.py) |
| 9.10 | 214 | Exceptions and finite number checks | [quality.py](examples/quality.py) |
| 9.11 | 215 | Path objects, CSV and datetime | [clock.py](examples/clock.py) |
| 9.12 | 216 | Instance state in a dataclass | [ledger.py](examples/ledger.py) |
| 9.13 | 218 | Rolling iterators with deque and yield | [window.py](examples/window.py) |
| 9.14 | 219 | Module imports and unittest | [pnl.py](examples/pnl.py) · [test_pnl.py](examples/test_pnl.py) |
| 9.15 | 221 | NumPy arrays and vector operations | [vectors.py](examples/vectors.py) |
| 9.16 | 222 | DataFrame.shift and rolling windows | [sessions.py](examples/sessions.py) |
| 9.17 | 223 | Generator functions and tuple state | [replay.py](examples/replay.py) |
| 9.18 | 225 | Regression tests with assert | [check_replay.py](examples/check_replay.py) |
| 9.19 | 226 | Closures and asynchronous generators | [feed.py](examples/feed.py) |
| 9.20 | 227 | Structural pattern matching and map() | [shortfall.py](examples/shortfall.py) |
| 9.21 | 229 | Python operators and built-in types | Text in the book |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.
