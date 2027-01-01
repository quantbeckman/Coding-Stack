# Coding Stack

Practice files for the eight books in *Syntax for Quants* by Quant Beckman.

## Working with the examples

[Download all eight folders](https://github.com/quantbeckman/Coding-Stack/archive/refs/heads/main.zip) or open the folder for your book. Each README lists the programs in reading order with the matching page numbers. Paths printed in the book start inside that folder.

| Book | Main use | Section index | Worked solutions |
| --- | --- | --- | --- |
| [Python](Python/) | Prototyping | [80 studies](Python/studies/README.md) | [201 questions](Python/solutions.md) |
| [C++](CPP/) | Low-latency execution | [80 studies](CPP/studies/README.md) | [194 questions](CPP/solutions.md) |
| [Rust](Rust/) | Low-latency data processing | [80 studies](Rust/studies/README.md) | [198 questions](Rust/solutions.md) |
| [SQL](SQL/) | Databases | [80 studies](SQL/studies/README.md) | [197 questions](SQL/solutions.md) |
| [Java](Java/) | Trading services | [80 studies](Java/studies/README.md) | [195 questions](Java/solutions.md) |
| [Bash](Bash/) | Automation | [80 studies](Bash/studies/README.md) | [200 questions](Bash/solutions.md) |
| [R](R/) | Statistical analysis | [80 studies](R/studies/README.md) | [193 questions](R/solutions.md) |
| [FIX & QuickFIX](FIX_QuickFIX/) | Broker messaging | [80 studies](FIX_QuickFIX/studies/README.md) | [191 questions](FIX_QuickFIX/solutions.md) |

Work in a fresh copy. Each original program has a revised version and a diagnostic exercise with one deliberate error. Follow the filenames in the study index to compare all three.

## FIX session lab

The [local broker lab](FIX_QuickFIX/broker/README.md) uses Python to send requests through QuickFIX/C++ to a simulator on the same computer. It requires no broker account.

## Licenses

* **Original code** is available under the [MIT License](LICENSE), including code snippets in worked solutions.
* **Teaching text** is available for [personal study](LICENSE-TEXT.md). This covers the questions, explanations and written discussion of solutions.

Third-party materials remain subject to their own terms.

The two copies of `FIX44.xml` come from [QuickFIX 1.15.1](https://github.com/quickfix/quickfix/blob/v1.15.1/spec/FIX44.xml). They retain the QuickFIX Software License, Version 1.0. See the [examples notice](FIX_QuickFIX/examples/QUICKFIX-NOTICE.txt) and the [broker notice](FIX_QuickFIX/broker/QUICKFIX-NOTICE.txt).

This product includes software developed by quickfixengine.org (http://www.quickfixengine.org/).
