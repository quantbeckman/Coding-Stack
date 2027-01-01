# C++

Open [the notebook](00_CPP.ipynb) in Jupyter. You need Linux with g++ and the C++20 standard library. The opening example on page 16 uses [cost.cpp](cost.cpp).

To run [Section 1.1](Study01.cpp) from page 19, open a terminal in this folder and enter the command below.

```sh
g++ -std=c++20 -pthread Study01.cpp -o demo && ./demo
```

Compile again after each edit. The second command runs the new program when compilation succeeds.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Types, expressions and output | 19 | [Study01.cpp](Study01.cpp) |
| 2. Control flow and scope | 42 | [Study11.cpp](Study11.cpp) |
| 3. Functions, references and pointers | 65 | [Study21.cpp](Study21.cpp) |
| 4. Containers and string views | 88 | [Study31.cpp](Study31.cpp) |
| 5. Classes and resource ownership | 111 | [Study41.cpp](Study41.cpp) |
| 6. Algorithms and ranges | 134 | [Study51.cpp](Study51.cpp) |
| 7. Templates and numeric operations | 157 | [Study61.cpp](Study61.cpp) |
| 8. Time, I/O and concurrency | 180 | [Study71.cpp](Study71.cpp) |

## Chapter 9

Keep `data.txt` beside the file reader. Section 9.18 splits a calculation across three files. Run `g++ -std=c++20 mean.cpp tests.cpp -o test && ./test` from this folder.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | [cents.cpp](cents.cpp) |
| 9.2 | 203 | [input.cpp](input.cpp) |
| 9.3 | 205 | [side.cpp](side.cpp) |
| 9.4 | 206 | [batches.cpp](batches.cpp) |
| 9.5 | 207 | [function.cpp](function.cpp) |
| 9.6 | 209 | [series.cpp](series.cpp) |
| 9.7 | 210 | [inventory.cpp](inventory.cpp) |
| 9.8 | 212 | [file.cpp](file.cpp) · [data.txt](data.txt) |
| 9.9 | 213 | [order.cpp](order.cpp) |
| 9.10 | 214 | [absence.cpp](absence.cpp) |
| 9.11 | 216 | [view.cpp](view.cpp) |
| 9.12 | 217 | [filter.cpp](filter.cpp) |
| 9.13 | 219 | [fee.cpp](fee.cpp) |
| 9.14 | 220 | [blocks.cpp](blocks.cpp) |
| 9.15 | 221 | [vwap.cpp](vwap.cpp) |
| 9.16 | 223 | [vwap_test.cpp](vwap_test.cpp) |
| 9.17 | 224 | [shortfall.cpp](shortfall.cpp) |
| 9.18 | 226 | [mean.hpp](mean.hpp) · [mean.cpp](mean.cpp) · [tests.cpp](tests.cpp) |

[MIT license for code](../LICENSE) · [Text for personal study](../LICENSE-TEXT.md)
