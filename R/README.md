# R | Statistical analysis

Use this [companion folder](https://github.com/quantbeckman/Coding-Stack/tree/main/R) with *How to read this book* on page 11. The paths in the book start here. Extract the archive before you run the programs. Work on a copy so you can repeat a calculation with the original inputs.

* [Study index](studies/README.md) links all 80 sections to their programs, revisions and diagnostic examples.
* [Worked solutions](solutions.md) covers the 193 study, review and workshop questions.
* [Examples](examples/) contains the introductory files and the chapter workshops. The table below lists them in reading order.

[Chapter 1](studies/README.md#chapter-1) · [Chapter 2](studies/README.md#chapter-2) · [Chapter 3](studies/README.md#chapter-3) · [Chapter 4](studies/README.md#chapter-4) · [Chapter 5](studies/README.md#chapter-5) · [Chapter 6](studies/README.md#chapter-6) · [Chapter 7](studies/README.md#chapter-7) · [Chapter 8](studies/README.md#chapter-8)

## Run the introductory example

Open a terminal in `examples` after extracting this archive.

`Rscript 01_bill.R` prints `[1] 40`. Use R 4.1 or later.

Run the numbered scripts in `examples` one at a time. Each creates its own inputs and uses the standard R installation. The plot lesson writes a local file.

## Run an independent study

Open a terminal in a clean working copy of `studies/first`. Use these commands for the first file of each type. Change the file number as shown on the page.

```sh
Rscript --vanilla Study01.R
```

Use R 4.1 or later with its standard packages. The flag starts a clean session without reading a saved workspace or your startup files. From the R console in the file's folder, `source("Study01.R")` also runs the program. Keep the printed precision separate from the value stored in memory.

* `studies/first` holds 80 original programs. Run each one in its own fresh session.
* `studies/change` contains 80 complete solutions with the same names. Run these from their own folder. Discard local files created by one run before repeating it.
* `repairs` contains 80 deliberately damaged programs saved as plain text for inspection. Each differs from the original in one line. The error belongs to the original study, even when the solution above it uses different code.

All demonstrations use local teaching inputs. Work in a disposable copy instead of a folder with business data. Diagnostics, whitespace, numerical precision and library output can vary across toolchains. Scripts that exercise failure handling may return a nonzero status.

## Check the project

Open a terminal in `examples`.

Run `Rscript 19_test.R` to check that truncating the history leaves earlier results unchanged.

## Files in reading order

| Section | Page | Topic | Files |
|---|---:|---|---|
| Setup | 16 | First program | [01_bill.R](examples/01_bill.R) |
| 9.1 | 202 | Vectors and weighted.mean() | [02_weights.R](examples/02_weights.R) |
| 9.2 | 203 | Offset subscripts and prod() | [03_index.R](examples/03_index.R) |
| 9.3 | 205 | Logical selection and is.finite() | [04_gaps.R](examples/04_gaps.R) |
| 9.4 | 206 | CSV import and date ordering | [05_import.R](examples/05_import.R) |
| 9.5 | 207 | Factors, lists and aggregate() | [06_shapes.R](examples/06_shapes.R) |
| 9.6 | 208 | Key validation and merge() | [07_merge.R](examples/07_merge.R) |
| 9.7 | 209 | Function arguments and input validation | [08_function.R](examples/08_function.R) |
| 9.8 | 210 | Indexed loops and cummax() | [09_loop.R](examples/09_loop.R) |
| 9.9 | 212 | List iteration with vapply() and lapply() | [10_apply.R](examples/10_apply.R) |
| 9.10 | 213 | Function factories and closures | [11_scope.R](examples/11_scope.R) |
| 9.11 | 214 | Matrix products and covariance | [12_matrix.R](examples/12_matrix.R) |
| 9.12 | 215 | Normal distributions and simulation | [13_draws.R](examples/13_draws.R) |
| 9.13 | 216 | Linear models and prediction | [14_model.R](examples/14_model.R) |
| 9.14 | 218 | Bootstrap estimates with sample.int() | [15_bootstrap.R](examples/15_bootstrap.R) |
| 9.15 | 219 | S3 classes and print methods | [16_class.R](examples/16_class.R) |
| 9.16 | 220 | PDF graphics with plot() and par() | [17_plot.R](examples/17_plot.R) |
| 9.17 | 221 | Lagged vectors and conditional selection | [18_strategy.R](examples/18_strategy.R) |
| 9.18 | 223 | Tests with stopifnot() and all.equal() | [19_test.R](examples/19_test.R) |
| 9.19 | 224 | Vectorized functions over data frames | [20_shortfall.R](examples/20_shortfall.R) |
| 9.20 | 225 | Base R syntax and function reference | Text in the book |

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.
