# Bash

Open `00_Bash.ipynb` in Jupyter. You need Bash 5 and GNU utilities on Linux or WSL. Try the commands on page 16 in a terminal.

To run `Study01.sh` from Section 1.1 on page 19, open a terminal in this folder and enter the command below.

```sh
LC_ALL=C bash Study01.sh
```

Use a fresh practice folder. Some programs write or replace files. Chapter 6 uses `job.sh` to separate two output streams. Chapter 8 uses `check.sh` to return status 4.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Commands, words and quotes | 19 | `Study01.sh` |
| 2. Parameter expansion | 42 | `Study11.sh` |
| 3. Integer arithmetic and arrays | 65 | `Study21.sh` |
| 4. Conditionals and pattern matching | 88 | `Study31.sh` |
| 5. Loops, functions and arguments | 111 | `Study41.sh` |
| 6. Redirections and pipelines | 134 | `Study51.sh` |
| 7. Pathnames and text utilities | 157 | `Study61.sh` |
| 8. Shell processes and exit status | 180 | `Study71.sh` |

## Chapter 9

Work through the files in the order shown. Run `bash streams.sh` before `bash preview.sh -n 2 prices.txt`. Section 9.15 supplies the records for `day.tsv`. Keep `totals.awk` beside `daily.sh` and run `bash daily.sh day.tsv`.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | `paths.sh` |
| 9.2 | 204 | `streams.sh` |
| 9.3 | 205 | `status.sh` |
| 9.4 | 206 | `request.sh` |
| 9.5 | 208 | `cash.sh` |
| 9.6 | 209 | `records.sh` |
| 9.7 | 210 | `names.sh` |
| 9.8 | 212 | `patterns.sh` |
| 9.9 | 213 | `pipes.sh` |
| 9.10 | 214 | `scope.sh` |
| 9.11 | 216 | `preview.sh` |
| 9.12 | 217 | `weighted.sh` |
| 9.13 | 218 | `publish.sh` |
| 9.14 | 219 | `jobs.sh` |
| 9.15 | 221 | `totals.awk` |
| 9.16 | 222 | `daily.sh` |
| 9.17 | 223 | `shortfall.sh` |
| 9.18 | 225 | `daily.sh` |

The MIT license covers the code. The text is for personal study.
