# SQL

Open `00_SQL.ipynb` in Jupyter. You need the SQLite 3.38+ command line with JSON support. The opening example on page 16 uses `01_start.sql`.

To run `Study01.sql` from Section 1.1 on page 19, open a terminal in this folder and enter the command below.

```sh
sqlite3 -batch -noheader -list :memory: < Study01.sql
```

Each of the first 80 files starts in a fresh database. Use the same command with the next filename.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Literals, expressions and types | 19 | `Study01.sql` |
| 2. Predicates and NULL | 42 | `Study11.sql` |
| 3. Joins, subqueries and sets | 65 | `Study21.sql` |
| 4. Groups and aggregate functions | 88 | `Study31.sql` |
| 5. Constraints and transactions | 111 | `Study41.sql` |
| 6. Window functions and frames | 134 | `Study51.sql` |
| 7. Dates, timestamps and intervals | 157 | `Study61.sql` |
| 8. Recursion, JSON and indexes | 180 | `Study71.sql` |

## Chapter 9

Start `sqlite3 :memory:` in this folder. Enter `.read 01_start.sql` and then `.read 02_assets.sql`. Continue in numerical order through `21_shortfall.sql` in the same session. Later queries use the tables you create along the way.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | `02_assets.sql` |
| 9.2 | 204 | `03_bars.sql` |
| 9.3 | 205 | `04_filter.sql` |
| 9.4 | 206 | `05_unknown.sql` |
| 9.5 | 207 | `06_groups.sql` |
| 9.6 | 209 | `07_join.sql` |
| 9.7 | 210 | `08_gaps.sql` |
| 9.8 | 211 | `09_sets.sql` |
| 9.9 | 213 | `10_returns.sql` |
| 9.10 | 214 | `11_frames.sql` |
| 9.11 | 215 | `12_rank.sql` |
| 9.12 | 216 | `13_path.sql` |
| 9.13 | 217 | `14_transaction.sql` |
| 9.14 | 219 | `15_asof.sql` |
| 9.15 | 220 | `16_plan.sql` |
| 9.16 | 221 | `17_bind.sql` |
| 9.17 | 223 | `18_orders.sql` |
| 9.18 | 224 | `19_report.sql` |
| 9.19 | 225 | `20_checks.sql` |
| 9.20 | 227 | `21_shortfall.sql` |
| 9.21 | 228 | See the book |

The MIT license covers the code. The text is for personal study.

## Chapter 10 — Market data as of a decision

Use the SQLite 3.38 or later command line. Each file builds its own tables in a fresh database. Use list mode with headers off. Open `Practice` in a terminal. Run the first file with the command below. Substitute the corresponding Answer file for the worked solution.

```sh
sqlite3 -batch -noheader -list :memory: < Lab01.sql
```

The optional checks in `Engines/README.md` cover sections 10.13 and 10.14 with DuckDB and PostgreSQL.

| Section | Case | Program | Exercise | Solution | Files in Practice |
|---|---:|---:|---:|---:|---|
| 10.1 | 240 | 241 | 242 | 243 | `Lab01.sql`, `Answer01.sql` |
| 10.2 | 244 | 245 | 246 | 247 | `Lab02.sql`, `Answer02.sql` |
| 10.3 | 248 | 249 | 250 | 251 | `Lab03.sql`, `Answer03.sql` |
| 10.4 | 252 | 253 | 254 | 255 | `Lab04.sql`, `Answer04.sql` |
| 10.5 | 256 | 257 | 258 | 259 | `Lab05.sql`, `Answer05.sql` |
| 10.6 | 260 | 261 | 262 | 263 | `Lab06.sql`, `Answer06.sql` |
| 10.7 | 264 | 265 | 266 | 267 | `Lab07.sql`, `Answer07.sql` |
| 10.8 | 268 | 269 | 270 | 271 | `Lab08.sql`, `Answer08.sql` |
| 10.9 | 272 | 273 | 274 | 275 | `Lab09.sql`, `Answer09.sql` |
| 10.10 | 276 | 277 | 278 | 279 | `Lab10.sql`, `Answer10.sql` |
| 10.11 | 280 | 281 | 282 | 283 | `Lab11.sql`, `Answer11.sql` |
| 10.12 | 284 | 285 | 286 | 287 | `Lab12.sql`, `Answer12.sql` |
| 10.13 | 288 | 289 | 290 | 291 | `Lab13.sql`, `Answer13.sql` |
| 10.14 | 292 | 293 | 294 | 295 | `Lab14.sql`, `Answer14.sql` |
| 10.15 | 296 | 297 | 298 | 299 | `Lab15.sql`, `Answer15.sql` |
| 10.16 | 300 | 301 | 302 | 303 | `Lab16.sql`, `Answer16.sql` |
