# SQL

Open [the notebook](00_SQL.ipynb) in Jupyter. You need the SQLite 3.38+ command line with JSON support. The opening example on page 16 uses [01_start.sql](01_start.sql).

To run [Section 1.1](Study01.sql) from page 19, open a terminal in this folder and enter the command below.

```sh
sqlite3 -batch -noheader -list :memory: < Study01.sql
```

Each of the first 80 files starts in a fresh database. Use the same command with the next filename.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Literals, expressions and types | 19 | [Study01.sql](Study01.sql) |
| 2. Predicates and NULL | 42 | [Study11.sql](Study11.sql) |
| 3. Joins, subqueries and sets | 65 | [Study21.sql](Study21.sql) |
| 4. Groups and aggregate functions | 88 | [Study31.sql](Study31.sql) |
| 5. Constraints and transactions | 111 | [Study41.sql](Study41.sql) |
| 6. Window functions and frames | 134 | [Study51.sql](Study51.sql) |
| 7. Dates, timestamps and intervals | 157 | [Study61.sql](Study61.sql) |
| 8. Recursion, JSON and indexes | 180 | [Study71.sql](Study71.sql) |

## Chapter 9

Start `sqlite3 :memory:` in this folder. Enter `.read 01_start.sql` and then `.read 02_assets.sql`. Continue in numerical order through `21_shortfall.sql` in the same session. Later queries use the tables you create along the way.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | [02_assets.sql](02_assets.sql) |
| 9.2 | 204 | [03_bars.sql](03_bars.sql) |
| 9.3 | 205 | [04_filter.sql](04_filter.sql) |
| 9.4 | 206 | [05_unknown.sql](05_unknown.sql) |
| 9.5 | 207 | [06_groups.sql](06_groups.sql) |
| 9.6 | 209 | [07_join.sql](07_join.sql) |
| 9.7 | 210 | [08_gaps.sql](08_gaps.sql) |
| 9.8 | 211 | [09_sets.sql](09_sets.sql) |
| 9.9 | 213 | [10_returns.sql](10_returns.sql) |
| 9.10 | 214 | [11_frames.sql](11_frames.sql) |
| 9.11 | 215 | [12_rank.sql](12_rank.sql) |
| 9.12 | 216 | [13_path.sql](13_path.sql) |
| 9.13 | 217 | [14_transaction.sql](14_transaction.sql) |
| 9.14 | 219 | [15_asof.sql](15_asof.sql) |
| 9.15 | 220 | [16_plan.sql](16_plan.sql) |
| 9.16 | 221 | [17_bind.sql](17_bind.sql) |
| 9.17 | 223 | [18_orders.sql](18_orders.sql) |
| 9.18 | 224 | [19_report.sql](19_report.sql) |
| 9.19 | 225 | [20_checks.sql](20_checks.sql) |
| 9.20 | 227 | [21_shortfall.sql](21_shortfall.sql) |
| 9.21 | 228 | See the book |

[MIT license for code](../LICENSE) · [Text for personal study](../LICENSE-TEXT.md)
