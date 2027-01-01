# FIX & QuickFIX

Open `00_FIX.ipynb` in Jupyter. You need Python 3.11 or later for the complete book. The opening example on page 17 uses `tags.py`.

To run `Study01.py` from Section 1.1 on page 20, open a terminal in this folder and enter the command below.

```sh
python3 Study01.py
```

Chapter 6 starts with `Study51.cpp`. Use Linux with g++ and QuickFIX/C++ 1.15.1 development files.

```sh
g++ -std=c++14 -Wno-deprecated Study51.cpp -lquickfix -pthread -o demo && ./demo
```

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. TagValue encoding and framing | 20 | `Study01.py` |
| 2. Session sequencing and recovery | 43 | `Study11.py` |
| 3. Order fields and request types | 66 | `Study21.py` |
| 4. ExecutionReport fields and events | 89 | `Study31.py` |
| 5. Market data groups and byte frames | 112 | `Study41.py` |
| 6. QuickFIX field maps and messages | 135 | `Study51.cpp` |
| 7. Typed fields and repeating groups | 158 | `Study61.cpp` |
| 8. Sessions, stores and dictionaries | 181 | `Study71.cpp` |

## Chapter 9

Run `python3 verify.py` and `python3 replay.py` here. Read the message fragments in the book or notebook. Sections 9.11 to 9.17 use `session`. Open a terminal there to build the two in-memory sessions.

```sh
g++ -std=c++14 -Wno-deprecated lab.cpp -lquickfix -pthread -o lab && ./lab
```

| Section | Page | File |
|---|---:|---|
| 9.1 | 203 | `wire.py` |
| 9.2 | 205 | `verify.py` |
| 9.3 | 206 | Message in the book |
| 9.4 | 207 | Message in the book |
| 9.5 | 208 | Message in the book |
| 9.6 | 210 | Message in the book |
| 9.7 | 211 | Message in the book |
| 9.8 | 212 | Message in the book |
| 9.9 | 213 | `ledger.py` |
| 9.10 | 214 | `replay.py` |
| 9.11 | 215 | `session/lab.cfg`, `session/FIX44.xml` |
| 9.12 | 217 | `session/messages.hpp` |
| 9.13 | 218 | `session/partial.hpp` |
| 9.14 | 220 | `session/app.hpp` |
| 9.15 | 221 | `session/link.hpp` |
| 9.16 | 222 | `session/play.hpp` |
| 9.17 | 224 | `session/lab.cpp` |
| 9.18 | 225 | Message in the book |
| 9.19 | 226 | Message in the book |
| 9.20 | 228 | Message in the book |

## Chapter 10

Open `broker/README.md` to follow a Python order through QuickFIX/C++ to the local simulator. Keep both copies of `FIX44.xml` where they are. Each project reads its own dictionary.

This product includes software developed by quickfixengine.org (`http://www.quickfixengine.org/`). Both `session` and `broker` include the QuickFIX license in `QUICKFIX-NOTICE.txt`.

The MIT license covers the code. The text is for personal study.


| Section | Page | Topic |
|---|---:|---|
| 10.1 | 231 | The Python client and the FIX engine |
| 10.2 | 232 | Context managers and session logon |
| 10.3 | 233 | Positional arguments and field types |
| 10.4 | 234 | Pipes, tabs and line boundaries |
| 10.5 | 235 | FIX44::NewOrderSingle and set |
| 10.6 | 236 | SessionID and sendToTarget |
| 10.7 | 237 | TCP streams and FIX message boundaries |
| 10.8 | 238 | fromApp and Report fields |
| 10.9 | 239 | ExecType, OrdStatus and partial fills |
| 10.10 | 240 | OrderCancelRequest and OrigClOrdID |
| 10.11 | 241 | Terminal states and quantity checks |
| 10.12 | 242 | OrderCancelReject and rejected orders |
| 10.13 | 243 | Timeouts and the last confirmed state |
| 10.14 | 244 | Local session settings |
| 10.15 | 245 | SenderCompID and TargetCompID |
| 10.16 | 246 | Assertions and repeatable session tests |
| 10.17 | 247 | Multiple orders and report identity |
| 10.18 | 248 | Broker certification and session recovery |

## Chapter 11 — Recovery and reconciliation

Use Python 3.11 or later for these exercises. The closing session also needs the local QuickFIX/C++ simulator from Chapter 10. Open `Practice` in a terminal. Run the first file with the command below. Substitute the corresponding Answer file for the worked solution.

```sh
python3 Lab01.py
```

| Section | Case | Program | Exercise | Solution | Files in Practice |
|---|---:|---:|---:|---:|---|
| 11.1 | 257 | 258 | 259 | 260 | `Lab01.py`, `Answer01.py` |
| 11.2 | 261 | 262 | 263 | 264 | `Lab02.py`, `Answer02.py` |
| 11.3 | 265 | 266 | 267 | 268 | `Lab03.py`, `Answer03.py` |
| 11.4 | 269 | 270 | 271 | 272 | `Lab04.py`, `Answer04.py` |
| 11.5 | 273 | 274 | 275 | 276 | `Lab05.py`, `Answer05.py` |
| 11.6 | 277 | 278 | 279 | 280 | `Lab06.py`, `Answer06.py` |
| 11.7 | 281 | 282 | 283 | 284 | `Lab07.py`, `Answer07.py` |
| 11.8 | 285 | 286 | 287 | 288 | `Lab08.py`, `Answer08.py` |
| 11.9 | 289 | 290 | 291 | 292 | `Lab09.py`, `Answer09.py` |
| 11.10 | 293 | 294 | 295 | 296 | `Lab10.py`, `Answer10.py` |
| 11.11 | 297 | 298 | 299 | 300 | `Lab11.py`, `Answer11.py` |
| 11.12 | 301 | 302 | 303 | 304 | `Lab12.py`, `Answer12.py` |
| 11.13 | 305 | 306 | 307 | 308 | `Lab13.py`, `Answer13.py` |
| 11.14 | 309 | 310 | 311 | 312 | `Lab14.py`, `Answer14.py` |
| 11.15 | 313 | 314 | 315 | 316 | `Lab15.py`, `Answer15.py` |
| 11.16 | 317 | 318 | 319 | 320 | `Lab16.py`, `Answer16.py` |
| 11.17 | 321 | 322 | 323 | 324 | `Lab17.py`, `Answer17.py` |
| 11.18 | 325 | 326 | 327 | 328 | `Lab18.py`, `Answer18.py` |

### Project

Run `make` from broker. From a fresh copy of Practice, run Project01.py through Project03.py in order. These exercises write reports.json and reset the fills table in the local orders.db. The broker connects to the loopback address.

| Page | File | Topic |
|---:|---|---|
| 329 | `Project01.py` | Four shares after a disconnect |
| 330 | `Project02.py` | Close the reader after the fill |
| 331 | `Project03.py` | Replay the overlap |
