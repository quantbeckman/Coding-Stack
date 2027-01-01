# R

Open `00_R.ipynb` in Jupyter. You need R 4.1 or later with its standard packages for Chapters 1 to 9. The opening example on page 16 uses `01_bill.R`.

To run `Study01.R` from Section 1.1 on page 19, open a terminal in this folder and enter the command below.

```sh
Rscript --vanilla Study01.R
```

Run each file in a fresh R session so a variable from an earlier exercise cannot affect the result.

## Chapters 1 to 8

The name above each listing is the file to open. Edit a copy, then check the next page of the book for the solution.

| Chapter | First page | First script |
|---|---:|---|
| 1. Values, vectors and arithmetic | 19 | `Study01.R` |
| 2. Subscripts and missing values | 42 | `Study11.R` |
| 3. Lists, data frames and strings | 65 | `Study21.R` |
| 4. Control flow and functions | 88 | `Study31.R` |
| 5. Groups, joins and matrices | 111 | `Study41.R` |
| 6. Dates, time and summary statistics | 134 | `Study51.R` |
| 7. Simulation and model formulas | 157 | `Study61.R` |
| 8. Evaluation, closures and methods | 180 | `Study71.R` |

## Chapter 9

Run the numbered scripts in order. Each builds its own data. Section 9.16 saves a chart in your working folder.

| Section | Page | File |
|---|---:|---|
| 9.1 | 202 | `02_weights.R` |
| 9.2 | 203 | `03_index.R` |
| 9.3 | 205 | `04_gaps.R` |
| 9.4 | 206 | `05_import.R` |
| 9.5 | 207 | `06_shapes.R` |
| 9.6 | 209 | `07_merge.R` |
| 9.7 | 210 | `08_function.R` |
| 9.8 | 211 | `09_loop.R` |
| 9.9 | 212 | `10_apply.R` |
| 9.10 | 214 | `11_scope.R` |
| 9.11 | 215 | `12_matrix.R` |
| 9.12 | 216 | `13_draws.R` |
| 9.13 | 217 | `14_model.R` |
| 9.14 | 219 | `15_bootstrap.R` |
| 9.15 | 220 | `16_class.R` |
| 9.16 | 221 | `17_plot.R` |
| 9.17 | 223 | `18_strategy.R` |
| 9.18 | 224 | `19_test.R` |
| 9.19 | 225 | `20_shortfall.R` |
| 9.20 | 226 | See the book |

The MIT license covers the code. The text is for personal study.

## Chapter 10 — Returns on a shared calendar

Use R 4.1 or later with zoo, xts, data.table and dplyr. The last exercise starts two local R workers. Open `Practice` in a terminal. Run the first file with the command below. Substitute the corresponding Answer file for the worked solution.

```sh
Rscript --vanilla Lab01.R
```

Install the packages in R with `install.packages(c("zoo", "xts", "data.table", "dplyr"))`.

| Section | Case | Program | Exercise | Solution | Files in Practice |
|---|---:|---:|---:|---:|---|
| 10.1 | 237 | 238 | 239 | 240 | `Lab01.R`, `Answer01.R` |
| 10.2 | 241 | 242 | 243 | 244 | `Lab02.R`, `Answer02.R` |
| 10.3 | 245 | 246 | 247 | 248 | `Lab03.R`, `Answer03.R` |
| 10.4 | 249 | 250 | 251 | 252 | `Lab04.R`, `Answer04.R` |
| 10.5 | 253 | 254 | 255 | 256 | `Lab05.R`, `Answer05.R` |
| 10.6 | 257 | 258 | 259 | 260 | `Lab06.R`, `Answer06.R` |
| 10.7 | 261 | 262 | 263 | 264 | `Lab07.R`, `Answer07.R` |
| 10.8 | 265 | 266 | 267 | 268 | `Lab08.R`, `Answer08.R` |
| 10.9 | 269 | 270 | 271 | 272 | `Lab09.R`, `Answer09.R` |
| 10.10 | 273 | 274 | 275 | 276 | `Lab10.R`, `Answer10.R` |
| 10.11 | 277 | 278 | 279 | 280 | `Lab11.R`, `Answer11.R` |

### Project

Run Project01.R and Project02.R in the same fresh folder. They create deskbill and use a temporary R library.

| Page | File | Topic |
|---:|---|---|
| 281 | `Project01.R` | One function in a small package |
| 282 | `Project02.R` | What another session can import |
