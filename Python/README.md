# Python

Open `00_Python.ipynb` in Jupyter. You need Python 3.11 or later. The opening example on page 16 uses `trade.py`.

To run `Study01.py` from Section 1.1 on page 19, open a terminal in this folder and enter the command below.

```sh
python3 Study01.py
```

The final line in Study 79 uses `await main()` in Jupyter. Run the file as printed from a terminal, where `asyncio.run(main())` starts the event loop.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Names, types and operators | 19 | `Study01.py` |
| 2. Strings and numeric formats | 42 | `Study11.py` |
| 3. Lists, dictionaries and sets | 65 | `Study21.py` |
| 4. Conditions and loops | 88 | `Study31.py` |
| 5. Functions, arguments and scope | 111 | `Study41.py` |
| 6. Comprehensions and iterators | 134 | `Study51.py` |
| 7. Classes and special methods | 157 | `Study61.py` |
| 8. Exceptions, I/O and concurrency | 180 | `Study71.py` |

## Chapter 9

Keep the modules beside the scripts that import them. Sections 9.15 and 9.16 use NumPy and pandas. Section 9.15 gives the installation commands. Run `python3 -m unittest test_pnl` to check the calculation, then `python3 check_replay.py` after the replay exercise.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | `lots.py` |
| 9.2 | 203 | `parse.py` |
| 9.3 | 205 | `decision.py` |
| 9.4 | 206 | `closes.py` |
| 9.5 | 207 | `returns.py` |
| 9.6 | 209 | `breach.py` |
| 9.7 | 210 | `positions.py` |
| 9.8 | 211 | `measure.py` |
| 9.9 | 213 | `pairing.py` |
| 9.10 | 214 | `quality.py` |
| 9.11 | 215 | `clock.py` |
| 9.12 | 216 | `ledger.py` |
| 9.13 | 218 | `window.py` |
| 9.14 | 219 | `pnl.py`, `test_pnl.py` |
| 9.15 | 221 | `vectors.py` |
| 9.16 | 222 | `sessions.py` |
| 9.17 | 223 | `replay.py` |
| 9.18 | 225 | `check_replay.py` |
| 9.19 | 226 | `feed.py` |
| 9.20 | 227 | `shortfall.py` |
| 9.21 | 229 | See the book |

The MIT license covers the code. The text is for personal study.

## Chapter 10 — Research on a trading calendar

Use Python 3.11 or later with NumPy and pandas. Run each file as a separate program so it owns its event loop and worker processes. Open `Practice` in a terminal. Run the first file with the command below. Substitute the corresponding Answer file for the worked solution.

```sh
python3 Lab01.py
```

| Section | Case | Program | Exercise | Solution | Files in Practice |
|---|---:|---:|---:|---:|---|
| 10.1 | 243 | 244 | 245 | 246 | `Lab01.py`, `Answer01.py` |
| 10.2 | 247 | 248 | 249 | 250 | `Lab02.py`, `Answer02.py` |
| 10.3 | 251 | 252 | 253 | 254 | `Lab03.py`, `Answer03.py` |
| 10.4 | 255 | 256 | 257 | 258 | `Lab04.py`, `Answer04.py` |
| 10.5 | 259 | 260 | 261 | 262 | `Lab05.py`, `Answer05.py` |
| 10.6 | 263 | 264 | 265 | 266 | `Lab06.py`, `Answer06.py` |
| 10.7 | 267 | 268 | 269 | 270 | `Lab07.py`, `Answer07.py` |
| 10.8 | 271 | 272 | 273 | 274 | `Lab08.py`, `Answer08.py` |
| 10.9 | 275 | 276 | 277 | 278 | `Lab09.py`, `Answer09.py` |
| 10.10 | 279 | 280 | 281 | 282 | `Lab10.py`, `Answer10.py` |
| 10.11 | 283 | 284 | 285 | 286 | `Lab11.py`, `Answer11.py` |
| 10.12 | 287 | 288 | 289 | 290 | `Lab12.py`, `Answer12.py` |
| 10.13 | 291 | 292 | 293 | 294 | `Lab13.py`, `Answer13.py` |
| 10.14 | 295 | 296 | 297 | 298 | `Lab14.py`, `Answer14.py` |
| 10.15 | 299 | 300 | 301 | 302 | `Lab15.py`, `Answer15.py` |
| 10.16 | 303 | 304 | 305 | 306 | `Lab16.py`, `Answer16.py` |
| 10.17 | 307 | 308 | 309 | 310 | `Lab17.py`, `Answer17.py` |
| 10.18 | 311 | 312 | 313 | 314 | `Lab18.py`, `Answer18.py` |
| 10.19 | 315 | 316 | 317 | 318 | `Lab19.py`, `Answer19.py` |
| 10.20 | 319 | 320 | 321 | 322 | `Lab20.py`, `Answer20.py` |
| 10.21 | 323 | 324 | 325 | 326 | `Lab21.py`, `Answer21.py` |
| 10.22 | 327 | 328 | 329 | 330 | `Lab22.py`, `Answer22.py` |

### Project

Run Project01.py through Project05.py in order. Keep the files together for the imports.

| Page | File | Topic |
|---:|---|---|
| 331 | `Project01.py` | The close the desk had on file |
| 332 | `Project02.py` | Decisions at the open |
| 333 | `Project03.py` | Two versions of Monday |
| 334 | `Project04.py` | Every file order |
| 335 | `Project05.py` | When a report goes missing |
