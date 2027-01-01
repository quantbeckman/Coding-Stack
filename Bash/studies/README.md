# Bash | Studies

[Book folder](../README.md) · [Worked solutions](../solutions.md)

The first file in each row is the program printed with the exercises. The second shows the revision on the solution page. The last reproduces the error discussed below it. Compare each repair with the original.

## Chapter 1

**Commands, words and quotes**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 1.1 | 19–20 | Command arguments and printf | [Study01.sh](first/Study01.sh) | [Revision](change/Study01.sh) | [Line 1](../repairs/Study01.sh.txt) |
| 1.2 | 21–22 | Variable assignment and quote types | [Study02.sh](first/Study02.sh) | [Revision](change/Study02.sh) | [Line 1](../repairs/Study02.sh.txt) |
| 1.3 | 23–24 | Braces around parameter names | [Study03.sh](first/Study03.sh) | [Revision](change/Study03.sh) | [Line 3](../repairs/Study03.sh.txt) |
| 1.4 | 25–26 | Comments and word boundaries | [Study04.sh](first/Study04.sh) | [Revision](change/Study04.sh) | [Line 1](../repairs/Study04.sh.txt) |
| 1.5 | 27–28 | Escaped spaces in unquoted words | [Study05.sh](first/Study05.sh) | [Revision](change/Study05.sh) | [Line 1](../repairs/Study05.sh.txt) |
| 1.6 | 29–30 | Backslash and line continuation | [Study06.sh](first/Study06.sh) | [Revision](change/Study06.sh) | [Line 1](../repairs/Study06.sh.txt) |
| 1.7 | 31–32 | ANSI-C quoting and tab escapes | [Study07.sh](first/Study07.sh) | [Revision](change/Study07.sh) | [Line 1](../repairs/Study07.sh.txt) |
| 1.8 | 33–34 | Format specifiers and width in printf | [Study08.sh](first/Study08.sh) | [Revision](change/Study08.sh) | [Line 2](../repairs/Study08.sh.txt) |
| 1.9 | 35–36 | Format reuse and missing arguments | [Study09.sh](first/Study09.sh) | [Revision](change/Study09.sh) | [Line 1](../repairs/Study09.sh.txt) |
| 1.10 | 37–38 | Variable output with printf -v | [Study10.sh](first/Study10.sh) | [Revision](change/Study10.sh) | [Line 2](../repairs/Study10.sh.txt) |

## Chapter 2

**Parameter expansion**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 2.1 | 42–43 | Unset and empty parameter defaults | [Study11.sh](first/Study11.sh) | [Revision](change/Study11.sh) | [Line 2](../repairs/Study11.sh.txt) |
| 2.2 | 44–45 | Default assignment with := | [Study12.sh](first/Study12.sh) | [Revision](change/Study12.sh) | [Line 2](../repairs/Study12.sh.txt) |
| 2.3 | 46–47 | Alternate values with :+ | [Study13.sh](first/Study13.sh) | [Revision](change/Study13.sh) | [Line 2](../repairs/Study13.sh.txt) |
| 2.4 | 48–49 | Substring offsets and lengths | [Study14.sh](first/Study14.sh) | [Revision](change/Study14.sh) | [Line 2](../repairs/Study14.sh.txt) |
| 2.5 | 50–51 | Negative offsets in substrings | [Study15.sh](first/Study15.sh) | [Revision](change/Study15.sh) | [Line 2](../repairs/Study15.sh.txt) |
| 2.6 | 52–53 | Prefix removal with # and ## | [Study16.sh](first/Study16.sh) | [Revision](change/Study16.sh) | [Line 2](../repairs/Study16.sh.txt) |
| 2.7 | 54–55 | Suffix removal with % and %% | [Study17.sh](first/Study17.sh) | [Revision](change/Study17.sh) | [Line 2](../repairs/Study17.sh.txt) |
| 2.8 | 56–57 | Single and global substitution | [Study18.sh](first/Study18.sh) | [Revision](change/Study18.sh) | [Line 2](../repairs/Study18.sh.txt) |
| 2.9 | 58–59 | Uppercase conversion with ^ and ^^ | [Study19.sh](first/Study19.sh) | [Revision](change/Study19.sh) | [Line 3](../repairs/Study19.sh.txt) |
| 2.10 | 60–61 | Indirect expansion with ${!name} | [Study20.sh](first/Study20.sh) | [Revision](change/Study20.sh) | [Line 3](../repairs/Study20.sh.txt) |

## Chapter 3

**Integer arithmetic and arrays**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 3.1 | 65–66 | Arithmetic expansion and precedence | [Study21.sh](first/Study21.sh) | [Revision](change/Study21.sh) | [Line 4](../repairs/Study21.sh.txt) |
| 3.2 | 67–68 | Signed division and remainder | [Study22.sh](first/Study22.sh) | [Revision](change/Study22.sh) | [Line 2](../repairs/Study22.sh.txt) |
| 3.3 | 69–70 | Octal literals and the 10# prefix | [Study23.sh](first/Study23.sh) | [Revision](change/Study23.sh) | [Line 1](../repairs/Study23.sh.txt) |
| 3.4 | 71–72 | Prefix and postfix increment | [Study24.sh](first/Study24.sh) | [Revision](change/Study24.sh) | [Line 2](../repairs/Study24.sh.txt) |
| 3.5 | 73–74 | Exit status of arithmetic commands | [Study25.sh](first/Study25.sh) | [Revision](change/Study25.sh) | [Line 2](../repairs/Study25.sh.txt) |
| 3.6 | 75–76 | Indexed arrays and element counts | [Study26.sh](first/Study26.sh) | [Revision](change/Study26.sh) | [Line 3](../repairs/Study26.sh.txt) |
| 3.7 | 77–78 | Sparse indices, unset and append | [Study27.sh](first/Study27.sh) | [Revision](change/Study27.sh) | [Line 3](../repairs/Study27.sh.txt) |
| 3.8 | 79–80 | Array expansion with @ and * | [Study28.sh](first/Study28.sh) | [Revision](change/Study28.sh) | [Line 3](../repairs/Study28.sh.txt) |
| 3.9 | 81–82 | Associative arrays with declare -A | [Study29.sh](first/Study29.sh) | [Revision](change/Study29.sh) | [Line 3](../repairs/Study29.sh.txt) |
| 3.10 | 83–84 | Line input with mapfile -t | [Study30.sh](first/Study30.sh) | [Revision](change/Study30.sh) | [Line 1](../repairs/Study30.sh.txt) |

## Chapter 4

**Conditionals and pattern matching**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 4.1 | 88–89 | String and integer comparisons | [Study31.sh](first/Study31.sh) | [Revision](change/Study31.sh) | [Line 4](../repairs/Study31.sh.txt) |
| 4.2 | 90–91 | Nonempty string tests with -n | [Study32.sh](first/Study32.sh) | [Revision](change/Study32.sh) | [Line 2](../repairs/Study32.sh.txt) |
| 4.3 | 92–93 | Quoted patterns in [[ ... ]] | [Study33.sh](first/Study33.sh) | [Revision](change/Study33.sh) | [Line 2](../repairs/Study33.sh.txt) |
| 4.4 | 94–95 | Regex anchors and the =~ operator | [Study34.sh](first/Study34.sh) | [Revision](change/Study34.sh) | [Line 3](../repairs/Study34.sh.txt) |
| 4.5 | 96–97 | Capture groups in BASH_REMATCH | [Study35.sh](first/Study35.sh) | [Revision](change/Study35.sh) | [Line 4](../repairs/Study35.sh.txt) |
| 4.6 | 98–99 | Compound conditions with && and \|\| | [Study36.sh](first/Study36.sh) | [Revision](change/Study36.sh) | [Line 3](../repairs/Study36.sh.txt) |
| 4.7 | 100–101 | Branch order in if and elif | [Study37.sh](first/Study37.sh) | [Revision](change/Study37.sh) | [Line 2](../repairs/Study37.sh.txt) |
| 4.8 | 102–103 | Pattern alternatives in case | [Study38.sh](first/Study38.sh) | [Revision](change/Study38.sh) | [Line 6](../repairs/Study38.sh.txt) |
| 4.9 | 104–105 | Fallthrough and retesting in case | [Study39.sh](first/Study39.sh) | [Revision](change/Study39.sh) | [Line 2](../repairs/Study39.sh.txt) |
| 4.10 | 106–107 | Status negation with ! | [Study40.sh](first/Study40.sh) | [Revision](change/Study40.sh) | [Line 2](../repairs/Study40.sh.txt) |

## Chapter 5

**Loops, functions and arguments**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 5.1 | 111–112 | Brace sequences and step sizes | [Study41.sh](first/Study41.sh) | [Revision](change/Study41.sh) | [Line 1](../repairs/Study41.sh.txt) |
| 5.2 | 113–114 | Arithmetic for loops | [Study42.sh](first/Study42.sh) | [Revision](change/Study42.sh) | [Line 2](../repairs/Study42.sh.txt) |
| 5.3 | 115–116 | Loop conditions with until | [Study43.sh](first/Study43.sh) | [Revision](change/Study43.sh) | [Line 2](../repairs/Study43.sh.txt) |
| 5.4 | 117–118 | Selective iteration with continue | [Study44.sh](first/Study44.sh) | [Revision](change/Study44.sh) | [Line 3](../repairs/Study44.sh.txt) |
| 5.5 | 119–120 | Nested loops and break counts | [Study45.sh](first/Study45.sh) | [Revision](change/Study45.sh) | [Line 4](../repairs/Study45.sh.txt) |
| 5.6 | 121–122 | Positional parameters and shift | [Study46.sh](first/Study46.sh) | [Revision](change/Study46.sh) | [Line 2](../repairs/Study46.sh.txt) |
| 5.7 | 123–124 | Function calls and argument scope | [Study47.sh](first/Study47.sh) | [Revision](change/Study47.sh) | [Line 2](../repairs/Study47.sh.txt) |
| 5.8 | 125–126 | Dynamic scope with local | [Study48.sh](first/Study48.sh) | [Revision](change/Study48.sh) | [Line 4](../repairs/Study48.sh.txt) |
| 5.9 | 127–128 | Function output and return status | [Study49.sh](first/Study49.sh) | [Revision](change/Study49.sh) | [Line 3](../repairs/Study49.sh.txt) |
| 5.10 | 129–130 | Option parsing with getopts | [Study50.sh](first/Study50.sh) | [Revision](change/Study50.sh) | [Line 3](../repairs/Study50.sh.txt) |

## Chapter 6

**Redirections and pipelines**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 6.1 | 134–135 | Truncation and append redirection | [Study51.sh](first/Study51.sh) | [Revision](change/Study51.sh) | [Line 1](../repairs/Study51.sh.txt) |
| 6.2 | 136–137 | Redirection of stdout and stderr | [Study52.sh](first/Study52.sh) | [Revision](change/Study52.sh) | [Line 4](../repairs/Study52.sh.txt) |
| 6.3 | 138–139 | Descriptor order and 2>&1 | [Study53.sh](first/Study53.sh) | [Revision](change/Study53.sh) | [Line 2](../repairs/Study53.sh.txt) |
| 6.4 | 140–141 | Here-strings and read -r | [Study54.sh](first/Study54.sh) | [Revision](change/Study54.sh) | [Line 1](../repairs/Study54.sh.txt) |
| 6.5 | 142–143 | Field splitting with IFS and read | [Study55.sh](first/Study55.sh) | [Revision](change/Study55.sh) | [Line 1](../repairs/Study55.sh.txt) |
| 6.6 | 144–145 | Here-document delimiter quoting | [Study56.sh](first/Study56.sh) | [Revision](change/Study56.sh) | [Line 2](../repairs/Study56.sh.txt) |
| 6.7 | 146–147 | Command substitution and newlines | [Study57.sh](first/Study57.sh) | [Revision](change/Study57.sh) | [Line 1](../repairs/Study57.sh.txt) |
| 6.8 | 148–149 | Individual exit codes in PIPESTATUS | [Study58.sh](first/Study58.sh) | [Revision](change/Study58.sh) | [Line 2](../repairs/Study58.sh.txt) |
| 6.9 | 150–151 | Pipeline status with pipefail | [Study59.sh](first/Study59.sh) | [Revision](change/Study59.sh) | [Line 1](../repairs/Study59.sh.txt) |
| 6.10 | 152–153 | Process substitution and loop scope | [Study60.sh](first/Study60.sh) | [Revision](change/Study60.sh) | [Line 1](../repairs/Study60.sh.txt) |

## Chapter 7

**Pathnames and text utilities**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 7.1 | 157–158 | File tests with -f and -s | [Study61.sh](first/Study61.sh) | [Revision](change/Study61.sh) | [Line 2](../repairs/Study61.sh.txt) |
| 7.2 | 159–160 | Unmatched patterns and nullglob | [Study62.sh](first/Study62.sh) | [Revision](change/Study62.sh) | [Line 2](../repairs/Study62.sh.txt) |
| 7.3 | 161–162 | Hidden files and dotglob | [Study63.sh](first/Study63.sh) | [Revision](change/Study63.sh) | [Line 4](../repairs/Study63.sh.txt) |
| 7.4 | 163–164 | NUL delimiters with find -print0 | [Study64.sh](first/Study64.sh) | [Revision](change/Study64.sh) | [Line 6](../repairs/Study64.sh.txt) |
| 7.5 | 165–166 | Field selection with cut -f | [Study65.sh](first/Study65.sh) | [Revision](change/Study65.sh) | [Line 2](../repairs/Study65.sh.txt) |
| 7.6 | 167–168 | Numeric sort keys with sort -k | [Study66.sh](first/Study66.sh) | [Revision](change/Study66.sh) | [Line 2](../repairs/Study66.sh.txt) |
| 7.7 | 169–170 | Adjacent line counts with uniq -c | [Study67.sh](first/Study67.sh) | [Revision](change/Study67.sh) | [Line 2](../repairs/Study67.sh.txt) |
| 7.8 | 171–172 | Substitution flags in sed | [Study68.sh](first/Study68.sh) | [Revision](change/Study68.sh) | [Line 1](../repairs/Study68.sh.txt) |
| 7.9 | 173–174 | Field predicates and sums in awk | [Study69.sh](first/Study69.sh) | [Revision](change/Study69.sh) | [Line 2](../repairs/Study69.sh.txt) |
| 7.10 | 175–176 | Literal text and regexes in grep | [Study70.sh](first/Study70.sh) | [Revision](change/Study70.sh) | [Line 1](../repairs/Study70.sh.txt) |

## Chapter 8

**Shell processes and exit status**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 8.1 | 180–181 | Brace groups and subshells | [Study71.sh](first/Study71.sh) | [Revision](change/Study71.sh) | [Line 2](../repairs/Study71.sh.txt) |
| 8.2 | 182–183 | Child environments and export | [Study72.sh](first/Study72.sh) | [Revision](change/Study72.sh) | [Line 2](../repairs/Study72.sh.txt) |
| 8.3 | 184–185 | Single-command variable overrides | [Study73.sh](first/Study73.sh) | [Revision](change/Study73.sh) | [Line 2](../repairs/Study73.sh.txt) |
| 8.4 | 186–187 | Script execution with source | [Study74.sh](first/Study74.sh) | [Revision](change/Study74.sh) | [Line 3](../repairs/Study74.sh.txt) |
| 8.5 | 188–189 | Background jobs, $! and wait | [Study75.sh](first/Study75.sh) | [Revision](change/Study75.sh) | [Line 5](../repairs/Study75.sh.txt) |
| 8.6 | 190–191 | Expansion time in EXIT traps | [Study76.sh](first/Study76.sh) | [Revision](change/Study76.sh) | [Line 2](../repairs/Study76.sh.txt) |
| 8.7 | 192–193 | File descriptors with exec | [Study77.sh](first/Study77.sh) | [Revision](change/Study77.sh) | [Line 1](../repairs/Study77.sh.txt) |
| 8.8 | 194–195 | AND and OR command lists | [Study78.sh](first/Study78.sh) | [Revision](change/Study78.sh) | [Line 2](../repairs/Study78.sh.txt) |
| 8.9 | 196–197 | Conditional exceptions to errexit | [Study79.sh](first/Study79.sh) | [Revision](change/Study79.sh) | [Line 1](../repairs/Study79.sh.txt) |
| 8.10 | 198–199 | Conditional file replacement with mv | [Study80.sh](first/Study80.sh) | [Revision](change/Study80.sh) | [Line 3](../repairs/Study80.sh.txt) |
