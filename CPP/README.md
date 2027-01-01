# C++ | Low-latency execution

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/CPP) with *How to read this book* on page 11. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 194 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

`g++ -std=c++20 cost.cpp -o cost` then `./cost` prints `1000`. Add `-pthread` for the concurrent example.

Start in a browser or compile the files in `examples`. Read the compiler's first diagnostic before changing the calculation. The final tests reuse the project code.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
g++ -std=c++20 -pthread Study01.cpp -o demo
./demo
```

Use a recent GCC compiler and its C++20 standard library on Linux. The first command builds the executable and the second runs it. Rebuild whenever the source changes. If compilation fails, an older executable can remain in the folder, so check the compiler's message before running anything.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Run `g++ -std=c++20 vwap_test.cpp -o check` followed by `./check`. The combined test program includes the calculation.

Run `file.cpp` from the folder containing `data.txt` after compilation. The short middle row deliberately triggers `Error`. Section 9.18 uses `g++ -std=c++20 -Wall -Wextra -g mean.cpp tests.cpp -o test` followed by `./test`.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| Setup | 16 | First program | [cost.cpp](examples/cost.cpp) |
| 9.1 | 202 | Integer promotion and floating division | [cents.cpp](examples/cents.cpp) |
| 9.2 | 203 | Typed input and stream failure | [input.cpp](examples/input.cpp) |
| 9.3 | 205 | Boolean and conditional expressions | [side.cpp](examples/side.cpp) |
| 9.4 | 206 | Loop bounds and counter updates | [batches.cpp](examples/batches.cpp) |
| 9.5 | 207 | Functions and reference parameters | [function.cpp](examples/function.cpp) |
| 9.6 | 209 | Vectors, arrays and indexed access | [series.cpp](examples/series.cpp) |
| 9.7 | 210 | Structs, scoped enums and maps | [inventory.cpp](examples/inventory.cpp) |
| 9.8 | 212 | File streams and line parsing | [file.cpp](examples/file.cpp) · [data.txt](examples/data.txt) |
| 9.9 | 213 | Class interfaces and private data | [order.cpp](examples/order.cpp) |
| 9.10 | 214 | Optional results and exceptions | [absence.cpp](examples/absence.cpp) |
| 9.11 | 216 | Smart pointers, moves and spans | [view.cpp](examples/view.cpp) |
| 9.12 | 217 | Constrained templates and lambdas | [filter.cpp](examples/filter.cpp) |
| 9.13 | 219 | Abstract classes and virtual functions | [fee.cpp](examples/fee.cpp) |
| 9.14 | 220 | Asynchronous functions and futures | [blocks.cpp](examples/blocks.cpp) |
| 9.15 | 221 | Structured bindings and set insertion | [vwap.cpp](examples/vwap.cpp) |
| 9.16 | 223 | Assertions and exception tests | [vwap_test.cpp](examples/vwap_test.cpp) |
| 9.17 | 224 | constexpr functions and static_assert | [shortfall.cpp](examples/shortfall.cpp) |
| 9.18 | 226 | Headers, definitions and linker errors | [mean.hpp](examples/mean.hpp) · [mean.cpp](examples/mean.cpp) · [tests.cpp](examples/tests.cpp) |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.
