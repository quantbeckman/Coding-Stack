# FIX & QuickFIX

Open [the notebook](00_FIX.ipynb) in Jupyter. You need Python 3.10 or later for the first 50 programs. The opening example on page 17 uses [tags.py](tags.py).

To run [Section 1.1](Study01.py) from page 20, open a terminal in this folder and enter the command below.

```sh
python3 Study01.py
```

Chapter 6 starts with [Study51.cpp](Study51.cpp). Use Linux with g++ and QuickFIX/C++ 1.15.1 development files.

```sh
g++ -std=c++14 -Wno-deprecated Study51.cpp -lquickfix -pthread -o demo && ./demo
```

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. TagValue encoding and framing | 20 | [Study01.py](Study01.py) |
| 2. Session sequencing and recovery | 43 | [Study11.py](Study11.py) |
| 3. Order fields and request types | 66 | [Study21.py](Study21.py) |
| 4. ExecutionReport fields and events | 89 | [Study31.py](Study31.py) |
| 5. Market data groups and byte frames | 112 | [Study41.py](Study41.py) |
| 6. QuickFIX field maps and messages | 135 | [Study51.cpp](Study51.cpp) |
| 7. Typed fields and repeating groups | 158 | [Study61.cpp](Study61.cpp) |
| 8. Sessions, stores and dictionaries | 181 | [Study71.cpp](Study71.cpp) |

## Chapter 9

Run `python3 verify.py` and `python3 replay.py` here. Read the message fragments in the book or notebook. Sections 9.11 to 9.17 use [session](session/). Open a terminal there to build the two in-memory sessions.

```sh
g++ -std=c++14 -Wno-deprecated lab.cpp -lquickfix -pthread -o lab && ./lab
```

| Section | Page | File |
|---|---:|---|
| 9.1 | 203 | [wire.py](wire.py) |
| 9.2 | 205 | [verify.py](verify.py) |
| 9.3 | 206 | Message in the book |
| 9.4 | 207 | Message in the book |
| 9.5 | 208 | Message in the book |
| 9.6 | 210 | Message in the book |
| 9.7 | 211 | Message in the book |
| 9.8 | 212 | Message in the book |
| 9.9 | 213 | [ledger.py](ledger.py) |
| 9.10 | 214 | [replay.py](replay.py) |
| 9.11 | 215 | [session/lab.cfg](session/lab.cfg) · [session/FIX44.xml](session/FIX44.xml) |
| 9.12 | 217 | [session/messages.hpp](session/messages.hpp) |
| 9.13 | 218 | [session/partial.hpp](session/partial.hpp) |
| 9.14 | 220 | [session/app.hpp](session/app.hpp) |
| 9.15 | 221 | [session/link.hpp](session/link.hpp) |
| 9.16 | 222 | [session/play.hpp](session/play.hpp) |
| 9.17 | 224 | [session/lab.cpp](session/lab.cpp) |
| 9.18 | 225 | Message in the book |
| 9.19 | 226 | Message in the book |
| 9.20 | 228 | Message in the book |

## Chapter 10

Open [broker](broker/README.md) to follow a Python order through QuickFIX/C++ to the local simulator. Keep both copies of `FIX44.xml` where they are. Each project reads its own dictionary.

This product includes software developed by quickfixengine.org (http://www.quickfixengine.org/). The QuickFIX license is included with [session](session/QUICKFIX-NOTICE.txt) and [broker](broker/QUICKFIX-NOTICE.txt).

[MIT license for code](../LICENSE) · [Text for personal study](../LICENSE-TEXT.md)
