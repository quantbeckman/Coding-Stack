# FIX & QuickFIX | Broker messaging

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/FIX_QuickFIX) with *How to read this book* on page 12. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 191 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.
* [Broker lab](broker/README.md) explains how to build and run the local FIX 4.4 session.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

`python3 tags.py` prints seven fields. The Python exercises run without the C++ engine.

Read the message fields first. The exercises in `examples` start with Python. The project includes the FIX 4.4 message dictionary. Install QuickFIX/C++ before compiling the native examples.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
python3 Study01.py
g++ -std=c++14 -Wno-deprecated Study51.cpp \
    -lquickfix -pthread -o demo
./demo
```

Use the first command for Python. The next two commands build and run the first native study on Linux with QuickFIX/C++ 1.15.1 development files installed. Its headers require the older C++ dialect shown. The session workshop uses the supplied `FIX44.xml`. Work offline. No account or market connection is involved.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Run `python3 verify.py` and `python3 replay.py`. The former prints one successful and two failed checks by design.

## Native session workshop

Open a terminal in `examples`. The files in `fields` contain study fragments with a visible `|` separator. They are intended for reading. Keep the two copies of `FIX44.xml` in place for the independent labs.

The lab runs two sessions in memory. It opens no connection to a broker. Use Linux with a C++14 compiler, the QuickFIX/C++ 1.15.1 development files and the matching `FIX44.xml` supplied beside `lab.cfg`. The QuickFIX/C++ engine is an external dependency. The separate C++ tutorial uses C++20.

```sh
g++ -std=c++14 -Wno-deprecated lab.cpp -lquickfix -pthread -o lab
./lab
```

Expect two logon reports, `Leaves 60` and `OK`. Session recovery and live connectivity depend on the counterparty.


## Python client and local broker

Chapter 10 uses the files in `broker`. Read `broker/README.md` for the toolchain and the two-terminal exercise. Run the following in a Linux terminal from the `FIX_QuickFIX` folder after installing the dependencies.

```sh
cd broker
make
python3 demo.py
python3 walkthrough.py
python3 two_orders.py
python3 -m unittest -v
```

The simulator accepts local connections. It requires no account.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| Setup | 17 | First program | [tags.py](examples/tags.py) |
| 9.1 | 203 | SOH delimiters and ASCII encoding | [wire.py](examples/wire.py) |
| 9.2 | 205 | BodyLength and CheckSum validation | [verify.py](examples/verify.py) |
| 9.3 | 206 | Session identifiers and MsgSeqNum | [fields/9-03.txt](examples/fields/9-03.txt) |
| 9.4 | 207 | Logon, TestRequest and Heartbeat | [fields/9-04.txt](examples/fields/9-04.txt) |
| 9.5 | 208 | NewOrderSingle fields and codes | Text in the book |
| 9.6 | 210 | ExecutionReport events and order status | [fields/9-06.txt](examples/fields/9-06.txt) |
| 9.7 | 211 | OrderCancelRequest and OrigClOrdID | [fields/9-07.txt](examples/fields/9-07.txt) |
| 9.8 | 212 | ResendRequest and sequence recovery | [fields/9-08.txt](examples/fields/9-08.txt) |
| 9.9 | 213 | ExecID deduplication and quantity checks | [ledger.py](examples/ledger.py) |
| 9.10 | 214 | Replay tests and conflicting ExecIDs | [replay.py](examples/replay.py) |
| 9.11 | 215 | QuickFIX session settings and FIX44.xml | [lab.cfg](examples/lab.cfg) · [FIX44.xml](examples/FIX44.xml) |
| 9.12 | 217 | Typed FIX44::NewOrderSingle fields | [messages.hpp](examples/messages.hpp) |
| 9.13 | 218 | Partial fills in FIX44::ExecutionReport | [partial.hpp](examples/partial.hpp) |
| 9.14 | 220 | QuickFIX application callbacks | [app.hpp](examples/app.hpp) |
| 9.15 | 221 | FIX::Responder and message delivery | [link.hpp](examples/link.hpp) |
| 9.16 | 222 | Session logon and sendToTarget | [play.hpp](examples/play.hpp) |
| 9.17 | 224 | SessionFactory and session ownership | [lab.cpp](examples/lab.cpp) |
| 9.18 | 225 | Snapshot groups and incremental updates | [fields/9-18.txt](examples/fields/9-18.txt) |
| 9.19 | 226 | LastQty and LastPx aggregation | [fields/9-19.txt](examples/fields/9-19.txt) |
| 9.20 | 228 | Session and application message types | Text in the book |
| 10 | 230 | Python and the QuickFIX/C++ connector | [Local broker lab](broker/README.md) |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.

The two copies of `FIX44.xml` come from [QuickFIX 1.15.1](https://github.com/quickfix/quickfix/blob/v1.15.1/spec/FIX44.xml). They retain the QuickFIX Software License, Version 1.0. See the [examples notice](examples/QUICKFIX-NOTICE.txt) and the [broker notice](broker/QUICKFIX-NOTICE.txt).

This product includes software developed by quickfixengine.org (http://www.quickfixengine.org/).
