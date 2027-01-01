# Rust | Low-latency data processing

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/Rust) with *How to read this book* on page 11. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 198 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

`rustc --edition=2021 spread.rs` then `./spread` prints `3 cents`.

Use the playground for the first program. The files in `examples` also run with a local Rust toolchain. Work through ownership and borrowing before the replay.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
rustc --edition=2021 Study01.rs -o demo
./demo
```

Use a current stable Rust toolchain with the 2021 edition selected. The first line builds the program. Run the second after a successful build. On Windows choose `-o demo.exe` and launch `.\demo.exe` from PowerShell. The compiler can warn about an unused name even when the build succeeds.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Run `rustc --edition=2021 --test replay_test.rs -o checks` followed by `./checks`. The three tests have already been appended to this copy.

Keep `quotes.txt` in the working directory for the file input variation. The test target is `replay_test.rs`. The shorter `replay.rs` contains the calculation by itself.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| Setup | 16 | First program | [spread.rs](examples/spread.rs) |
| 9.1 | 202 | Type annotations and numeric casts | [midpoint.rs](examples/midpoint.rs) |
| 9.2 | 203 | Boolean operators and if expressions | [state.rs](examples/state.rs) |
| 9.3 | 205 | Option returns and checked arithmetic | [amount.rs](examples/amount.rs) |
| 9.4 | 206 | Arrays, vectors and loop control | [indices.rs](examples/indices.rs) |
| 9.5 | 208 | Slice arguments and sliding windows | [windows.rs](examples/windows.rs) |
| 9.6 | 209 | Moves, copies and string borrowing | [symbol.rs](examples/symbol.rs) |
| 9.7 | 210 | Mutable borrows and lifetime parameters | [borrow.rs](examples/borrow.rs) |
| 9.8 | 212 | Struct definitions and impl blocks | [quote.rs](examples/quote.rs) |
| 9.9 | 213 | Result variants and match expressions | [errors.rs](examples/errors.rs) |
| 9.10 | 215 | String parsing and error propagation | [parse.rs](examples/parse.rs) · [quotes.txt](examples/quotes.txt) |
| 9.11 | 216 | HashMap entries and key lookup | [counts.rs](examples/counts.rs) |
| 9.12 | 218 | Iterator adapters and closures | [excess.rs](examples/excess.rs) |
| 9.13 | 219 | Generic functions and trait bounds | [traits.rs](examples/traits.rs) |
| 9.14 | 220 | Cargo packages, modules and unit tests | [modules.rs](examples/modules.rs) |
| 9.15 | 222 | Thread communication with mpsc | [channel.rs](examples/channel.rs) |
| 9.16 | 223 | Tuple patterns and optional state | [replay.rs](examples/replay.rs) |
| 9.17 | 225 | Regression tests with assert_eq! | [replay_test.rs](examples/replay_test.rs) |
| 9.18 | 226 | Checked arithmetic with try_fold | [shortfall.rs](examples/shortfall.rs) |
| 9.19 | 228 | Compiler diagnostics for moved values | Text in the book |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.
