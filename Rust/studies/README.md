# Rust | Studies

[Book folder](../README.md) · [Worked solutions](../solutions.md)

The first file in each row is the program printed with the exercises. The second shows the revision on the solution page. The last reproduces the error discussed below it. Compare each repair with the original.

## Chapter 1

**Bindings, types and arithmetic**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 1.1 | 19–20 | let bindings and println! formatting | [Study01.rs](first/Study01.rs) | [Revision](change/Study01.rs) | [Line 3](../repairs/Study01.rs.txt) |
| 1.2 | 21–22 | Mutable bindings and compound assignment | [Study02.rs](first/Study02.rs) | [Revision](change/Study02.rs) | [Line 2](../repairs/Study02.rs.txt) |
| 1.3 | 23–24 | Variable shadowing with let | [Study03.rs](first/Study03.rs) | [Revision](change/Study03.rs) | [Line 4](../repairs/Study03.rs.txt) |
| 1.4 | 25–26 | Typed constants and literal suffixes | [Study04.rs](first/Study04.rs) | [Revision](change/Study04.rs) | [Line 2](../repairs/Study04.rs.txt) |
| 1.5 | 27–28 | Integer division and casts to f64 | [Study05.rs](first/Study05.rs) | [Revision](change/Study05.rs) | [Line 4](../repairs/Study05.rs.txt) |
| 1.6 | 29–30 | Quotients and remainders with / and % | [Study06.rs](first/Study06.rs) | [Revision](change/Study06.rs) | [Line 3](../repairs/Study06.rs.txt) |
| 1.7 | 31–32 | Overflow detection with checked_add | [Study07.rs](first/Study07.rs) | [Revision](change/Study07.rs) | [Line 4](../repairs/Study07.rs.txt) |
| 1.8 | 33–34 | Saturating and wrapping arithmetic | [Study08.rs](first/Study08.rs) | [Revision](change/Study08.rs) | [Line 3](../repairs/Study08.rs.txt) |
| 1.9 | 35–36 | Precision in format strings | [Study09.rs](first/Study09.rs) | [Revision](change/Study09.rs) | [Line 3](../repairs/Study09.rs.txt) |
| 1.10 | 37–38 | UTF-8 byte and character counts | [Study10.rs](first/Study10.rs) | [Revision](change/Study10.rs) | [Line 4](../repairs/Study10.rs.txt) |

## Chapter 2

**Control flow and pattern matching**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 2.1 | 42–43 | if and else as expressions | [Study11.rs](first/Study11.rs) | [Revision](change/Study11.rs) | [Line 3](../repairs/Study11.rs.txt) |
| 2.2 | 44–45 | Branch priority in else if chains | [Study12.rs](first/Study12.rs) | [Revision](change/Study12.rs) | [Line 10](../repairs/Study12.rs.txt) |
| 2.3 | 46–47 | Short-circuit evaluation of && | [Study13.rs](first/Study13.rs) | [Revision](change/Study13.rs) | [Line 3](../repairs/Study13.rs.txt) |
| 2.4 | 48–49 | Inclusive range patterns in match | [Study14.rs](first/Study14.rs) | [Revision](change/Study14.rs) | [Line 7](../repairs/Study14.rs.txt) |
| 2.5 | 50–51 | Variable bindings and match guards | [Study15.rs](first/Study15.rs) | [Revision](change/Study15.rs) | [Line 5](../repairs/Study15.rs.txt) |
| 2.6 | 52–53 | Tuple patterns and wildcards | [Study16.rs](first/Study16.rs) | [Revision](change/Study16.rs) | [Line 4](../repairs/Study16.rs.txt) |
| 2.7 | 54–55 | Return values from loop and break | [Study17.rs](first/Study17.rs) | [Revision](change/Study17.rs) | [Line 2](../repairs/Study17.rs.txt) |
| 2.8 | 56–57 | Exclusive and inclusive for ranges | [Study18.rs](first/Study18.rs) | [Revision](change/Study18.rs) | [Line 3](../repairs/Study18.rs.txt) |
| 2.9 | 58–59 | while let, continue and break | [Study19.rs](first/Study19.rs) | [Revision](change/Study19.rs) | [Line 2](../repairs/Study19.rs.txt) |
| 2.10 | 60–61 | Labels on nested loops | [Study20.rs](first/Study20.rs) | [Revision](change/Study20.rs) | [Line 7](../repairs/Study20.rs.txt) |

## Chapter 3

**Ownership, borrowing and slices**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 3.1 | 65–66 | Integer assignments and the Copy trait | [Study21.rs](first/Study21.rs) | [Revision](change/Study21.rs) | [Line 2](../repairs/Study21.rs.txt) |
| 3.2 | 67–68 | String ownership, moves and clone | [Study22.rs](first/Study22.rs) | [Revision](change/Study22.rs) | [Line 8](../repairs/Study22.rs.txt) |
| 3.3 | 69–70 | Shared string slices with &str | [Study23.rs](first/Study23.rs) | [Revision](change/Study23.rs) | [Line 6](../repairs/Study23.rs.txt) |
| 3.4 | 71–72 | Mutable references and dereferencing | [Study24.rs](first/Study24.rs) | [Revision](change/Study24.rs) | [Line 6](../repairs/Study24.rs.txt) |
| 3.5 | 73–74 | Array slices and range bounds | [Study25.rs](first/Study25.rs) | [Revision](change/Study25.rs) | [Line 3](../repairs/Study25.rs.txt) |
| 3.6 | 75–76 | Disjoint borrows with split_at_mut | [Study26.rs](first/Study26.rs) | [Revision](change/Study26.rs) | [Line 3](../repairs/Study26.rs.txt) |
| 3.7 | 77–78 | Slice access with get and copied | [Study27.rs](first/Study27.rs) | [Revision](change/Study27.rs) | [Line 4](../repairs/Study27.rs.txt) |
| 3.8 | 79–80 | Lifetime parameters on references | [Study28.rs](first/Study28.rs) | [Revision](change/Study28.rs) | [Line 1](../repairs/Study28.rs.txt) |
| 3.9 | 81–82 | Mutable reference reborrows | [Study29.rs](first/Study29.rs) | [Revision](change/Study29.rs) | [Line 4](../repairs/Study29.rs.txt) |
| 3.10 | 83–84 | Owned slice copies with to_vec | [Study30.rs](first/Study30.rs) | [Revision](change/Study30.rs) | [Line 4](../repairs/Study30.rs.txt) |

## Chapter 4

**Structs, enums and error handling**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 4.1 | 88–89 | Struct fields and initializer shorthand | [Study31.rs](first/Study31.rs) | [Revision](change/Study31.rs) | [Line 5](../repairs/Study31.rs.txt) |
| 4.2 | 90–91 | Struct update syntax with .. | [Study32.rs](first/Study32.rs) | [Revision](change/Study32.rs) | [Line 4](../repairs/Study32.rs.txt) |
| 4.3 | 92–93 | Tuple structs and the newtype pattern | [Study33.rs](first/Study33.rs) | [Revision](change/Study33.rs) | [Line 7](../repairs/Study33.rs.txt) |
| 4.4 | 94–95 | impl blocks, Self and &self | [Study34.rs](first/Study34.rs) | [Revision](change/Study34.rs) | [Line 6](../repairs/Study34.rs.txt) |
| 4.5 | 96–97 | Methods that take ownership of self | [Study35.rs](first/Study35.rs) | [Revision](change/Study35.rs) | [Line 11](../repairs/Study35.rs.txt) |
| 4.6 | 98–99 | Enum variants and match patterns | [Study36.rs](first/Study36.rs) | [Revision](change/Study36.rs) | [Line 6](../repairs/Study36.rs.txt) |
| 4.7 | 100–101 | Option, map and unwrap_or | [Study37.rs](first/Study37.rs) | [Revision](change/Study37.rs) | [Line 4](../repairs/Study37.rs.txt) |
| 4.8 | 102–103 | Early returns with let-else | [Study38.rs](first/Study38.rs) | [Revision](change/Study38.rs) | [Line 3](../repairs/Study38.rs.txt) |
| 4.9 | 104–105 | Result and the ? operator | [Study39.rs](first/Study39.rs) | [Revision](change/Study39.rs) | [Line 3](../repairs/Study39.rs.txt) |
| 4.10 | 106–107 | Error conversion with map_err | [Study40.rs](first/Study40.rs) | [Revision](change/Study40.rs) | [Line 7](../repairs/Study40.rs.txt) |

## Chapter 5

**Collections and string methods**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 5.1 | 111–112 | Vec capacity and initialization | [Study41.rs](first/Study41.rs) | [Revision](change/Study41.rs) | [Line 2](../repairs/Study41.rs.txt) |
| 5.2 | 113–114 | Vec methods remove and swap_remove | [Study42.rs](first/Study42.rs) | [Revision](change/Study42.rs) | [Line 3](../repairs/Study42.rs.txt) |
| 5.3 | 115–116 | In-place filtering with Vec::retain | [Study43.rs](first/Study43.rs) | [Revision](change/Study43.rs) | [Line 2](../repairs/Study43.rs.txt) |
| 5.4 | 117–118 | VecDeque insertion and removal | [Study44.rs](first/Study44.rs) | [Revision](change/Study44.rs) | [Line 4](../repairs/Study44.rs.txt) |
| 5.5 | 119–120 | HashMap entries and or_insert | [Study45.rs](first/Study45.rs) | [Revision](change/Study45.rs) | [Line 5](../repairs/Study45.rs.txt) |
| 5.6 | 121–122 | BTreeMap range queries with next | [Study46.rs](first/Study46.rs) | [Revision](change/Study46.rs) | [Line 4](../repairs/Study46.rs.txt) |
| 5.7 | 123–124 | Duplicate detection with HashSet::insert | [Study47.rs](first/Study47.rs) | [Revision](change/Study47.rs) | [Line 6](../repairs/Study47.rs.txt) |
| 5.8 | 125–126 | BinaryHeap ordering with Reverse | [Study48.rs](first/Study48.rs) | [Revision](change/Study48.rs) | [Line 4](../repairs/Study48.rs.txt) |
| 5.9 | 127–128 | split_once and rsplit_once | [Study49.rs](first/Study49.rs) | [Revision](change/Study49.rs) | [Line 3](../repairs/Study49.rs.txt) |
| 5.10 | 129–130 | Suffix matching with strip_suffix | [Study50.rs](first/Study50.rs) | [Revision](change/Study50.rs) | [Line 3](../repairs/Study50.rs.txt) |

## Chapter 6

**Iterators and closures**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 6.1 | 134–135 | Ownership in iter and into_iter | [Study51.rs](first/Study51.rs) | [Revision](change/Study51.rs) | [Line 3](../repairs/Study51.rs.txt) |
| 6.2 | 136–137 | Iterator order in enumerate and filter | [Study52.rs](first/Study52.rs) | [Revision](change/Study52.rs) | [Line 3](../repairs/Study52.rs.txt) |
| 6.3 | 138–139 | Iterator pairing with zip and map | [Study53.rs](first/Study53.rs) | [Revision](change/Study53.rs) | [Line 4](../repairs/Study53.rs.txt) |
| 6.4 | 140–141 | Slice methods windows and chunks_exact | [Study54.rs](first/Study54.rs) | [Revision](change/Study54.rs) | [Line 5](../repairs/Study54.rs.txt) |
| 6.5 | 142–143 | Fallible parsing with filter_map | [Study55.rs](first/Study55.rs) | [Revision](change/Study55.rs) | [Line 4](../repairs/Study55.rs.txt) |
| 6.6 | 144–145 | Iterator collection into Result | [Study56.rs](first/Study56.rs) | [Revision](change/Study56.rs) | [Line 5](../repairs/Study56.rs.txt) |
| 6.7 | 146–147 | Tuple accumulators in fold | [Study57.rs](first/Study57.rs) | [Revision](change/Study57.rs) | [Line 4](../repairs/Study57.rs.txt) |
| 6.8 | 148–149 | Mutable iterator state in scan | [Study58.rs](first/Study58.rs) | [Revision](change/Study58.rs) | [Line 6](../repairs/Study58.rs.txt) |
| 6.9 | 150–151 | Iterator direction with rev and take | [Study59.rs](first/Study59.rs) | [Revision](change/Study59.rs) | [Line 3](../repairs/Study59.rs.txt) |
| 6.10 | 152–153 | Closure capture with move and impl Fn | [Study60.rs](first/Study60.rs) | [Revision](change/Study60.rs) | [Line 2](../repairs/Study60.rs.txt) |

## Chapter 7

**Generics, traits and macros**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 7.1 | 157–158 | Generic type bounds with Ord | [Study61.rs](first/Study61.rs) | [Revision](change/Study61.rs) | [Line 1](../repairs/Study61.rs.txt) |
| 7.2 | 159–160 | where clauses and Sub bounds | [Study62.rs](first/Study62.rs) | [Revision](change/Study62.rs) | [Line 3](../repairs/Study62.rs.txt) |
| 7.3 | 161–162 | Const generics for array lengths | [Study63.rs](first/Study63.rs) | [Revision](change/Study63.rs) | [Line 6](../repairs/Study63.rs.txt) |
| 7.4 | 163–164 | Default methods in traits | [Study64.rs](first/Study64.rs) | [Revision](change/Study64.rs) | [Line 9](../repairs/Study64.rs.txt) |
| 7.5 | 165–166 | Trait objects and dynamic dispatch | [Study65.rs](first/Study65.rs) | [Revision](change/Study65.rs) | [Line 9](../repairs/Study65.rs.txt) |
| 7.6 | 167–168 | From implementations and Into | [Study66.rs](first/Study66.rs) | [Revision](change/Study66.rs) | [Line 9](../repairs/Study66.rs.txt) |
| 7.7 | 169–170 | Operator overloading with Add | [Study67.rs](first/Study67.rs) | [Revision](change/Study67.rs) | [Line 4](../repairs/Study67.rs.txt) |
| 7.8 | 171–172 | Module paths and pub visibility | [Study68.rs](first/Study68.rs) | [Revision](change/Study68.rs) | [Line 11](../repairs/Study68.rs.txt) |
| 7.9 | 173–174 | Blanket implementations with Display | [Study69.rs](first/Study69.rs) | [Revision](change/Study69.rs) | [Line 3](../repairs/Study69.rs.txt) |
| 7.10 | 175–176 | Expression matching in macro_rules! | [Study70.rs](first/Study70.rs) | [Revision](change/Study70.rs) | [Line 2](../repairs/Study70.rs.txt) |

## Chapter 8

**I/O, threads and checked integers**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 8.1 | 180–181 | Buffered I/O with Cursor and BufRead | [Study71.rs](first/Study71.rs) | [Revision](change/Study71.rs) | [Line 1](../repairs/Study71.rs.txt) |
| 8.2 | 182–183 | Byte buffers and the write! macro | [Study72.rs](first/Study72.rs) | [Revision](change/Study72.rs) | [Line 5](../repairs/Study72.rs.txt) |
| 8.3 | 184–185 | Duration units and conversions | [Study73.rs](first/Study73.rs) | [Revision](change/Study73.rs) | [Line 3](../repairs/Study73.rs.txt) |
| 8.4 | 186–187 | Thread ownership with spawn and join | [Study74.rs](first/Study74.rs) | [Revision](change/Study74.rs) | [Line 8](../repairs/Study74.rs.txt) |
| 8.5 | 188–189 | Scoped threads and borrowed slices | [Study75.rs](first/Study75.rs) | [Revision](change/Study75.rs) | [Line 4](../repairs/Study75.rs.txt) |
| 8.6 | 190–191 | Bounded and unbounded mpsc channels | [Study76.rs](first/Study76.rs) | [Revision](change/Study76.rs) | [Line 9](../repairs/Study76.rs.txt) |
| 8.7 | 192–193 | Shared mutable state with Arc and Mutex | [Study77.rs](first/Study77.rs) | [Revision](change/Study77.rs) | [Line 9](../repairs/Study77.rs.txt) |
| 8.8 | 194–195 | AtomicUsize and relaxed ordering | [Study78.rs](first/Study78.rs) | [Revision](change/Study78.rs) | [Line 5](../repairs/Study78.rs.txt) |
| 8.9 | 196–197 | Checked integer conversion with TryFrom | [Study79.rs](first/Study79.rs) | [Revision](change/Study79.rs) | [Line 3](../repairs/Study79.rs.txt) |
| 8.10 | 198–199 | Overflow checks with try_fold | [Study80.rs](first/Study80.rs) | [Revision](change/Study80.rs) | [Line 4](../repairs/Study80.rs.txt) |
