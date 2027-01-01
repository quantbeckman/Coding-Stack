# C++

Open `00_CPP.ipynb` in Jupyter. You need Linux with g++ and the C++20 standard library. The opening example on page 16 uses `cost.cpp`.

To run `Study01.cpp` from Section 1.1 on page 19, open a terminal in this folder and enter the command below.

```sh
g++ -std=c++20 -pthread Study01.cpp -o demo && ./demo
```

Compile again after each edit. The second command runs the new program when compilation succeeds.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Types, expressions and output | 19 | `Study01.cpp` |
| 2. Control flow and scope | 42 | `Study11.cpp` |
| 3. Functions, references and pointers | 65 | `Study21.cpp` |
| 4. Containers and string views | 88 | `Study31.cpp` |
| 5. Classes and resource ownership | 111 | `Study41.cpp` |
| 6. Algorithms and ranges | 134 | `Study51.cpp` |
| 7. Templates and numeric operations | 157 | `Study61.cpp` |
| 8. Time, I/O and concurrency | 180 | `Study71.cpp` |

## Chapter 9

Keep `data.txt` beside the file reader. Section 9.18 splits a calculation across three files. Run `g++ -std=c++20 mean.cpp tests.cpp -o test && ./test` from this folder.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | `cents.cpp` |
| 9.2 | 203 | `input.cpp` |
| 9.3 | 205 | `side.cpp` |
| 9.4 | 206 | `batches.cpp` |
| 9.5 | 207 | `function.cpp` |
| 9.6 | 209 | `series.cpp` |
| 9.7 | 210 | `inventory.cpp` |
| 9.8 | 212 | `file.cpp`, `data.txt` |
| 9.9 | 213 | `order.cpp` |
| 9.10 | 214 | `absence.cpp` |
| 9.11 | 216 | `view.cpp` |
| 9.12 | 217 | `filter.cpp` |
| 9.13 | 219 | `fee.cpp` |
| 9.14 | 220 | `blocks.cpp` |
| 9.15 | 221 | `vwap.cpp` |
| 9.16 | 223 | `vwap_test.cpp` |
| 9.17 | 224 | `shortfall.cpp` |
| 9.18 | 226 | `mean.hpp`, `mean.cpp`, `tests.cpp` |

The MIT license covers the code. The text is for personal study.

## Chapter 10 — Orders, memory and execution

Use a C++20 compiler on Linux with POSIX threads. The memory layout examples use GCC on x86-64. Object sizes can differ on other platforms. Open `Practice` in a terminal. Run the first file with the command below. Substitute the corresponding Answer file for the worked solution.

```sh
g++ -std=c++20 -O2 -pthread Lab01.cpp -o lab
./lab
```

| Section | Case | Program | Exercise | Solution | Files in Practice |
|---|---:|---:|---:|---:|---|
| 10.1 | 236 | 237 | 238 | 239 | `Lab01.cpp`, `Answer01.cpp` |
| 10.2 | 240 | 241 | 242 | 243 | `Lab02.cpp`, `Answer02.cpp` |
| 10.3 | 244 | 245 | 246 | 247 | `Lab03.cpp`, `Answer03.cpp` |
| 10.4 | 248 | 249 | 250 | 251 | `Lab04.cpp`, `Answer04.cpp` |
| 10.5 | 252 | 253 | 254 | 255 | `Lab05.cpp`, `Answer05.cpp` |
| 10.6 | 256 | 257 | 258 | 259 | `Lab06.cpp`, `Answer06.cpp` |
| 10.7 | 260 | 261 | 262 | 263 | `Lab07.cpp`, `Answer07.cpp` |
| 10.8 | 264 | 265 | 266 | 267 | `Lab08.cpp`, `Answer08.cpp` |
| 10.9 | 268 | 269 | 270 | 271 | `Lab09.cpp`, `Answer09.cpp` |
| 10.10 | 272 | 273 | 274 | 275 | `Lab10.cpp`, `Answer10.cpp` |
| 10.11 | 276 | 277 | 278 | 279 | `Lab11.cpp`, `Answer11.cpp` |
| 10.12 | 280 | 281 | 282 | 283 | `Lab12.cpp`, `Answer12.cpp` |
| 10.13 | 284 | 285 | 286 | 287 | `Lab13.cpp`, `Answer13.cpp` |
| 10.14 | 288 | 289 | 290 | 291 | `Lab14.cpp`, `Answer14.cpp` |
| 10.15 | 292 | 293 | 294 | 295 | `Lab15.cpp`, `Answer15.cpp` |
| 10.16 | 296 | 297 | 298 | 299 | `Lab16.cpp`, `Answer16.cpp` |
| 10.17 | 300 | 301 | 302 | 303 | `Lab17.cpp`, `Answer17.cpp` |
| 10.18 | 304 | 305 | 306 | 307 | `Lab18.cpp`, `Answer18.cpp` |
| 10.19 | 308 | 309 | 310 | 311 | `Lab19.cpp`, `Answer19.cpp` |
| 10.20 | 312 | 313 | 314 | 315 | `Lab20.cpp`, `Answer20.cpp` |
| 10.21 | 316 | 317 | 318 | 319 | `Lab21.cpp`, `Answer21.cpp` |
| 10.22 | 320 | 321 | 322 | 323 | `Lab22.cpp`, `Answer22.cpp` |
| 10.23 | 324 | 325 | 326 | 327 | `Lab23.cpp`, `Answer23.cpp` |

### Project

Compile each project file as for Lab01.cpp. The exit status of the last test is zero on success.

| Page | File | Topic |
|---:|---|---|
| 328 | `Project01.cpp` | Who gets credit for a fill? |
| 329 | `Project02.cpp` | The same evidence in both orders |
| 330 | `Project03.cpp` | Cash and quantity across the boundary |
| 331 | `Project04.cpp` | What each worker returns |
| 332 | `Project05.cpp` | Move the split through every row |
