# Java | Trading services

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/Java) with *How to read this book* on page 11. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 195 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

`java Cost.java` prints `250300`. Install a JDK version 17 or later.

Begin in the `examples` directory with a Java Development Kit. Match the filename to the public class. Keep the input file beside its reader and the project beside its tests.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
java Study01.java
```

Use a Java Development Kit from version 17 onward. If you prefer separate compilation, type `javac Study01.java`, then `java Study01` after it succeeds. Keep the capitalization. The first and changed programs have the same public class name, so store them in separate folders and run one file at a time.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Keep `data.txt` beside the reader. Compile the two project files with `javac Reconcile.java Tests.java` and run `java Tests`.

The packaged copy in `desk/Cost.java` belongs to Section 9.20. From `examples`, run `javac -d . desk/Cost.java` and then `java -cp . desk.Cost`.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| Setup | 16 | First program | [Cost.java](examples/Cost.java) |
| 9.1 | 202 | main and command-line arguments | [Amount.java](examples/Amount.java) |
| 9.2 | 203 | Primitive types, casts and var | [Fraction.java](examples/Fraction.java) |
| 9.3 | 205 | Boolean guards and switch expressions | [Status.java](examples/Status.java) |
| 9.4 | 206 | Array traversal with indexed for loops | [Average.java](examples/Average.java) |
| 9.5 | 208 | Static methods and return types | [Price.java](examples/Price.java) |
| 9.6 | 209 | Constructors and private fields | [Balance.java](examples/Balance.java) |
| 9.7 | 211 | Records, validation and enums | [Trade.java](examples/Trade.java) |
| 9.8 | 212 | List, Set and Map operations | [Repeats.java](examples/Repeats.java) |
| 9.9 | 213 | Generic methods, wildcards and Optional | [First.java](examples/First.java) |
| 9.10 | 215 | Interfaces, overrides and lambdas | [Rates.java](examples/Rates.java) |
| 9.11 | 216 | Abstract classes and inheritance | [Checked.java](examples/Checked.java) |
| 9.12 | 217 | Stream filters and grouped reductions | [Group.java](examples/Group.java) |
| 9.13 | 219 | BigDecimal arithmetic and rounding | [Decimals.java](examples/Decimals.java) |
| 9.14 | 220 | File I/O and exception chaining | [data.txt](examples/data.txt) · [Reader.java](examples/Reader.java) |
| 9.15 | 222 | Instant, Duration and time zones | [Time.java](examples/Time.java) |
| 9.16 | 223 | ExecutorService and Future results | [Tasks.java](examples/Tasks.java) |
| 9.17 | 225 | Duplicate detection with putIfAbsent | [Reconcile.java](examples/Reconcile.java) |
| 9.18 | 226 | Exception tests and assertions | [Tests.java](examples/Tests.java) |
| 9.19 | 228 | Record varargs and enum switches | [Shortfall.java](examples/Shortfall.java) |
| 9.20 | 229 | Java syntax and compiler diagnostics | [desk/Cost.java](examples/desk/Cost.java) |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.
