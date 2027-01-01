# Coding Stack

Practice files for *Syntax for Quants* by Quant Beckman.

Choose your book. Open the notebook to work through one section at a time, or follow the filename above the code in the book. The scripts are in the folder for your language.

| Book | Folder | Notebook | First script |
|---|---|---|---|
| Python | `Python` | `00_Python.ipynb` | `Study01.py` |
| C++ | `CPP` | `00_CPP.ipynb` | `Study01.cpp` |
| Rust | `Rust` | `00_Rust.ipynb` | `Study01.rs` |
| SQL | `SQL` | `00_SQL.ipynb` | `Study01.sql` |
| Java | `Java` | `00_Java.ipynb` | `Study01.java` |
| Bash | `Bash` | `00_Bash.ipynb` | `Study01.sh` |
| R | `R` | `00_R.ipynb` | `Study01.R` |
| FIX & QuickFIX | `FIX_QuickFIX` | `00_FIX.ipynb` | `Study01.py` |

## Expanded edition

Use the page count on the last page to choose the right files. The [earlier edition](https://github.com/quantbeckman/Coding-Stack/tree/882e5159185f8bc075ba04d05b40d66c2699ad5f) retains the original notebooks. The page numbers below refer to the 6 × 9 inch expanded books. Each language folder has a table of exercises, pages, scripts and solutions.

| Book | Pages | New chapter | Starts on | New exercises |
|---|---:|---|---:|---:|
| [Python](Python/README.md) | 350 | 10. Research on a trading calendar | 241 | 22 |
| [C++](CPP/README.md) | 350 | 10. Orders, memory and execution | 234 | 23 |
| [Rust](Rust/README.md) | 350 | 10. Prices across ownership boundaries | 238 | 22 |
| [SQL](SQL/README.md) | 320 | 10. Market data as of a decision | 238 | 16 |
| [Java](Java/README.md) | 330 | 10. Trade processing on the JVM | 238 | 19 |
| [Bash](Bash/README.md) | 280 | 10. The daily delivery | 235 | 6 |
| [R](R/README.md) | 300 | 10. Returns on a shared calendar | 235 | 11 |
| [FIX & QuickFIX](FIX_QuickFIX/README.md) | 350 | 11. Recovery and reconciliation | 255 | 18 |

Keep the folder named `Practice` beside each notebook. Run the new chapter setup cell before the first Lab. Change a line in a Lab cell, predict the output and compare the result with the Answer cell. The notebook runs a temporary copy. Its output check applies to the saved version, leaving room to try different inputs.

## Practice

Extract the files before running them. Open the notebook with a Python 3 kernel in Jupyter. The opening note gives the tools for your language. Run the example, try the two exercises, then compare your answers with the solution page in the book.

Chapter 9 uses the named scripts in each folder. The Java package is in `Java/desk`. The FIX book uses `FIX_QuickFIX/session` for the in-memory session and `FIX_QuickFIX/broker` for the simulated broker.

## Repeat the checks

Use the software listed in each book folder. From the repository root, `python3 check_practice.py Python` checks the Python labs, solutions and project scripts. Substitute another folder name to check one book, or omit it to check all eight. Each test runs in a temporary working directory. Expected output appears in `Practice/expected.json`. The FIX project builds a local simulator and the R package example installs into a temporary library. The optional DuckDB and PostgreSQL checks have separate instructions in [SQL/Engines](SQL/Engines/README.md).

## Licenses

The MIT License covers the original code. The personal study terms cover the text, notebook questions and written explanations. Third-party files retain their own terms.
