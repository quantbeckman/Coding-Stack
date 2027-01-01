# Rust

Open [the notebook](00_Rust.ipynb) in Jupyter. You need Rust with edition 2021 support. The opening example on page 16 uses [spread.rs](spread.rs).

To run [Section 1.1](Study01.rs) from page 19, open a terminal in this folder and enter the command below.

```sh
rustc --edition=2021 Study01.rs -o demo && ./demo
```

The first 80 programs use the standard library. You can compile each one without a Cargo project.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Bindings, types and arithmetic | 19 | [Study01.rs](Study01.rs) |
| 2. Control flow and pattern matching | 42 | [Study11.rs](Study11.rs) |
| 3. Ownership, borrowing and slices | 65 | [Study21.rs](Study21.rs) |
| 4. Structs, enums and error handling | 88 | [Study31.rs](Study31.rs) |
| 5. Collections and string methods | 111 | [Study41.rs](Study41.rs) |
| 6. Iterators and closures | 134 | [Study51.rs](Study51.rs) |
| 7. Generics, traits and macros | 157 | [Study61.rs](Study61.rs) |
| 8. I/O, threads and checked integers | 180 | [Study71.rs](Study71.rs) |

## Chapter 9

Keep `quotes.txt` beside the parser. If you enter the Cargo project in Section 9.14, return to this folder before moving on. Run `rustc --edition=2021 --test replay_test.rs -o checks && ./checks` in Section 9.17.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | [midpoint.rs](midpoint.rs) |
| 9.2 | 203 | [state.rs](state.rs) |
| 9.3 | 205 | [amount.rs](amount.rs) |
| 9.4 | 206 | [indices.rs](indices.rs) |
| 9.5 | 208 | [windows.rs](windows.rs) |
| 9.6 | 209 | [symbol.rs](symbol.rs) |
| 9.7 | 210 | [borrow.rs](borrow.rs) |
| 9.8 | 212 | [quote.rs](quote.rs) |
| 9.9 | 213 | [width.rs](width.rs) |
| 9.10 | 215 | [parse.rs](parse.rs) · [quotes.txt](quotes.txt) |
| 9.11 | 216 | [counts.rs](counts.rs) |
| 9.12 | 218 | [excess.rs](excess.rs) |
| 9.13 | 219 | [traits.rs](traits.rs) |
| 9.14 | 220 | [modules.rs](modules.rs) |
| 9.15 | 222 | [channel.rs](channel.rs) |
| 9.16 | 223 | [replay.rs](replay.rs) |
| 9.17 | 225 | [replay_test.rs](replay_test.rs) |
| 9.18 | 226 | [shortfall.rs](shortfall.rs) |
| 9.19 | 228 | See the book |

[MIT license for code](../LICENSE) · [Text for personal study](../LICENSE-TEXT.md)
