# Bash | Automation

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/Bash) with *How to read this book* on page 11. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 200 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

`bash paths.sh` creates a sample file. Use a disposable working directory, Bash 5 and GNU tools on Linux or WSL.

Use a disposable copy of `examples` on Linux or WSL. Some commands replace demonstration files in the current folder. Run the examples in order in the same working directory. Chapter 6 uses `job.sh` to generate output on both streams. Chapter 8 uses `check.sh` to return status 4 deliberately.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
LC_ALL=C bash Study01.sh
```

Use Bash 5 with GNU utilities on Linux or Ubuntu in WSL. The locale setting above keeps sorting and diagnostics consistent. Run each file from a clean practice directory in a fresh shell. Some studies create or replace local files, change shell settings or return a failure status on purpose. Never use your data directory as the practice folder.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Follow the sample batch instructions in sections 9.15 and 9.16 before running `daily.sh`. Compare the published file before and after the rejected input.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| 6 | 133 | Output and error streams | [job.sh](examples/job.sh) |
| 8 | 179 | Exit status of a background job | [check.sh](examples/check.sh) |
| 9.1 | 202 | Quoted variables in pathnames | [paths.sh](examples/paths.sh) |
| 9.2 | 203 | Standard streams and redirections | [streams.sh](examples/streams.sh) |
| 9.3 | 205 | Exit codes, if and file tests | [status.sh](examples/status.sh) |
| 9.4 | 206 | Argument counts and default values | [request.sh](examples/request.sh) |
| 9.5 | 207 | Decimal arithmetic and input checks | [cash.sh](examples/cash.sh) |
| 9.6 | 208 | Line input without a final newline | [records.sh](examples/records.sh) |
| 9.7 | 210 | Array elements as separate arguments | [names.sh](examples/names.sh) |
| 9.8 | 211 | Pathname expansion and substitution | [patterns.sh](examples/patterns.sh) |
| 9.9 | 212 | Pipeline failures and PIPESTATUS | [pipes.sh](examples/pipes.sh) |
| 9.10 | 213 | Command and process substitution | [scope.sh](examples/scope.sh) |
| 9.11 | 215 | Functions, local variables and getopts | [preview.sh](examples/preview.sh) |
| 9.12 | 216 | Group totals in awk arrays | [weighted.sh](examples/weighted.sh) |
| 9.13 | 217 | Temporary files and signal traps | [publish.sh](examples/publish.sh) |
| 9.14 | 218 | Job identifiers and wait status | [jobs.sh](examples/jobs.sh) |
| 9.15 | 219 | Record validation with awk | [totals.awk](examples/totals.awk) |
| 9.16 | 221 | Pipeline checks and atomic rename | [daily.sh](examples/daily.sh) |
| 9.17 | 222 | Parallel arrays and indexed arithmetic | [shortfall.sh](examples/shortfall.sh) |
| 9.18 | 223 | Bash syntax and debugging options | [daily.sh](examples/daily.sh) |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.
