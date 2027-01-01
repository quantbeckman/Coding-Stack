# SQL | Databases

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/SQL) with *How to read this book* on page 11. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 197 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

Start `sqlite3 :memory:` with SQLite 3.38 or later. Enter `.read 01_start.sql`. Close this session with `.quit` before you begin the independent studies.

For Chapter 9, start a new in-memory SQLite session in `examples` and begin again with `01_start.sql`. Run the scripts in `examples` once, in numerical order, on the same connection. Later lessons use the tables and observations created earlier.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
sqlite3 -batch -noheader -list :memory: < Study01.sql
```

Use SQLite 3.38 or newer with JSON support. The command uses a Linux or macOS shell. Each study starts with a fresh database. Output uses `|` between fields, empty text for a displayed null and no headings. Inside a fresh SQLite console, enter `.mode list`, `.headers off` and `.read Study01.sql` on separate lines. Close it with `.quit` before the next study.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Run the scripts through `20_checks.sql` before comparing the independent cost calculation in `21_shortfall.sql`. The optional parameter exercise uses the SQLite command line.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| Setup | 16 | First program | [01_start.sql](examples/01_start.sql) |
| 9.1 | 202 | CREATE TABLE and INSERT INTO | [02_assets.sql](examples/02_assets.sql) |
| 9.2 | 204 | Composite keys and REFERENCES | [03_bars.sql](examples/03_bars.sql) |
| 9.3 | 205 | WHERE, ORDER BY and LIMIT | [04_filter.sql](examples/04_filter.sql) |
| 9.4 | 206 | CASE expressions and NULL comparisons | [05_unknown.sql](examples/05_unknown.sql) |
| 9.5 | 207 | GROUP BY and aggregate functions | [06_groups.sql](examples/06_groups.sql) |
| 9.6 | 209 | LEFT JOIN and aggregate counts | [07_join.sql](examples/07_join.sql) |
| 9.7 | 210 | CROSS JOIN and NOT EXISTS | [08_gaps.sql](examples/08_gaps.sql) |
| 9.8 | 211 | UNION ALL and duplicate detection | [09_sets.sql](examples/09_sets.sql) |
| 9.9 | 213 | CREATE VIEW and LAG | [10_returns.sql](examples/10_returns.sql) |
| 9.10 | 214 | Window aggregates over prior rows | [11_frames.sql](examples/11_frames.sql) |
| 9.11 | 215 | RANK and CTEs over matched dates | [12_rank.sql](examples/12_rank.sql) |
| 9.12 | 216 | Recursive CTEs with ROW_NUMBER | [13_path.sql](examples/13_path.sql) |
| 9.13 | 217 | UPDATE, DELETE and partial rollback | [14_changes.sql](examples/14_changes.sql) |
| 9.14 | 219 | Correlated timestamp lookups | [15_asof.sql](examples/15_asof.sql) |
| 9.15 | 220 | CREATE INDEX and query plans | [16_plan.sql](examples/16_plan.sql) |
| 9.16 | 221 | Named parameters in SQLite | [17_bind.sql](examples/17_bind.sql) |
| 9.17 | 223 | Parent and child table definitions | [18_orders.sql](examples/18_orders.sql) |
| 9.18 | 224 | Views with preaggregated joins | [19_report.sql](examples/19_report.sql) |
| 9.19 | 225 | SQL assertions within transactions | [20_checks.sql](examples/20_checks.sql) |
| 9.20 | 227 | Chained CTEs and aggregate expressions | [21_shortfall.sql](examples/21_shortfall.sql) |
| 9.21 | 228 | SQL clauses and SQLite extensions | Text in the book |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.
