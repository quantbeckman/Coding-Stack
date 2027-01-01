# Rust

Open `00_Rust.ipynb` in Jupyter. You need Rust 1.85 or later with edition 2021. The opening example on page 16 uses `spread.rs`.

To run `Study01.rs` from Section 1.1 on page 19, open a terminal in this folder and enter the command below.

```sh
rustc --edition=2021 Study01.rs -o demo && ./demo
```

The first 80 programs use the standard library. You can compile each one without a Cargo project.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Bindings, types and arithmetic | 19 | `Study01.rs` |
| 2. Control flow and pattern matching | 42 | `Study11.rs` |
| 3. Ownership, borrowing and slices | 65 | `Study21.rs` |
| 4. Structs, enums and error handling | 88 | `Study31.rs` |
| 5. Collections and string methods | 111 | `Study41.rs` |
| 6. Iterators and closures | 134 | `Study51.rs` |
| 7. Generics, traits and macros | 157 | `Study61.rs` |
| 8. I/O, threads and checked integers | 180 | `Study71.rs` |

## Chapter 9

Keep `quotes.txt` beside the parser. If you enter the Cargo project in Section 9.14, return to this folder before moving on. Run `rustc --edition=2021 --test replay_test.rs -o checks && ./checks` in Section 9.17.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | `midpoint.rs` |
| 9.2 | 203 | `state.rs` |
| 9.3 | 205 | `amount.rs` |
| 9.4 | 206 | `indices.rs` |
| 9.5 | 208 | `windows.rs` |
| 9.6 | 209 | `symbol.rs` |
| 9.7 | 210 | `borrow.rs` |
| 9.8 | 212 | `quote.rs` |
| 9.9 | 213 | `width.rs` |
| 9.10 | 215 | `parse.rs`, `quotes.txt` |
| 9.11 | 216 | `counts.rs` |
| 9.12 | 218 | `excess.rs` |
| 9.13 | 219 | `traits.rs` |
| 9.14 | 220 | `modules.rs` |
| 9.15 | 222 | `channel.rs` |
| 9.16 | 223 | `replay.rs` |
| 9.17 | 225 | `replay_test.rs` |
| 9.18 | 226 | `shortfall.rs` |
| 9.19 | 228 | See the book |

The MIT license covers the code. The text is for personal study.

## Chapter 10 — Prices across ownership boundaries

Use Rust 1.85 or later with edition 2021. The closing project also uses Python 3 on Linux. No external Rust crates are needed. Open `Practice` in a terminal. Run the first file with the command below. Substitute the corresponding Answer file for the worked solution.

```sh
rustc --edition=2021 Lab01.rs -o lab
./lab
```

| Section | Case | Program | Exercise | Solution | Files in Practice |
|---|---:|---:|---:|---:|---|
| 10.1 | 240 | 241 | 242 | 243 | `Lab01.rs`, `Answer01.rs` |
| 10.2 | 244 | 245 | 246 | 247 | `Lab02.rs`, `Answer02.rs` |
| 10.3 | 248 | 249 | 250 | 251 | `Lab03.rs`, `Answer03.rs` |
| 10.4 | 252 | 253 | 254 | 255 | `Lab04.rs`, `Answer04.rs` |
| 10.5 | 256 | 257 | 258 | 259 | `Lab05.rs`, `Answer05.rs` |
| 10.6 | 260 | 261 | 262 | 263 | `Lab06.rs`, `Answer06.rs` |
| 10.7 | 264 | 265 | 266 | 267 | `Lab07.rs`, `Answer07.rs` |
| 10.8 | 268 | 269 | 270 | 271 | `Lab08.rs`, `Answer08.rs` |
| 10.9 | 272 | 273 | 274 | 275 | `Lab09.rs`, `Answer09.rs` |
| 10.10 | 276 | 277 | 278 | 279 | `Lab10.rs`, `Answer10.rs` |
| 10.11 | 280 | 281 | 282 | 283 | `Lab11.rs`, `Answer11.rs` |
| 10.12 | 284 | 285 | 286 | 287 | `Lab12.rs`, `Answer12.rs` |
| 10.13 | 288 | 289 | 290 | 291 | `Lab13.rs`, `Answer13.rs` |
| 10.14 | 292 | 293 | 294 | 295 | `Lab14.rs`, `Answer14.rs` |
| 10.15 | 296 | 297 | 298 | 299 | `Lab15.rs`, `Answer15.rs` |
| 10.16 | 300 | 301 | 302 | 303 | `Lab16.rs`, `Answer16.rs` |
| 10.17 | 304 | 305 | 306 | 307 | `Lab17.rs`, `Answer17.rs` |
| 10.18 | 308 | 309 | 310 | 311 | `Lab18.rs`, `Answer18.rs` |
| 10.19 | 312 | 313 | 314 | 315 | `Lab19.rs`, `Answer19.rs` |
| 10.20 | 316 | 317 | 318 | 319 | `Lab20.rs`, `Answer20.rs` |
| 10.21 | 320 | 321 | 322 | 323 | `Lab21.rs`, `Answer21.rs` |
| 10.22 | 324 | 325 | 326 | 327 | `Lab22.rs`, `Answer22.rs` |

### Project

On Linux run `rustc --edition=2021 Project01.rs -o bill && ./bill`, then `rustc --edition=2021 --crate-type=cdylib Project01.rs -o libbill.so`. Run the following Python files from Practice with Python 3.

| Page | File | Topic |
|---:|---|---|
| 328 | `Project01.rs` | A Python caller for Rust |
| 329 | `Project02.py` | Tell Python what the numbers mean |
| 330 | `Project03.py` | Keep a large result intact |
| 331 | `Project04.py` | Catch the first count that cannot fit |
| 332 | Reading | When the interface grows |
