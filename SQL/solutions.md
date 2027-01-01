# SQL | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 197 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

* [Chapter 1](#chapter-1)
* [Chapter 2](#chapter-2)
* [Chapter 3](#chapter-3)
* [Chapter 4](#chapter-4)
* [Chapter 5](#chapter-5)
* [Chapter 6](#chapter-6)
* [Chapter 7](#chapter-7)
* [Chapter 8](#chapter-8)
* [Workshop solutions](#workshop-solutions)

## Chapter 1

**Literals, expressions and types**

### 1.1  SELECT expressions and AS aliases

Pages 19 and 20  ·  [Original program](studies/first/Study01.sql)  ·  [Revised program](studies/change/Study01.sql)

**1.** Change both occurrences of `25` to `30`. Check which columns move.

```sql
SELECT
  'ALFA' AS symbol,
  30 AS shares,
  40 AS price,
  30 * 40 AS cost;
```

**Revised output**

```text
ALFA|30|40|1200
```

Five more shares at 40 raise the bill by 200. Both copies of the quantity matter because the multiplication uses a literal. Its neighbor `shares` labels a result column without creating a variable.

**2.** Without a `FROM` clause, how many rows does this statement produce, and what determines the number of columns?

SQLite evaluates the expressions once. Four comma-separated expressions supply four columns in that single row, even though no price table exists.

**Repair to the original program, line 3**

```sql
  25 AS shares,
```

After `AS` the share count needs a column label. Replace the bare number with an identifier.

### 1.2  Arithmetic precedence and parentheses

Pages 21 and 22  ·  [Original program](studies/first/Study02.sql)  ·  [Revised program](studies/change/Study02.sql)

**1.** Treat the two cents as a charge per share. Put the subtraction inside parentheses.

```sql
SELECT
  10 AS qty,
  5 AS spread_cents,
  2 AS fee_cents,
  10 * (5 - 2) AS net;
```

**Revised output**

```text
10|5|2|30
```

After a single fee, the desk keeps 48 cents. Ten separate charges leave 30 cents because the buyer has paid nine extra fees.

**2.** Suppose the spread widens to seven cents on the ten shares. What happens to the original net amount?

The bill gains two cents on each share while the order fee stays fixed. Net proceeds rise by twenty cents to 68.

**Repair to the original program, line 5**

```sql
  10 * 5 - 2 AS net;
```

The multiplication of quantity and spread takes a single star. Remove the second operator.

### 1.3  Integer division and remainder

Pages 23 and 24  ·  [Original program](studies/first/Study03.sql)  ·  [Revised program](studies/change/Study03.sql)

**1.** Change both divisors and the lot label from 100 to 50.

```sql
SELECT
  237 AS shares,
  50 AS lot,
  237 / 50 AS lots,
  237 % 50 AS odd;
```

**Revised output**

```text
237|50|4|37
```

Two round lots become four, yet 37 shares remain in either case. The product of lot count and lot size plus the remainder still recovers 237.

**2.** How would the two original integer operators split a signed quantity of minus 237 into lots and remaining shares?

SQLite truncates division toward zero. Two negative lots and a remainder of minus 37 recover the signed quantity when each lot contains 100.

**Repair to the original program, line 4**

```sql
  237 / 100 AS lots,
```

One slash divides integers in SQLite. The types of the operands already determine the treatment of fractional lots.

### 1.4  Real operands in division

Pages 25 and 26  ·  [Original program](studies/first/Study04.sql)  ·  [Revised program](studies/change/Study04.sql)

**1.** Move `1.0` to the front of each ratio.

```sql
SELECT
  101 AS end_px,
  100 AS start_px,
  1.0 * 101 / 100 AS gross,
  1.0 * 101 / 100 - 1 AS ret;
```

**Revised output**

```text
101|100|1.01|0.01
```

With integer division the ratio has already fallen to one when multiplication starts. The revised expression retains the gain of one cent per unit invested.

**2.** What would SQLite report for a gross ratio of `101 / 0.0`, and how would subtracting one affect it?

Division by zero returns NULL in SQLite. Subtraction leaves the result missing, so an undefined ratio cannot become a measured return.

**Repair to the original program, line 4**

```sql
  101 / 100 * 1.0 AS gross,
```

Restore the division operator between closing and opening prices. Colons can introduce a named parameter.

### 1.5  Text literals and typeof()

Pages 27 and 28  ·  [Original program](studies/first/Study05.sql)  ·  [Revised program](studies/change/Study05.sql)

**1.** Remove all single quotes around `0012`.

```sql
SELECT
  0012 AS code,
  typeof(0012) AS kind,
  length(0012) AS size,
  0012 = 12 AS same;
```

**Revised output**

```text
12|integer|2|1
```

SQLite reads the unquoted number as integer 12 and reports equality with 12. The two leading zeros carried information about the identifier that the number cannot preserve.

**2.** Write a comparison that checks whether the quoted identifier matches the shorter text `'12'`. What result should appear?

Use `'0012' = '12'`. Both operands are text and carry different characters, so SQLite reports zero even though they describe equal integers.

**Repair to the original program, line 4**

```sql
  length('0012') AS size,
```

Give `length` the quoted identifier alone. The function measures its width without a second argument.

### 1.6  Type conversion with CAST

Pages 29 and 30  ·  [Original program](studies/first/Study06.sql)  ·  [Revised program](studies/change/Study06.sql)

**1.** Request `REAL` in each conversion.

```sql
SELECT
  '12.75' AS raw,
  CAST('12.75' AS REAL) AS qty,
  4 * CAST('12.75' AS REAL) AS value,
  typeof(CAST('12.75' AS REAL)) AS kind;
```

**Revised output**

```text
12.75|12.75|51.0|real
```

The integer conversion discards three quarters of a unit. With each unit worth four dollars, the omitted fraction comes to three dollars. Even explicit casts need an input check because SQLite accepts numeric prefixes.

**2.** Try the expression `CAST('12units' AS INTEGER)`. Why could a numeric result still leave the original quantity field suspect?

SQLite reads a numeric prefix and returns 12. The conversion discards the suffix, so successful arithmetic cannot certify the field's format.

**Repair to the original program, line 3**

```sql
  CAST('12.75' AS INTEGER) AS qty,
```

Within `CAST`, place `AS` between the vendor field and the desired storage type.

### 1.7  String concatenation with ||

Pages 31 and 32  ·  [Original program](studies/first/Study07.sql)  ·  [Revised program](studies/change/Study07.sql)

**1.** Insert a slash between the two pieces of every key.

```sql
SELECT
  'AB' || '/' || 'C' AS first,
  'A' || '/' || 'BC' AS second,
  ('AB' || '/' || 'C') =
  ('A' || '/' || 'BC') AS collision;
```

**Revised output**

```text
AB/C|A/BC|0
```

Both original inputs became ABC. The slash distinguishes AB/C from A/BC provided the fields cannot themselves contain it. Separate key columns avoid dependence on that convention.

**2.** How would the expression `'AB' || NULL` behave if one component of an instrument identifier had never arrived?

The concatenation becomes NULL. That missing result also prevents a partial code from being mistaken for a complete instrument identifier.

**Repair to the original program, line 2**

```sql
  'AB' || 'C' AS first,
```

Quote the suffix C so SQLite reads a character rather than searching for a source column.

### 1.8  Escaped apostrophes and instr()

Pages 33 and 34  ·  [Original program](studies/first/Study08.sql)  ·  [Revised program](studies/change/Study08.sql)

**1.** Remove the internal pair of quotes in each name.

```sql
SELECT
  'Traders Fund' AS desk,
  length('Traders Fund') AS n,
  substr('Traders Fund', 8, 1) AS mark,
  instr('Traders Fund', 'F') AS first_f;
```

**Revised output**

```text
Traders Fund|12| |9
```

The fund name loses one character. Position eight now holds a space, and the first capital F moves one place toward the start. Both position functions count from one.

**2.** What would the search return if it looked for the letter Z instead of F in the original fund name?

SQLite returns zero when `instr` finds no matching substring. Valid character positions start at one, leaving zero available for a miss.

**Repair to the original program, line 5**

```sql
  instr('Traders'' Fund', 'F') AS first_f;
```

Check the spelling of `instr`, the function that returns the position of F in the fund name.

### 1.9  Positive and negative substr() offsets

Pages 35 and 36  ·  [Original program](studies/first/Study09.sql)  ·  [Revised program](studies/change/Study09.sql)

**1.** Start both slices three characters from the end.

```sql
SELECT
  'ESZ27' AS contract,
  substr('ESZ27', -3, 3) AS short_code,
  'MESH28' AS other,
  substr('MESH28', -3, 3) AS long_code;
```

**Revised output**

```text
ESZ27|Z27|MESH28|H28
```

Both methods find Z27 on the shorter code. On MESH28 the forward slice starts on S, while the backward slice keeps H28. The suffix has fixed width even when the root varies.

**2.** Read the first two characters of each sample contract with one expression pattern. Would that recover both complete roots?

Apply `substr(code, 1, 2)` to each contract. ES is complete, but ME omits the final S in the longer root MES.

**Repair to the original program, line 3**

```sql
  substr('ESZ27', 3, 3) AS short_code,
```

The contract code supplies the text. Add a starting position and the width of the suffix.

### 1.10  Decimal precision with round()

Pages 37 and 38  ·  [Original program](studies/first/Study10.sql)  ·  [Revised program](studies/change/Study10.sql)

**1.** Add the two fees before rounding to cents.

```sql
SELECT
  0.006 AS first_fee,
  0.006 AS second_fee,
  round(0.006 + 0.006, 2) AS bill;
```

**Revised output**

```text
0.006|0.006|0.01
```

Each small fee rounds up to one cent. Their combined amount of 0.012 rounds down to one cent, so a settlement convention can change the total even when the inputs agree.

**2.** Suppose both fees rise to 0.014 each. Find the gap between the two possible bills when expressed in cents.

Each fee rounds to one cent, totaling two. Together they reach 0.028 and round to three cents, reversing the earlier direction.

**Repair to the original program, line 4**

```sql
  round(0.006, 2) +
```

Specify the fee and the decimal count. The third argument has no place in this rounding call.

### Chapter 1 review, pages 39 and 40

**1.** The desk converts a charge of 17 cents on 8 shares into cents per share. Predict both answers in `SELECT 17/8, 17/8.0;` and explain the role of the dot.

The first field is 2 because both operands are integers and SQLite discards the fractional part. With 8.0 as the divisor, SQLite switches to floating point arithmetic and returns 2.125. Once the integer division has discarded the fraction, changing the result type cannot recover it.

**2.** You receive the identifier `'00084'`. Write one query that returns its original length beside the integer form. Which of those two representations should a join on the original vendor code preserve?

Use `SELECT length('00084'), CAST('00084' AS INTEGER);` to obtain 5 and 84. Keep the original text as the join key when the feed distinguishes padding. Numeric conversion would merge the code with an identifier written as 84.

**3.** Nine contracts earn six ticks each. The exchange charges two ticks per order and the broker charges one tick per contract. Write an expression returning the net gain and explain its grouping.

The statement `SELECT 9 * (6 - 1) - 2;` returns 43. Keep the broker charge inside the parentheses because it reduces every contract's gain. After multiplying the five remaining ticks by nine, deduct the single exchange charge from the order total.

## Chapter 2

**Predicates and NULL**

### 2.1  WHERE with inclusive and strict bounds

Pages 42 and 43  ·  [Original program](studies/first/Study11.sql)  ·  [Revised program](studies/change/Study11.sql)

**1.** Include observations at the threshold by inserting an equals sign.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px FROM q
WHERE px >= 100
ORDER BY id;
```

**Revised output**

```text
B|100
C|101
D|102
```

B joins C and D at a price of 100. Its absent volume has no bearing on the decision because the comparison reads the price column alone.

**2.** What would happen if another statement tried to read `q` after the first statement's terminating semicolon?

The temporary name expires when that statement ends. Repeat the common table expression or create a reusable view before the next query.

**Repair to the original program, line 5**

```sql
SELECT id, px FROM q
```

Look up the name after `WITH`. That name is the source available to the following query.

### 2.2  BETWEEN and half-open intervals

Pages 44 and 45  ·  [Original program](studies/first/Study12.sql)  ·  [Revised program](studies/change/Study12.sql)

**1.** Keep 100 in the bucket and leave 102 for the next one.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px FROM q
WHERE px >= 100 AND px < 102
ORDER BY id;
```

**Revised output**

```text
B|100
C|101
```

The lower boundary keeps B in both samples. D disappears from the revised interval, so a second bucket starting at 102 can include it without overlap.

**2.** If the two boundaries in `BETWEEN` exchange places, will SQLite reorder them before comparing each price with the interval?

Nothing qualifies because the test now demands a price of at least 102 and at most 100. SQLite preserves the supplied order.

**Repair to the original program, line 6**

```sql
WHERE px BETWEEN 100 AND 102
```

Connect the bounds with `AND`. The word TO cannot separate the endpoints of this price range.

### 2.3  Precedence of AND and OR

Pages 46 and 47  ·  [Original program](studies/first/Study13.sql)  ·  [Revised program](studies/change/Study13.sql)

**1.** Require positive volume at either extreme by enclosing the price tests.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id FROM q
WHERE (px < 100 OR px > 101)
  AND vol > 0
ORDER BY id;
```

**Revised output**

```text
D
```

Originally the low price admits A on its own. Once the volume test covers both tails, A fails with zero shares while D passes with 30.

**2.** Change D's volume to NULL. Which records survive the original expression and how does the unknown affect D?

D's high price needs positive volume, so that branch becomes unknown. Instrument A still passes through the separate low-price branch.

**Repair to the original program, line 7**

```sql
  AND vol > 0
```

The temporary column list abbreviates volume. Copy the declared spelling into the positive-size test.

### 2.4  Membership with IN and NOT IN

Pages 48 and 49  ·  [Original program](studies/first/Study14.sql)  ·  [Revised program](studies/change/Study14.sql)

**1.** Report the symbols outside the list.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px FROM q
WHERE id NOT IN ('A', 'C')
ORDER BY id;
```

**Revised output**

```text
B|100
D|102
```

The first screen names A and C, so its complement contains B and D. All four identifiers are present, including B whose volume is unknown.

**2.** Would replacing the list with `('A','A','C')` cause the query to print two rows for instrument A?

Membership produces a single decision for each source row. Duplicate appearances of A in the list leave both the selected records and their multiplicities unchanged.

**Repair to the original program, line 6**

```sql
WHERE id IN ('A', 'C')
```

Membership here takes a parenthesized list of two symbols after `IN`. Drop the intervening keyword.

### 2.5  IS NULL and three-valued logic

Pages 50 and 51  ·  [Original program](studies/first/Study15.sql)  ·  [Revised program](studies/change/Study15.sql)

**1.** Leave the missing flag alone. Use ordinary equality in the last test.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id,
       vol IS NULL AS missing,
       vol = NULL AS test
FROM q ORDER BY id;
```

**Revised output**

```text
A|0|
B|1|
C|0|
D|0|
```

The missing flag identifies B with a one. After the change every last field is blank, since even two unknown quantities cannot establish equality by ordinary comparison.

**2.** How could you count missing volumes in a single result cell, using the existing missingness expression and all four rows?

Write `SELECT sum(vol IS NULL) FROM q`. Each absent volume contributes one and each known volume contributes zero, yielding one missing record.

**Repair to the original program, line 7**

```sql
       vol IS NULL AS test
```

SQLite reads EMPTY as an identifier. Use the missing marker when asking whether volume is absent.

### 2.6  Fallback values with COALESCE

Pages 52 and 53  ·  [Original program](studies/first/Study16.sql)  ·  [Revised program](studies/change/Study16.sql)

**1.** Replace the missing marker with zero.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, coalesce(vol, 0) AS reported
FROM q
ORDER BY id;
```

**Revised output**

```text
A|0
B|0
C|20
D|30
```

The marker originally distinguished B from A. Both later show zero, so a reader can no longer tell a session with no trades from one with no report.

**2.** Suppose B has backup volume 12. What values do `coalesce(vol,12,-1)` and `coalesce(vol,-1,12)` return for that record?

B first receives 12 and then minus one. Both fallback numbers are present, so the one nearest the original field wins.

**Repair to the original program, line 5**

```sql
SELECT id, coalesce(vol, -1) AS reported
```

Supply a fallback after the volume. With a single argument there is no alternative for `coalesce` to choose.

### 2.7  NULLIF inside COUNT and AVG

Pages 54 and 55  ·  [Original program](studies/first/Study17.sql)  ·  [Revised program](studies/change/Study17.sql)

**1.** Assume the feed uses zero as a missing marker. Apply `nullif` to both inputs.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT count(nullif(vol, 0)) AS n,
       avg(nullif(vol, 0)) AS mean_volume
FROM q;
```

**Revised output**

```text
2|25.0
```

The observed total stays at 50 while the count falls from three to two. That change raises the mean to 25, which makes sense if zero stood for a missing reading. Genuine zero volume belongs in the denominator.

**2.** What does `nullif(vol, 20)` do to the count and sum of measured volumes across the four input rows?

C drops out along with the already missing B. Zero and 30 still qualify, leaving two measurements with a combined volume of 30.

**Repair to the original program, line 6**

```sql
       avg(vol) AS mean_volume
```

Pass a single expression to `avg`. Apply the sentinel conversion inside that expression when needed.

### 2.8  Branch order in CASE WHEN

Pages 56 and 57  ·  [Original program](studies/first/Study18.sql)  ·  [Revised program](studies/change/Study18.sql)

**1.** Put the narrower high-price test ahead of the broader rule.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, CASE
  WHEN px >= 102 THEN 'high'
  WHEN px >= 100 THEN 'normal'
  ELSE 'low' END AS band
FROM q ORDER BY id;
```

**Revised output**

```text
A|low
B|normal
C|normal
D|high
```

D meets both price tests. It takes the first matching label, so the original order makes the high band unreachable even with a price of 102.

**2.** Remove the fallback label from the original band calculation. Which instrument loses its label and what does SQLite return?

Instrument A trades at 99, below both thresholds. Without an ELSE branch, SQLite returns NULL whenever all the WHEN tests fail.

**Repair to the original program, line 6**

```sql
  WHEN px >= 100 THEN 'normal'
```

One `THEN` introduces the label after the threshold test. The next token should be the quoted band.

### 2.9  ORDER BY with ASC and DESC

Pages 58 and 59  ·  [Original program](studies/first/Study19.sql)  ·  [Revised program](studies/change/Study19.sql)

**1.** Reverse the identifier order inside each price bucket.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px, px / 2 AS bucket
FROM q
ORDER BY bucket DESC, id DESC
LIMIT 2;
```

**Revised output**

```text
D|102|51
C|101|50
```

D stays first because its bucket is 51. B and C both fall into bucket 50 by integer division. The tie break determines which one gets the second slot.

**2.** Why do B and C cease to share a bucket when the divisor becomes `2.0` in the original ranking?

Their quotients become 50 and 50.5. Floating point division retains C's half unit, placing C ahead of B without consulting the identifier.

**Repair to the original program, line 7**

```sql
ORDER BY bucket DESC, id ASC
```

Separate the descending bucket key from the ascending identifier with a comma so each receives its own direction.

### 2.10  Pagination with LIMIT and OFFSET

Pages 60 and 61  ·  [Original program](studies/first/Study20.sql)  ·  [Revised program](studies/change/Study20.sql)

**1.** Fetch the next two rows without changing the order.

```sql
WITH q(id, px, vol) AS (
  VALUES ('A', 99, 0), ('B', 100, NULL),
         ('C', 101, 20), ('D', 102, 30)
)
SELECT id, px FROM q
ORDER BY px DESC, id
LIMIT 2 OFFSET 2;
```

**Revised output**

```text
B|100
A|99
```

The first page contains D and C, leaving B and A on page two. If new quotes arrive between requests, positions can move. The same snapshot across requests keeps this paging example reproducible.

**2.** If a fifth quote at 110 arrives before page two, which original record could appear on both pages?

Price 110 pushes D and C down one position. After skipping two entries in the updated list, we see C again, followed by B.

**Repair to the original program, line 7**

```sql
LIMIT 2 OFFSET 0;
```

Offsets count complete rows. Start with zero when fetching the first pair of instrument records.

### Chapter 2 review, pages 62 and 63

**1.** Given `q(id, v)` with rows `('X',0)`, `('Y',NULL)` and `('Z',8)`, write a filter that retains zero or unknown volume. Which names would ordinary equality against NULL miss?

Use `WHERE v = 0 OR v IS NULL`. X passes the numeric comparison and Y passes the missingness test. If we change the second test to `v = NULL`, we lose Y because an unknown comparison cannot qualify a row.

**2.** Prices of 99, 100, 101 and 102 need to enter adjacent buckets starting at 99 and 101. Specify predicates that put two values into each bucket without double counting.

Choose `p >= 99 AND p < 101` for the first bucket and `p >= 101 AND p < 103` for the second. The shared boundary of 101 belongs to the second bucket. Both include their lower endpoint and exclude their upper endpoint.

**3.** Suppose `scores(id,s)` contains `('C',8)`, `('B',8)` and `('A',7)`. Which identifier survives `ORDER BY s DESC, id LIMIT 1 OFFSET 1`? Explain why the identifier key matters here.

Both scores of eight lead the seven. Alphabetical order puts B before C, so skipping one row leaves C at the front and the limit keeps it. Without a tie breaker either of the equal scores could occupy that position.

## Chapter 3

**Joins, subqueries and sets**

### 3.1  INNER JOIN and qualified columns

Pages 65 and 66  ·  [Original program](studies/first/Study21.sql)  ·  [Revised program](studies/change/Study21.sql)

**1.** Match an execution to an order when its size equals the requested quantity. Leave the identifiers in the output.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, o.qty, f.n
FROM orders AS o
INNER JOIN fills AS f ON f.n = o.qty
ORDER BY o.id, f.n;
```

**Revised output**

```text
B|5|5
```

One execution of five shares now pairs with order B because B requests five. Its actual identifier is A. Coincidence in size creates a plausible but false record.

**2.** What would happen to the original join's row count if the order table contained a second copy of A?

Each A order would pair with both A fills, producing four rows for that instrument. B contributes one more, giving five rows.

**Repair to the original program, line 6**

```sql
SELECT o.id, o.qty, f.n
```

Both sources contain an identifier. Prefix the selected key with the alias of the order table.

### 3.2  Unmatched rows in LEFT JOIN

Pages 67 and 68  ·  [Original program](studies/first/Study22.sql)  ·  [Revised program](studies/change/Study22.sql)

**1.** Preserve the order side with a left join.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, f.id, f.n
FROM orders o
LEFT JOIN fills f ON o.id = f.id
ORDER BY o.id, f.n;
```

**Revised output**

```text
A|A|3
A|A|5
B|B|2
C||
```

C appears with empty execution fields because it has no fill. D still disappears because its execution has no order on the side we chose to preserve.

**2.** With orders preserved, compare `count(*)` with `count(f.n)` over the whole join. Why do those counts differ?

Four joined records exist, but three contain measured execution quantities. C contributes a preserved row whose fill fields remain missing.

**Repair to the original program, line 8**

```sql
JOIN fills f ON o.id = f.id
```

Return to the baseline inner join and introduce the equality condition once after the fill alias.

### 3.3  ON and WHERE in outer joins

Pages 69 and 70  ·  [Original program](studies/first/Study23.sql)  ·  [Revised program](studies/change/Study23.sql)

**1.** Join large fills where available and retain every order.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, f.n
FROM orders o
LEFT JOIN fills f ON o.id = f.id
  AND f.n >= 3
ORDER BY o.id, f.n;
```

**Revised output**

```text
A|3
A|5
B|
C|
```

B loses its small execution at the matching stage. Both B and C now survive the left join with empty quantities. Neither had passed the earlier filter.

**2.** If the minimum acceptable execution becomes five shares, which order and quantity pass the original post-join filter?

One execution of A reaches five. Its smaller companion and B's execution fall short, and C supplies no measured execution.

**Repair to the original program, line 9**

```sql
WHERE f.n >= 3
```

The quantity named `n` belongs to the execution source. Check the qualifier to the left of the dot.

### 3.4  Shared columns with USING

Pages 71 and 72  ·  [Original program](studies/first/Study24.sql)  ·  [Revised program](studies/change/Study24.sql)

**1.** Spell out the equality in `ON` while still requesting every column.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT *
FROM orders o
JOIN fills f ON o.id = f.id
ORDER BY o.id, f.n;
```

**Revised output**

```text
A|8|A|3
A|8|A|5
B|5|B|2
```

The same three pairs match in either formulation. Explicit equality keeps both identifier columns in the expanded star, which shifts the position of the final field.

**2.** After the shorthand join, which explicit projection returns both requested size and the matching fill size beside one common key?

Select `id, o.qty, f.n`. The shared identifier is available once through USING, while the two distinct size fields still describe different records.

**Repair to the original program, line 8**

```sql
JOIN fills f USING(id)
```

Choose the column with a common spelling on both sides. The quantity fields have different names.

### 3.5  Correlated EXISTS and NOT EXISTS

Pages 73 and 74  ·  [Original program](studies/first/Study25.sql)  ·  [Revised program](studies/change/Study25.sql)

**1.** Find orders with no fill by reversing the existence test.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, o.qty FROM orders o
WHERE NOT EXISTS (
  SELECT 1 FROM fills f WHERE f.id = o.id
)
ORDER BY o.id;
```

**Revised output**

```text
C|9
```

Two fills qualify A once because the test returns one decision per order. The reversed test picks C. Unmatched execution D cannot add a row to the order list.

**2.** Would the existence test change if the inner query selected `NULL` rather than the number one for every match?

Its answer depends on the presence of a row. Even a row holding NULL proves that the matching execution exists.

**Repair to the original program, line 7**

```sql
WHERE EXISTS (
```

The existence predicate ends in an s. Its parenthesized query checks whether this order has a partner.

### 3.6  Scalar subqueries in SELECT

Pages 75 and 76  ·  [Original program](studies/first/Study26.sql)  ·  [Revised program](studies/change/Study26.sql)

**1.** Remove the inner filter. Predict how many different totals remain.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT o.id, o.qty,
  (SELECT sum(n) FROM fills f) AS executed
FROM orders o ORDER BY o.id;
```

**Revised output**

```text
A|8|11
B|5|11
C|9|11
```

Each order now carries all eleven shares, including D's single share. Previously the totals were eight, two and a missing value because an empty sum has no reported number.

**2.** Which order still needs three shares based on its requested size and the original correlated execution total?

B requests five shares and has a single execution of two. Its request less the executed quantity leaves three outstanding.

**Repair to the original program, line 7**

```sql
  (SELECT sum(n) FROM fills f
```

Sum the executed quantities alone. The outer requested quantity already has its own output column.

### 3.7  Duplicates in UNION and UNION ALL

Pages 77 and 78  ·  [Original program](studies/first/Study27.sql)  ·  [Revised program](studies/change/Study27.sql)

**1.** Replace the append operation with `UNION`.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
, ids AS (
  SELECT id FROM orders UNION
  SELECT id FROM fills
)
SELECT id, count(*) FROM ids GROUP BY id ORDER BY id;
```

**Revised output**

```text
A|1
B|1
C|1
D|1
```

The identifier A appears three times across the two sources. Since the projection keeps the identifier alone, removing repeats leaves each distinct key once, even when two executions had different sizes.

**2.** If each source also contributes its name as a second field, how many distinct source and identifier pairs will remain?

Orders contribute A, B and C. Fills contribute A, B and D. The two A executions share a source, leaving six distinct pairs.

**Repair to the original program, line 7**

```sql
  SELECT id FROM orders UNION ALL
```

Keep `ALL` after the union when the combined identifier stream must preserve repeated deliveries.

### 3.8  Set intersection with INTERSECT

Pages 79 and 80  ·  [Original program](studies/first/Study28.sql)  ·  [Revised program](studies/change/Study28.sql)

**1.** Collect all observed identifiers instead of requiring a match.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT id FROM orders
UNION
SELECT id FROM fills
ORDER BY id;
```

**Revised output**

```text
A
B
C
D
```

Orders and fills agree on A and B. The union adds C and D from opposite sides, expanding the coverage set without repeating A.

**2.** What would the intersection contain if you projected identifier and size from each input, with requested size compared against execution size?

No pairs coincide. Instrument A requests eight shares in two smaller executions, and B's request of five differs from its execution of two.

**Repair to the original program, line 7**

```sql
INTERSECT
```

SQLite's intersection already compares distinct output rows. Remove the extra modifier before the second query.

### 3.9  Set difference with EXCEPT

Pages 81 and 82  ·  [Original program](studies/first/Study29.sql)  ·  [Revised program](studies/change/Study29.sql)

**1.** Reverse the two sources while retaining the same selected column.

```sql
WITH orders(id, qty) AS (
  VALUES ('A', 8), ('B', 5), ('C', 9)
), fills(id, n) AS (
  VALUES ('A', 3), ('A', 5), ('B', 2), ('D', 1)
)
SELECT id FROM fills
EXCEPT
SELECT id FROM orders
ORDER BY id;
```

**Revised output**

```text
D
```

C represents an order waiting for a fill. D represents a fill that lacks a recorded order. These are different investigations even when each returns one row.

**2.** Suppose the fills source adds a record for C with quantity zero. Would C remain in the original difference?

C would disappear because the comparison considers identifiers alone. Positive execution requires a quantity filter before projecting the fill keys.

**Repair to the original program, line 7**

```sql
EXCEPT
```

The set difference takes the right query immediately after `EXCEPT`. Its result already removes repeated identifiers.

### 3.10  Cartesian products with CROSS JOIN

Pages 83 and 84  ·  [Original program](studies/first/Study30.sql)  ·  [Revised program](studies/change/Study30.sql)

**1.** Retain the high-cost scenario alone by removing the first fee value.

```sql
WITH sizes(q) AS (
  VALUES (10), (50)
), fees(cents) AS (
  VALUES (3)
)
SELECT q, cents, q * cents AS charge
FROM sizes CROSS JOIN fees
ORDER BY q, cents;
```

**Revised output**

```text
10|3|30
50|3|150
```

The grid shrinks from four rows to two because each size loses one partner. Both surviving charges stay unchanged at 30 and 150 cents.

**2.** Calculate the sum of all charges across both original fee scenarios. Would this sum represent a bill for one scenario?

The charges total 240 cents across both alternatives. Each holding appears twice, so that total combines scenarios that describe different possible bills.

**Repair to the original program, line 6**

```sql
SELECT q, cents, q * cents AS charge
```

Read the quantity field from the sizes definition. Its declared name has a single letter.

### Chapter 3 review, pages 85 and 86

**1.** Two orders X and Y have sizes 12 and 9. Execution records contain three rows for X and none for Y. Predict row counts from an inner join and a left join preserving orders.

Each execution of X matches the same order, giving three rows after the inner join. The left join adds a fourth row for Y with missing execution fields. Requested sizes now sum to 45 because the 12 appears three times.

**2.** Tables `signals(id)` and `prices(id)` may each repeat symbols. Write a query giving distinct signaled names without any price and explain what changes if the two inputs exchange places.

Use `SELECT id FROM signals EXCEPT SELECT id FROM prices;`. The difference removes repeated identifiers as well as any identifiers present in prices. After reversing the inputs, the query finds instruments with prices but no signal, which addresses a different coverage gap.

**3.** The scenario table has four fee assumptions and the holdings table contains five unique names. Every holding must appear at each fee. Choose a join and predict counts before and after removing one scenario.

Use `FROM holdings CROSS JOIN scenarios` to pair each holding with every fee assumption. Five groups of four produce twenty rows. Once a scenario disappears, the five holdings each lose a partner, leaving fifteen rows without a change in portfolio membership.

## Chapter 4

**Groups and aggregate functions**

### 4.1  COUNT(*) and COUNT(column)

Pages 88 and 89  ·  [Original program](studies/first/Study31.sql)  ·  [Revised program](studies/change/Study31.sql)

**1.** Measure coverage of prices by changing the second count.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, count(*) AS reports,
       count(px) AS measured
FROM t GROUP BY asset ORDER BY asset;
```

**Revised output**

```text
A|2|2
B|2|2
```

B has two prices but a single known quantity. Its coverage count rises to two even though the number of source records stays fixed.

**2.** How many rows remain in each group if `WHERE qty IS NOT NULL` runs before both original counts are calculated?

Both A rows survive but B retains one. Each remaining row has a known size, making both counts agree within each group.

**Repair to the original program, line 5**

```sql
SELECT asset, count(*) AS reports,
```

Count every row with a bare star inside the parentheses, including rows whose volume is missing.

### 4.2  Distinct values in COUNT(DISTINCT x)

Pages 90 and 91  ·  [Original program](studies/first/Study32.sql)  ·  [Revised program](studies/change/Study32.sql)

**1.** Count repeated observations as separate levels by deleting the modifier.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, count(px) AS observations,
       count(px) AS levels
FROM t GROUP BY asset ORDER BY asset;
```

**Revised output**

```text
A|2|2
B|2|2
```

B appears twice at 98. Each appearance now counts as a separate level, whereas A keeps two because its observed prices differ.

**2.** What does `count(DISTINCT px)` return over the full sample when the asset column and grouping clause are removed?

Three prices appear across all rows, namely 98, 100 and 101. B's repeated 98 still contributes a single distinct value.

**Repair to the original program, line 6**

```sql
       count(DISTINCT px) AS levels
```

Price levels need a named argument after `DISTINCT`. Supply the price column whose repetitions should collapse.

### 4.3  Multiple keys in GROUP BY

Pages 92 and 93  ·  [Original program](studies/first/Study33.sql)  ·  [Revised program](studies/change/Study33.sql)

**1.** Split each asset into price levels and display the price beside each sum.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, px, sum(qty)
FROM t
GROUP BY asset, px
ORDER BY asset, px;
```

**Revised output**

```text
A|100|2
A|101|6
B|98|1
```

The total for A splits into rows of two and six shares at different prices. Both B rows still belong to one level, whose sum uses the single reported quantity.

**2.** If B's missing size becomes six, does its original group sum catch A's total? Explain the difference numerically.

B reaches seven from one plus six. Instrument A already has eight from two plus six, so B remains one share behind.

**Repair to the original program, line 7**

```sql
GROUP BY asset
```

Choose the asset as the grouping key before calculating totals. The sum becomes available after grouping.

### 4.4  Group predicates with HAVING

Pages 94 and 95  ·  [Original program](studies/first/Study34.sql)  ·  [Revised program](studies/change/Study34.sql)

**1.** Demand two known execution sizes per group.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, avg(px)
FROM t GROUP BY asset
HAVING count(qty) >= 2
ORDER BY asset;
```

**Revised output**

```text
A|100.5
```

Both assets have two records, but B fails the requirement for two quantities. The rule changes which average is published without changing the mean for A.

**2.** How would you keep groups whose average price exceeds 100, without first removing any of their cheaper executions?

Place `HAVING avg(px) > 100` after grouping. Instrument A averages 100.5 and qualifies, while both B prices sit at 98.

**Repair to the original program, line 7**

```sql
HAVING count(*) >= 2
```

The count belongs to a completed asset group. Place its condition in the clause that filters aggregate results.

### 4.5  Aggregate filters with FILTER

Pages 96 and 97  ·  [Original program](studies/first/Study35.sql)  ·  [Revised program](studies/change/Study35.sql)

**1.** Raise the qualifying price by one cent.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset, count(*) AS n,
       count(*) FILTER (WHERE px >= 101) AS hits
FROM t GROUP BY asset ORDER BY asset;
```

**Revised output**

```text
A|2|1
B|2|0
```

Instrument A loses one hit while its row count stays at two. B remains visible with zero hits, whereas a price condition in `WHERE` would remove B from the result.

**2.** Add a second filtered count measuring prices below 100. How do the two original groups divide their observations?

Use `count(*) FILTER (WHERE px < 100)`. Both A observations reach the upper band and both B observations fall into the lower one.

**Repair to the original program, line 6**

```sql
       count(*) FILTER (WHERE px >= 100) AS hits
```

Each aggregate filter opens with `WHERE` inside its parentheses, followed by the price comparison.

### 4.6  Weighted means with SUM

Pages 98 and 99  ·  [Original program](studies/first/Study36.sql)  ·  [Revised program](studies/change/Study36.sql)

**1.** Give every reported price equal weight.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT asset,
       avg(px) AS price
FROM t GROUP BY asset ORDER BY asset;
```

**Revised output**

```text
A|100.5
B|98.0
```

Six of A's eight shares traded at 101, lifting the weighted price to 100.75. Equal weights bring it down to 100.5. B has one distinct price in either calculation.

**2.** Suppose A's six-share price is missing while the quantity remains known. Explain the denominator error in the original ratio.

The numerator would keep 200 while the denominator still counts eight, giving 25. Require both price and size before calculating either sum.

**Repair to the original program, line 6**

```sql
       sum(1.0 * px * qty) / sum(qty) AS price
```

The denominator needs one sum over observed sizes. Another sum at the same query level cannot consume it.

### 4.7  Empty inputs to SUM and TOTAL

Pages 100 and 101  ·  [Original program](studies/first/Study37.sql)  ·  [Revised program](studies/change/Study37.sql)

**1.** Request SQLite's `total` function for both references to the sum.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT count(*), total(qty), typeof(total(qty))
FROM t
WHERE asset = 'C';
```

**Revised output**

```text
0|0.0|real
```

The row count stays zero. Ordinary sums remain missing while `total` supplies a floating point zero. Whether that zero belongs in a report depends on whether coverage is complete.

**2.** How would adding `GROUP BY asset` affect the number of output rows when the filter still requests the absent instrument C?

No records remain to form a group. The grouped statement therefore emits zero rows, whereas a global aggregate reports one summary of empty input.

**Repair to the original program, line 5**

```sql
SELECT count(*), sum(qty), typeof(sum(qty))
```

Inspect the type of the empty sum by supplying the aggregate expression as the argument.

### 4.8  Input order for group_concat()

Pages 102 and 103  ·  [Original program](studies/first/Study38.sql)  ·  [Revised program](studies/change/Study38.sql)

**1.** Present the prices in descending order.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT group_concat(px, ' / ')
FROM (
  SELECT px FROM t
  WHERE asset = 'A'
  ORDER BY px DESC
);
```

**Revised output**

```text
101 / 100
```

Both strings contain the same two prices. The order is part of the text, so a change in sorting is visible even though a sum over those rows would be unchanged.

**2.** What text would `group_concat` produce from B's two quantities with the same separator, given that one quantity is unknown?

It returns the text 1. SQLite skips the missing entry and inserts a separator between present entries, leaving none to print here.

**Repair to the original program, line 5**

```sql
SELECT group_concat(px, ' / ')
```

List the price once, followed by the separator. The repeated price adds an unsupported third argument.

### 4.9  Correlated MIN and MAX subqueries

Pages 104 and 105  ·  [Original program](studies/first/Study39.sql)  ·  [Revised program](studies/change/Study39.sql)

**1.** Return the lowest price observations instead.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT x.asset, x.px, x.qty FROM t x
WHERE x.px = (
  SELECT min(y.px) FROM t y
  WHERE y.asset = x.asset
)
ORDER BY x.asset, x.qty;
```

**Revised output**

```text
A|100|2
B|98|
B|98|1
```

The match for A moves from the six-share execution to the two-share execution. B has two observations at 98 and both survive each test. Price alone cannot select one representative among ties.

**2.** Change the correlated comparison to use one global maximum across both assets. Which original rows still satisfy the test?

The overall high of 101 belongs to A's six-share execution. Both B records lose their match because 98 falls short of that value.

**Repair to the original program, line 7**

```sql
  SELECT max(y.px) FROM t y
```

Inside the correlated query, use the abbreviated price field declared by the temporary table.

### 4.10  Nested aggregates in derived tables

Pages 106 and 107  ·  [Original program](studies/first/Study40.sql)  ·  [Revised program](studies/change/Study40.sql)

**1.** Let every observed size have equal weight by averaging the raw rows.

```sql
WITH t(asset, px, qty) AS (
  VALUES ('A', 100, 2), ('A', 101, 6),
         ('B', 98, 1), ('B', 98, NULL)
)
SELECT avg(qty)
FROM t;
```

**Revised output**

```text
3.0
```

Across assets, the group means of four for A and one for B average to 2.5. If we pool the observations, the two measurements from A and one from B raise the overall average to three.

**2.** Suppose a third asset has a single execution of twelve shares. Recalculate the original average of the asset means.

Its new mean of twelve joins four and one. Equal weight across three assets gives seventeen thirds, or about 5.67 shares.

**Repair to the original program, line 5**

```sql
SELECT avg(m) FROM (
```

The inner table name goes out of scope after aggregation. Look for the average labeled `m` in the outer query.

### Chapter 4 review, pages 108 and 109

**1.** The rows in `fills(qty)` contain `2`, `2`, `0` and `NULL`. Predict the values of `count(*)`, `count(qty)`, `count(DISTINCT qty)` and `avg(qty)`. Explain which inputs reach the denominator.

There are four rows, three known quantities and two distinct known quantities. The average uses both twos and the zero, so it equals four thirds. With no reported quantity, the fourth row contributes nothing to the sum and stays out of the denominator.

**2.** Given `tick(id,px,q)`, report the mean price for instruments with at least two known quantities. Prices with missing quantities should still count toward the mean. Where does the restriction belong?

Write `SELECT id, avg(px) FROM tick GROUP BY id HAVING count(q) >= 2;`. The aggregate filter checks the number of known sizes after groups form. Price observations still enter the average wherever the price itself is present, even when size is unknown.

**3.** One instrument trades one share at 80 and three shares at 84. Another trades four shares at 82. Calculate the mean of the three execution prices and the average cost per share across both names.

Equal weights on execution prices give 82 because the deviations of 80 and 84 cancel. The cash outlay is 80 plus 252 plus 328, or 660 for eight shares. Each share therefore costs 82.5 on average, reflecting the larger trade at the higher price.

## Chapter 5

**Constraints and transactions**

### 5.1  DEFAULT values and explicit NULL

Pages 111 and 112  ·  [Original program](studies/first/Study41.sql)  ·  [Revised program](studies/change/Study41.sql)

**1.** Supply a missing currency in the insert instead of omitting the field.

```sql
CREATE TABLE stock (
  id TEXT PRIMARY KEY,
  currency TEXT DEFAULT 'EUR'
);
INSERT INTO stock(id, currency) VALUES ('A', NULL);
SELECT id, currency, currency IS NULL FROM stock;
```

**Revised output**

```text
A||1
```

Omission gives A the default currency. The explicit empty field remains missing because the definition permits it. Required currency fields also need `NOT NULL`.

**2.** If the currency arrives as the empty text `''`, will the default supply euros or the missingness flag report a gap?

Empty text is a present value. SQLite retains it and reports zero on the missingness flag, so blank currencies need a separate validation rule.

**Repair to the original program, line 5**

```sql
INSERT INTO stock(id) VALUES ('A');
```

Let the default provide the currency by listing the identifier alone as the insertion target.

### 5.2  NOT NULL and CHECK constraints

Pages 113 and 114  ·  [Original program](studies/first/Study42.sql)  ·  [Revised program](studies/change/Study42.sql)

**1.** Require a positive quantity by tightening the check.

```sql
CREATE TABLE trade (
  qty INTEGER NOT NULL CHECK(qty > 0)
);
INSERT OR IGNORE INTO trade VALUES
  (-1), (0), (3), (NULL);
SELECT count(*), sum(qty) FROM trade;
```

**Revised output**

```text
1|3
```

The zero disappears, reducing the count without moving the sum. Even before the change, `NOT NULL` excluded the missing entry. Since ignored records leave no trace here, a live importer would need its own rejection log.

**2.** Drop the declaration `NOT NULL` but keep the original nonnegative check. How many records would the insert now retain?

Besides zero and three, the missing quantity also survives because an unknown check result passes. The row count rises to three.

**Repair to the original program, line 2**

```sql
  qty INTEGER NOT NULL CHECK(qty >= 0)
```

Apply the check to the quantity declared on the same line. No field named size exists in this table.

### 5.3  Composite PRIMARY KEY constraints

Pages 115 and 116  ·  [Original program](studies/first/Study43.sql)  ·  [Revised program](studies/change/Study43.sql)

**1.** Treat the sequence as a global key by dropping the venue from the key definition.

```sql
CREATE TABLE tape (
  venue TEXT NOT NULL, seq INTEGER NOT NULL,
  PRIMARY KEY (seq)
);
INSERT OR IGNORE INTO tape VALUES
  ('X', 1), ('Y', 1), ('X', 1);
SELECT * FROM tape ORDER BY venue, seq;
```

**Revised output**

```text
X|1
```

With the composite key, both venues kept their first trade. Once the key becomes global, X's first report blocks Y's use of sequence one. Neither rule admits the last duplicate from X.

**2.** Does the pair `('X', 2)` fit the original trade key after these insertions? Which existing record shares its venue?

Venue X already has sequence one, yet its pair with sequence two remains new. The composite key therefore admits the additional trade.

**Repair to the original program, line 3**

```sql
  PRIMARY KEY (venue, seq)
```

Pair the venue with the declared local sequence field. Key declarations must refer to existing table columns.

### 5.4  REFERENCES and foreign_key_check

Pages 117 and 118  ·  [Original program](studies/first/Study44.sql)  ·  [Revised program](studies/change/Study44.sql)

**1.** Supply the second parent before loading trades.

```sql
PRAGMA foreign_keys = OFF;
CREATE TABLE asset(id TEXT PRIMARY KEY);
CREATE TABLE tape(
  id TEXT REFERENCES asset(id)
);
INSERT INTO asset VALUES ('A'), ('Z');
INSERT INTO tape VALUES ('A'), ('Z');
SELECT count(*) FROM pragma_foreign_key_check;
```

**Revised output**

```text
0
```

The audit first sees one orphan and then none. This disposable import disables enforcement to make a violation observable. Set `PRAGMA foreign_keys = ON` before a regular load.

**2.** How many orphan reports would the check produce if you inserted a second tape record referring to Z before the audit?

Two child rows would lack a parent. The check reports violations per affected row even when both refer to the same absent identifier.

**Repair to the original program, line 8**

```sql
SELECT count(*) FROM pragma_foreign_key_check;
```

Remove the extra letter at the end of the diagnostic table name to inspect unresolved parent references.

### 5.5  ON UPDATE CASCADE and SET NULL

Pages 119 and 120  ·  [Original program](studies/first/Study45.sql)  ·  [Revised program](studies/change/Study45.sql)

**1.** Detach the position when the key changes.

```sql
PRAGMA foreign_keys = ON;
CREATE TABLE asset(id TEXT PRIMARY KEY);
CREATE TABLE position(
  id TEXT REFERENCES asset(id) ON UPDATE SET NULL
);
INSERT INTO asset VALUES ('A');
INSERT INTO position VALUES ('A');
UPDATE asset SET id = 'B' WHERE id = 'A';
SELECT id, id IS NULL FROM position;
```

**Revised output**

```text
|1
```

With the cascade the position follows the instrument to B. The alternative leaves the position in place but erases its relationship. Both databases satisfy their declared foreign key rules.

**2.** Would either update policy change a position already holding NULL in the referencing field before the parent changed from A to B?

That position has no reference to A. Neither update action applies to it, and its empty field stays missing after the parent change.

**Repair to the original program, line 4**

```sql
  id TEXT REFERENCES asset(id) ON UPDATE CASCADE
```

SQLite calls propagation of a changed parent key a cascade. Choose the corresponding foreign key action.

### 5.6  Upserts with ON CONFLICT DO UPDATE

Pages 121 and 122  ·  [Original program](studies/first/Study46.sql)  ·  [Revised program](studies/change/Study46.sql)

**1.** Treat the incoming quantity as a fresh snapshot.

```sql
CREATE TABLE holding(
  id TEXT PRIMARY KEY, qty INTEGER
);
INSERT INTO holding VALUES ('A', 10);
INSERT INTO holding VALUES ('A', 3)
ON CONFLICT(id) DO UPDATE
SET qty = excluded.qty;
SELECT * FROM holding;
```

**Revised output**

```text
A|3
```

Incremental reports add three shares to ten. By contrast, a snapshot of three supersedes the old holding. The same key and payload therefore lead to 13 or 3 depending on the message contract.

**2.** What would the original update rule report if the incoming three-share record were replayed twice after loading ten?

Each delivery adds another three. The resulting sixteen shares reveal why an incremental importer needs an execution identifier to detect duplicate deliveries.

**Repair to the original program, line 6**

```sql
ON CONFLICT(id) DO UPDATE
```

The conflict clause must name a unique key. Here the identifier carries that constraint and the quantity does not.

### 5.7  Virtual columns with GENERATED ALWAYS AS

Pages 123 and 124  ·  [Original program](studies/first/Study47.sql)  ·  [Revised program](studies/change/Study47.sql)

**1.** Update the price to 104 and leave the original size in place.

```sql
CREATE TABLE deal(
  px INTEGER, qty INTEGER,
  cash INTEGER GENERATED ALWAYS AS (px * qty)
    VIRTUAL
);
INSERT INTO deal(px, qty) VALUES (103, 5);
UPDATE deal SET px = 104;
SELECT px, qty, cash FROM deal;
```

**Revised output**

```text
104|5|520
```

Six shares at 103 yield 618. After the edit, five shares at 104 yield 520 without an assignment to `cash`. One stored expression keeps the arithmetic consistent across writes.

**2.** If the input quantity became NULL, what would the computed cash field show, and which original constraint would prevent that change?

Multiplication by a missing quantity yields NULL. Neither input has a required-value constraint here, so the generated expression cannot prevent the update.

**Repair to the original program, line 3**

```sql
  cash INTEGER GENERATED ALWAYS AS (px * qty)
```

Cash cannot depend on its own generated value. Multiply the two input fields for price and quantity.

### 5.8  DELETE RETURNING and ROLLBACK

Pages 125 and 126  ·  [Original program](studies/first/Study48.sql)  ·  [Revised program](studies/change/Study48.sql)

**1.** Keep the deletion by committing it.

```sql
CREATE TABLE queue(id TEXT, done INTEGER);
INSERT INTO queue VALUES ('A', 1), ('B', 0);
BEGIN;
DELETE FROM queue WHERE done = 1
RETURNING id;
COMMIT;
SELECT count(*) FROM queue;
```

**Revised output**

```text
A
1
```

Both runs report A at deletion time. Undo restores two records while commit leaves one. Reports of affected rows alone cannot tell us whether the transaction survived.

**2.** What happens to the returned identifiers and final queue size if the original deletion instead tests for a status of two?

Neither stored status equals two. No identifiers return and both records remain, even if the empty deletion is later committed.

**Repair to the original program, line 5**

```sql
RETURNING id;
```

Ask the deletion to return the identifier declared in the queue, matching the name in its definition.

### 5.9  SAVEPOINT, ROLLBACK TO and RELEASE

Pages 127 and 128  ·  [Original program](studies/first/Study49.sql)  ·  [Revised program](studies/change/Study49.sql)

**1.** Release the marker without returning to it. Remove the rollback line.

```sql
CREATE TABLE fills(qty INTEGER);
BEGIN;
INSERT INTO fills VALUES (7);
SAVEPOINT batch;
INSERT INTO fills VALUES (3);
RELEASE batch;
COMMIT;
SELECT sum(qty) FROM fills;
```

**Revised output**

```text
10
```

Both writes enter the revised total of ten. The release preserves the current state, leaving the second fill intact unless the transaction has already rewound it.

**2.** Place a second marker immediately after the three-share entry. What would reversing to this newer marker undo before any further writes?

Nothing has changed since that marker. Both original entries survive the partial rollback, so a subsequent commit can retain ten shares.

**Repair to the original program, line 6**

```sql
ROLLBACK TO batch;
```

The rollback target must match the earlier savepoint name. Locate the marker after the seven-share insert.

### 5.10  AFTER UPDATE triggers with OLD and NEW

Pages 129 and 130  ·  [Original program](studies/first/Study50.sql)  ·  [Revised program](studies/change/Study50.sql)

**1.** Log every updated row by removing the trigger condition.

```sql
CREATE TABLE book(q INTEGER);
CREATE TABLE audit(delta INTEGER);
INSERT INTO book VALUES (10), (20);
CREATE TRIGGER log_qty AFTER UPDATE ON book
BEGIN
  INSERT INTO audit VALUES (NEW.q - OLD.q);
END;
UPDATE book SET q = 20;
SELECT count(*), sum(delta) FROM audit;
```

**Revised output**

```text
2|10
```

Both rows receive an assignment, but the second quantity was already 20. The revised log counts an extra entry whose change is zero, leaving total movement at ten.

**2.** If the update instead adds five to every quantity, what are the original trigger's row count and total logged change?

Both old quantities increase, satisfying the comparison twice. Two log entries of five produce a total change of ten despite the different starting values.

**Repair to the original program, line 7**

```sql
  INSERT INTO audit VALUES (NEW.q - OLD.q);
```

Both versions of the affected row expose the field `q`. Check the spelling after the second dot.

### Chapter 5 review, pages 131 and 132

**1.** Table `t(id, fee)` declares `fee INTEGER DEFAULT 3`. Compare an insert naming just `id` with one explicitly supplying NULL for fee. Which extra constraint would reject the second insert?

The insert that omits the fee receives three. By contrast, explicit NULL stores an unknown fee because the column allows missing values. Add `NOT NULL` to its declaration to reject an explicitly missing fee while retaining the default for omitted fields.

**2.** The empty ledger receives 12, then 7, then 5 within one transaction. Place a savepoint and rollback so the commit retains the first two entries. How much does the ledger contain?

After writing seven, issue `SAVEPOINT accepted;`. Write five, then run `ROLLBACK TO accepted;` followed by `RELEASE accepted;` and `COMMIT;`. The rollback removes the last entry and preserves the earlier values. Their committed total is 19.

**3.** Order identifiers can repeat across trading dates but must be unique within each date. Write the key for `orders(day,id,qty)` and decide whether quantity belongs there.

Declare `PRIMARY KEY(day, id)` and require both fields to be present. Two reports for the same date and identifier must conflict even when their quantities differ. With quantity in the key, SQLite would let those inconsistent versions appear as separate orders.

## Chapter 6

**Window functions and frames**

### 6.1  ROW_NUMBER and window order

Pages 134 and 135  ·  [Original program](studies/first/Study51.sql)  ·  [Revised program](studies/change/Study51.sql)

**1.** Print the most recent row first. Change just the last direction.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       row_number() OVER (ORDER BY k) AS seq
FROM p ORDER BY k DESC;
```

**Revised output**

```text
4|102|4
3|98|3
2|102|2
1|100|1
```

Row four now appears at the top and still carries sequence four. Reverse display order leaves the chronological calculation intact.

**2.** What row numbers would the original window give if a filter removed the second observation before the calculation?

The remaining keys 1, 3 and 4 receive consecutive numbers 1, 2 and 3. Window numbering follows surviving rows and closes the gap.

**Repair to the original program, line 5**

```sql
       row_number() OVER (ORDER BY k) AS seq
```

Leave the numbering call empty. The window ordering supplies the information needed to assign positions.

### 6.2  LAG offsets and default values

Pages 136 and 137  ·  [Original program](studies/first/Study52.sql)  ·  [Revised program](studies/change/Study52.sql)

**1.** Look back two rows instead of one.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       lag(px, 2, -1) OVER (ORDER BY k) AS prior
FROM p ORDER BY k;
```

**Revised output**

```text
1|100|-1
2|102|-1
3|98|100
4|102|102
```

The marker now occupies two rows. Row four receives the second price of 102, which would imply a flat two-step return despite the decline and recovery in between.

**2.** Would the fallback value appear at row three if the previous price existed as a row but contained NULL?

The previous position exists, so the function retrieves its missing value. SQLite uses the fallback when the requested position falls outside the available history.

**Repair to the original program, line 5**

```sql
       lag(px, 1, -1) OVER (ORDER BY k) AS prior
```

Price, offset and fallback fill all three available argument slots. Remove the extra number after the marker.

### 6.3  LEAD and reverse window order

Pages 138 and 139  ·  [Original program](studies/first/Study53.sql)  ·  [Revised program](studies/change/Study53.sql)

**1.** Reverse the ordering inside the window and retain the original output order.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       lead(px) OVER (ORDER BY k DESC) - px AS move
FROM p ORDER BY k;
```

**Revised output**

```text
1|100|
2|102|-2
3|98|4
4|102|-4
```

The unavailable comparison moves from the last date to the first. On row two the reversed window now computes the old price minus the current one. The meaning of next depends on the window order.

**2.** Which observation has the largest positive move to the next price, and why is the last observation absent from that comparison?

Row three gains four as 98 recovers to 102. Without a successor in the sample, row four has no measured forward change.

**Repair to the original program, line 5**

```sql
       lead(px) OVER (ORDER BY k) - px AS move
```

Name the field that should come from the next row before subtracting the present closing price.

### 6.4  Cumulative sums with PARTITION BY

Pages 140 and 141  ·  [Original program](studies/first/Study54.sql)  ·  [Revised program](studies/change/Study54.sql)

**1.** Accumulate across every row by dropping the partition.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       sum(px) OVER (
         ORDER BY k
       ) AS running
FROM p ORDER BY k;
```

**Revised output**

```text
1|100|100
2|102|202
3|98|300
4|102|402
```

Row three once added 98 to the first observation alone. It now includes row two as well, reaching 300. Market panels often use the instrument identifier as the partition key.

**2.** Predict the running totals if the partition key becomes `k % 3` and the original chronological ordering stays intact.

Keys one and four share remainder one and accumulate to 202. The sequence of printed totals is 100, 102, 98 and 202.

**Repair to the original program, line 6**

```sql
         PARTITION BY k % 2 ORDER BY k
```

Attach the alternating key to `PARTITION BY`. Reserve `ON` for conditions such as join matches.

### 6.5  Ties in RANK and DENSE_RANK

Pages 142 and 143  ·  [Original program](studies/first/Study55.sql)  ·  [Revised program](studies/change/Study55.sql)

**1.** Give the next distinct price the next consecutive position.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       dense_rank() OVER (ORDER BY px DESC) AS place
FROM p ORDER BY px DESC, k;
```

**Revised output**

```text
2|102|1
4|102|1
1|100|2
3|98|3
```

Both closes of 102 occupy first place. The price of 100 moves from third to second because the revised ranking counts the higher level once.

**2.** What happens to the tie at 102 if `k` becomes a second ascending key inside the original ranking window?

Different time keys separate the two prices into distinct peer groups. Row two now ranks first, followed by row four in second place.

**Repair to the original program, line 5**

```sql
       rank() OVER (ORDER BY px DESC) AS place
```

Ranks derive from the sorting expression inside the window. Keep the ranking function's argument list empty.

### 6.6  Named windows with WINDOW

Pages 144 and 145  ·  [Original program](studies/first/Study56.sql)  ·  [Revised program](studies/change/Study56.sql)

**1.** Order by price with time as the tie break.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k,
       lag(px) OVER w AS prior,
       lead(px) OVER w AS following
FROM p
WINDOW w AS (ORDER BY px, k)
ORDER BY k;
```

**Revised output**

```text
1|98|102
2|100|102
3||100
4|102|
```

Both neighboring values now describe the sorted price list. The third observation is its lowest member and loses its predecessor, even though its date still appears third on the page.

**2.** Which observation in chronological order has equal values on both sides? Give those neighbors and the price between them.

Row three has the same price of 102 on either side. Its own price of 98 marks a decline followed by recovery.

**Repair to the original program, line 5**

```sql
       lag(px) OVER w AS prior,
```

Reuse the declared window name for the backward lookup so both directions share one ordering.

### 6.7  ROWS BETWEEN and PRECEDING

Pages 146 and 147  ·  [Original program](studies/first/Study57.sql)  ·  [Revised program](studies/change/Study57.sql)

**1.** End the frame one position earlier.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px, avg(px) OVER (
  ORDER BY k
  ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING
) AS m
FROM p ORDER BY k;
```

**Revised output**

```text
1|100|
2|102|100.0
3|98|101.0
4|102|100.0
```

The first average disappears because no history precedes the first row. Row three now shows 101 from the first two closes, before the observation at 98 enters the history.

**2.** How can the original three-row average remain missing until three closes have arrived, even when shorter histories are available?

Compute `count(px)` over the same frame and return the average through CASE when that count reaches three. Earlier frames then yield NULL.

**Repair to the original program, line 6**

```sql
  ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
```

Use a positive distance with `PRECEDING`. The keyword already specifies which direction to move.

### 6.8  Peer groups in RANGE and ROWS

Pages 148 and 149  ·  [Original program](studies/first/Study58.sql)  ·  [Revised program](studies/change/Study58.sql)

**1.** Advance the frame one row at a time.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT px, count(*) OVER (
  ORDER BY px
  ROWS BETWEEN UNBOUNDED PRECEDING
            AND CURRENT ROW
) AS n
FROM p ORDER BY px, n;
```

**Revised output**

```text
98|1
100|2
102|3
102|4
```

The two observations of 102 both see four rows with `RANGE`. Their counts become three and four with `ROWS`. Neither count identifies which date came first among ties.

**2.** Would adding a second unique ordering key to the original range frame change the two equal-price counts? Explain your reasoning.

Yes. Peer equality requires agreement on every ordering key. Distinct time keys separate the two closes, so their counts advance from three to four.

**Repair to the original program, line 6**

```sql
  RANGE BETWEEN UNBOUNDED PRECEDING
```

The frame needs one range introducer followed by its lower boundary. Remove the repeated keyword.

### 6.9  LAST_VALUE and UNBOUNDED FOLLOWING

Pages 150 and 151  ·  [Original program](studies/first/Study59.sql)  ·  [Revised program](studies/change/Study59.sql)

**1.** Extend the frame through the last observation.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px,
       last_value(px) OVER (
         ORDER BY k
         ROWS BETWEEN UNBOUNDED PRECEDING
         AND UNBOUNDED FOLLOWING
       ) AS last_px
FROM p ORDER BY k;
```

**Revised output**

```text
1|100|102
2|102|102
3|98|102
4|102|102
```

Every observation now reports 102, the final close. The extended frame suits a retrospective comparison. It would expose future information if a historical decision read it.

**2.** Keep the original chronological frame but retrieve its first value at every row. Which function and repeated number should appear?

Use `first_value(px)` with the existing window. Each frame begins at the earliest key, so all four rows show the opening value of 100.

**Repair to the original program, line 5**

```sql
       last_value(px) OVER (
```

Supply the closing-price expression whose value the function should read at the end of each frame.

### 6.10  Frame exclusion with EXCLUDE CURRENT ROW

Pages 152 and 153  ·  [Original program](studies/first/Study60.sql)  ·  [Revised program](studies/change/Study60.sql)

**1.** Remove the exclusion clause and allow the center to influence its own benchmark.

```sql
WITH p(k, px) AS (
  VALUES (1, 100), (2, 102), (3, 98), (4, 102)
)
SELECT k, px, avg(px) OVER (
  ORDER BY k
  ROWS BETWEEN 1 PRECEDING AND 1 FOLLOWING
) AS neighbors
FROM p ORDER BY k;
```

**Revised output**

```text
1|100|101.0
2|102|100.0
3|98|100.666666666667
4|102|100.0
```

The low at row three originally faced a benchmark of 102 from the two neighbors. When 98 enters its own benchmark, the mean falls to about 100.67. Both calculations need the next observation before they can be used.

**2.** What are the neighborhood sizes at the two endpoints after excluding the center, and which prices enter each remaining average?

Each endpoint has a single available neighbor. The first uses 102 from row two and the last uses 98 from row three.

**Repair to the original program, line 7**

```sql
  EXCLUDE CURRENT ROW
```

Exclude the current observation from the neighborhood. SQLite needs a supported frame exclusion after this keyword.

### Chapter 6 review, pages 154 and 155

**1.** Prices ordered by time are 20, 24, 21 and 28. Trace `lag(px,2) OVER (ORDER BY k)` and compute the last two available changes from that reference.

The first two positions have no observation two steps earlier and receive NULL. Rows three and four look back to 20 and 24. Their closes of 21 and 28 give changes of one and four over overlapping intervals.

**2.** Three instruments finish a session with returns of 4%, 4% and 1%. Predict the descending values of `rank` and `dense_rank`. Which function separates the tied leaders if the desk needs one name?

The ordinary ranks are 1, 1 and 3. Dense ranks are 1, 1 and 2. Choose `row_number() OVER (ORDER BY ret DESC, id)` for a single winner, with a unique identifier determining which tied instrument comes first.

**3.** Given `p(k,px)` with chronological keys and prices 5, 9 and 4, specify the frame that averages up to two previous rows without the current one. Predict all three averages.

Use `ROWS BETWEEN 2 PRECEDING AND 1 PRECEDING` after the window's `ORDER BY k`. With no earlier rows the first frame yields NULL. Row two sees one observation at five, and row three averages five and nine to give seven.

## Chapter 7

**Dates, timestamps and intervals**

### 7.1  Lexical order of date strings

Pages 157 and 158  ·  [Original program](studies/first/Study61.sql)  ·  [Revised program](studies/change/Study61.sql)

**1.** Drop the leading zero from the February month field.

```sql
WITH bars(day, px) AS (
  VALUES ('2027-2-01', 100),
         ('2027-10-01', 103)
)
SELECT day, px FROM bars
ORDER BY day;
```

**Revised output**

```text
2027-10-01|103
2027-2-01|100
```

October now comes first because the character 1 precedes 2. Text comparison follows the digits it sees. Fixed-width dates avoid this reversal across single-digit and two-digit months.

**2.** Would storing both dates with the day first still preserve chronological order if the sample spanned different days and months?

Day-first text sorts by day number before comparing months. February 28 would follow March 1 within a year despite occurring earlier.

**Repair to the original program, line 6**

```sql
ORDER BY day;
```

Sort by the date field declared in the bars expression. No separate sorting key was created.

### 7.2  Order of date() modifiers

Pages 159 and 160  ·  [Original program](studies/first/Study62.sql)  ·  [Revised program](studies/change/Study62.sql)

**1.** Subtract a day before moving to the start of the month.

```sql
WITH report(day) AS (
  VALUES ('2028-03-16')
)
SELECT day,
       date(day, '-1 day', 'start of month')
FROM report;
```

**Revised output**

```text
2028-03-16|2028-03-01
```

The first order reaches February 29 in a leap year. Subtraction from March 16 stays in March, so the second order produces March 1. Modifier order defines the reporting cutoff.

**2.** How would you retrieve the first calendar day of the month after this report, regardless of its original day number?

Apply `date(day, 'start of month', '+1 month')`. March 1 provides a safe starting date for the monthly shift, which yields April 1.

**Repair to the original program, line 5**

```sql
       date(day, 'start of month', '-1 day')
```

Pass the reporting date named by the temporary query to the first argument of the calendar function.

### 7.3  Weekday offsets in date()

Pages 161 and 162  ·  [Original program](studies/first/Study63.sql)  ·  [Revised program](studies/change/Study63.sql)

**1.** Require a Monday after the given day, including when that day is already Monday.

```sql
WITH d(day) AS (
  VALUES ('2027-01-03'), ('2027-01-04')
)
SELECT day, date(day, '+1 day', 'weekday 1')
FROM d ORDER BY day;
```

**Revised output**

```text
2027-01-03|2027-01-04
2027-01-04|2027-01-11
```

Sunday still maps to January 4. Monday now maps to January 11 because the preliminary step has moved the search beyond the original match. Holiday handling needs an exchange calendar.

**2.** What date would the modifier `'weekday 0'` return for each original input when applied without an extra one-day step?

Sunday January 3 is already a match and remains unchanged. Monday January 4 advances six days to Sunday January 10.

**Repair to the original program, line 5**

```sql
FROM d ORDER BY day;
```

This result has two output columns. Sort by the day name to avoid relying on an invalid ordinal.

### 7.4  Unix timestamps with datetime()

Pages 163 and 164  ·  [Original program](studies/first/Study64.sql)  ·  [Revised program](studies/change/Study64.sql)

**1.** Scale the number to seconds before the conversion.

```sql
WITH feed(stamp) AS (
  VALUES (1700000000000)
)
SELECT stamp,
   coalesce(datetime(stamp / 1000, 'unixepoch'), 'bad')
FROM feed;
```

**Revised output**

```text
1700000000000|2023-11-14 22:13:20
```

The original seconds count lies beyond the supported calendar and the fallback reports bad. Once scaled, the timestamp resolves to November 2023 in UTC. Integer division discards any residual milliseconds.

**2.** Suppose the feed adds 250 milliseconds to the stamp. Which divisor would preserve fractional seconds before the display function is applied?

Divide by `1000.0` to keep a fractional second in the numeric result. Whole-second displays may still conceal those extra 250 milliseconds.

**Repair to the original program, line 4**

```sql
SELECT stamp,
```

The feed names one timestamp field in the singular. Preserve that name in the first projected column.

### 7.5  Elapsed time with julianday()

Pages 165 and 166  ·  [Original program](studies/first/Study65.sql)  ·  [Revised program](studies/change/Study65.sql)

**1.** Express the interval in seconds by changing the daily conversion factor.

```sql
WITH times(t0, t1) AS (
  VALUES ('2027-01-04 23:59:30',
          '2027-01-05 00:01:00')
)
SELECT round((julianday(t1) - julianday(t0))
             * 86400, 3) FROM times;
```

**Revised output**

```text
90.0
```

Across midnight, the elapsed minute and a half converts to 90 seconds. We round away small floating point errors before display. Integer timestamps in a known unit suit finer execution data.

**2.** If both timestamps were read as times alone, what date information would the elapsed-time calculation lose at the midnight crossing?

Both clock readings would share an implied date. The result would become negative, missing the extra day between the late start and early finish.

**Repair to the original program, line 5**

```sql
SELECT round((julianday(t1) - julianday(t0))
```

The second instant is labeled `t1`. Subtract the starting day count from its corresponding day count.

### 7.6  UTC offsets and timestamp order

Pages 167 and 168  ·  [Original program](studies/first/Study66.sql)  ·  [Revised program](studies/change/Study66.sql)

**1.** Sort by the raw timestamp text.

```sql
WITH quotes(at_time) AS (
  VALUES ('2027-01-04 10:00:00+01:00'),
         ('2027-01-04 09:30:00Z')
)
SELECT at_time, datetime(at_time)
FROM quotes
ORDER BY at_time;
```

**Revised output**

```text
2027-01-04 09:30:00Z|2027-01-04 09:30:00
2027-01-04 10:00:00+01:00|2027-01-04 09:00:00
```

The quote stamped 10:00 at an offset of plus one hour arrived at 09:00 UTC. Its raw text sorts after 09:30, flipping the order of the two observations.

**2.** What would a timestamp ending in `Z` contribute to the conversion, and which original observation already uses this convention?

The suffix indicates UTC and requires no offset adjustment. Since the second quote already uses that form, its normalized clock still reads 09:30.

**Repair to the original program, line 5**

```sql
SELECT at_time, datetime(at_time)
```

Normalize the time field declared beside the quotes query before displaying its UTC representation.

### 7.7  Calendar keys with strftime()

Pages 169 and 170  ·  [Original program](studies/first/Study67.sql)  ·  [Revised program](studies/change/Study67.sql)

**1.** Preserve the year before the month in the bucket key.

```sql
WITH flows(day, n) AS (
  VALUES ('2026-01-15', 40), ('2027-01-15', 70)
)
SELECT strftime('%Y-%m', day) AS bucket, sum(n)
FROM flows
GROUP BY bucket ORDER BY bucket;
```

**Revised output**

```text
2026-01|40
2027-01|70
```

The January total of 110 splits into 40 and 70 in separate periods. January observations across years can inform a seasonal study. Monthly accounting needs the year as well.

**2.** Suppose a February 2027 flow of 20 arrives. How would the original monthly key divide the updated totals?

January keeps its combined 110 across the two years. February appears as a separate group with 20 because the month number differs.

**Repair to the original program, line 6**

```sql
GROUP BY bucket ORDER BY bucket;
```

Reuse the calendar bucket alias as the grouping field so that each sum covers the intended month.

### 7.8  Time predicates and LIMIT 1

Pages 171 and 172  ·  [Original program](studies/first/Study68.sql)  ·  [Revised program](studies/change/Study68.sql)

**1.** Assume the decision precedes the processing of releases at the same timestamp.

```sql
WITH releases(known, value) AS (
  VALUES ('09:00', 11), ('11:30', 15), ('15:00', 12)
)
SELECT known, value
FROM releases
WHERE known < '11:30'
ORDER BY known DESC LIMIT 1;
```

**Revised output**

```text
09:00|11
```

The report at 11:30 becomes ineligible and the query falls back to 09:00. Even if the request runs after the session, neither test lets the later value of 12 enter the report.

**2.** If the clock cutoff moves to 08:45 and the original ordering is retained, what does the query return?

No version has arrived by that time. The filter leaves zero rows, and a limit of one cannot manufacture a missing release.

**Repair to the original program, line 7**

```sql
ORDER BY known DESC LIMIT 1;
```

The release record identifies availability as `known`. Sort that clock in descending order before taking one result.

### 7.9  Half-open intervals with LEAD

Pages 173 and 174  ·  [Original program](studies/first/Study69.sql)  ·  [Revised program](studies/change/Study69.sql)

**1.** Include the right boundary of each interval and count matches at timestamp four.

```sql
WITH v(k, px) AS (
  VALUES (1, 100), (4, 101), (7, 99)
), spans AS (
  SELECT k, px, lead(k, 1, 99) OVER (ORDER BY k) AS e
  FROM v
)
SELECT k, px FROM spans
WHERE k <= 4 AND 4 <= e
ORDER BY k;
```

**Revised output**

```text
1|100
4|101
```

Two versions now claim the same instant, so a join at time four would double the record. The original half-open intervals assign that instant to the new quote. Here 99 marks the study horizon.

**2.** What happens at time 99 with the original half-open intervals, and why might that endpoint deserve a separate parameter?

The last interval ends before 99, leaving that instant without coverage. Explicit study boundaries make the assumed end of validity explicit.

**Repair to the original program, line 4**

```sql
  SELECT k, px, lead(k, 1, 99) OVER (ORDER BY k) AS e
```

The next interval boundary comes from the time key. Look ahead in that column rather than an undeclared count.

### 7.10  Time keys in WHERE and ORDER BY

Pages 175 and 176  ·  [Original program](studies/first/Study70.sql)  ·  [Revised program](studies/change/Study70.sql)

**1.** Choose the largest event time among records already received.

```sql
WITH tape(event, receipt, px) AS (
  VALUES (1, 1, 100), (3, 3, 102),
         (2, 4, 101), (5, 6, 105)
)
SELECT event, receipt, px
FROM tape WHERE receipt <= 4
ORDER BY event DESC LIMIT 1;
```

**Revised output**

```text
3|3|102
```

The late record for event two arrives last but describes an older price. Among eligible records, event three supplies the freshest state. Neither calculation can use event five before its message arrives.

**2.** Would moving the receipt cutoff from four to five change the eligible trades? Explain using the two timestamps on the final record.

Event five already occurred by the later cutoff, yet its receipt is six. No additional message qualifies when the receipt threshold becomes five.

**Repair to the original program, line 6**

```sql
FROM tape WHERE receipt <= 4
```

Use the relation defined at the start of this statement. Its receipt field sets the eligibility cutoff.

### Chapter 7 review, pages 177 and 178

**1.** The log records `'2027-01-04 10:30:00+02:00'` and `'2027-01-04 09:00:00Z'`. Which event happened first, and which ordering expression would put rows in that sequence if the column is called `stamp`?

The first event translates to 08:30 UTC, half an hour before the other event. Use `ORDER BY datetime(stamp)` to normalize the clock offsets before comparison. Raw text order would put the 09:00 entry ahead of the earlier instant.

**2.** The estimate arrived at 08:15, changed at 10:20 and changed again at 14:05. Decisions run before processing same-minute updates. Construct the time predicate and ordering that retrieve the estimate available at 10:20.

With fixed-width timestamps on one date, use `WHERE known < '10:20' ORDER BY known DESC LIMIT 1`. That leaves the 08:15 version. The strict comparison excludes the update at 10:20 and the clock rules out 14:05 before sorting starts.

**3.** How would you recover the last calendar day of February from `'2028-03-19'` using SQLite date modifiers? Give the result and explain what reversing those modifiers would do.

The expression `date('2028-03-19', 'start of month', '-1 day')` reaches March 1 before stepping back to February 29. With the modifiers reversed, the first step reaches March 18 and the second moves that date back to March 1.

## Chapter 8

**Recursion, JSON and indexes**

### 8.1  WITH RECURSIVE and stop conditions

Pages 180 and 181  ·  [Original program](studies/first/Study71.sql)  ·  [Revised program](studies/change/Study71.sql)

**1.** Allow the branch to run when its input is four.

```sql
WITH RECURSIVE horizon(k) AS (
  SELECT 1
  UNION ALL
  SELECT k + 1 FROM horizon WHERE k <= 4
)
SELECT k FROM horizon ORDER BY k;
```

**Revised output**

```text
1
2
3
4
5
```

The revised sequence includes five because the comparison applies to the input of the increment. Without a stopping rule, this forecast grid could keep expanding.

**2.** If the anchor starts at six while the original test remains unchanged, what sequence will the recursive query produce?

The anchor emits six before any recursive condition runs. Six fails the continuation test, so the result contains just its starting row.

**Repair to the original program, line 4**

```sql
  SELECT k + 1 FROM horizon WHERE k < 4
```

The recursive state contains one counter named `k`. Its current value controls whether another step can begin.

### 8.2  State columns in recursive CTEs

Pages 182 and 183  ·  [Original program](studies/first/Study72.sql)  ·  [Revised program](studies/change/Study72.sql)

**1.** Credit a fixed ten units at each step.

```sql
WITH RECURSIVE path(k, wealth) AS (
  VALUES (0, 100.0)
  UNION ALL
  SELECT k + 1, wealth + 10
  FROM path WHERE k < 3
)
SELECT k, round(wealth, 2) FROM path ORDER BY k;
```

**Revised output**

```text
0|100.0
1|110.0
2|120.0
3|130.0
```

The first credit agrees at 110. Compound growth ends at 133.10 because later credits apply to earlier gains. Fixed credits leave the final account at 130.

**2.** Suppose the initial balance doubles and the rate stays fixed. What final balance and absolute gain should the original recursion report?

Three increases of ten percent turn 200 into 266.20. The gain doubles to 66.20 because each step scales with the previous balance.

**Repair to the original program, line 4**

```sql
  SELECT k + 1, wealth * 1.1
```

Use the balance field declared by the recursive expression after the step number. Its name is `wealth`.

### 8.3  Recursive joins and cycle control

Pages 184 and 185  ·  [Original program](studies/first/Study73.sql)  ·  [Revised program](studies/change/Study73.sql)

**1.** Start the traversal at ETF and add a back edge from A to ETF.

```sql
WITH RECURSIVE edge(parent, child) AS (
  VALUES ('Fund','ETF'), ('ETF','A'), ('ETF','B'),
         ('A','ETF')
), reach(id) AS (
  VALUES ('ETF')
  UNION
  SELECT e.child FROM reach r
  JOIN edge e ON e.parent = r.id
)
SELECT id FROM reach ORDER BY id;
```

**Revised output**

```text
A
B
ETF
```

Fund disappears because the traversal now starts below it. The cycle terminates when ETF appears again. With a depth field, later visits would become distinct and require a separate cycle guard.

**2.** Suppose Fund also holds A through a separate edge. How often would the original traversal list A and why?

Two routes reach the same name, but the recursive union retains one copy. Distinct route counts would require additional information about each path.

**Repair to the original program, line 3**

```sql
), reach(id) AS (
```

Each traversal branch returns one identifier. Declare a single output name unless both branches also supply a count.

### 8.4  Array elements with json_each()

Pages 186 and 187  ·  [Original program](studies/first/Study74.sql)  ·  [Revised program](studies/change/Study74.sql)

**1.** Start at index one to skip the first event.

```sql
WITH batches(payload) AS (
  VALUES ('[20,5,15]')
)
SELECT j.key, j.value
FROM batches b, json_each(b.payload) AS j
WHERE j.key >= 1
ORDER BY j.key;
```

**Revised output**

```text
1|5
2|15
```

The 20-share event at index zero falls out. Its successors retain indices one and two because the filter acts on the expanded rows. This example requires SQLite's JSON functions.

**2.** What happens to the number of expanded rows if the array contains `[20,null,15]` instead of three known sizes?

Three array positions still exist. The middle item yields SQL NULL, so counting rows gives three while counting known values gives two.

**Repair to the original program, line 4**

```sql
SELECT j.key, j.value
```

Read the array item from the JSON iterator's value field. Position and contents occupy separate columns.

### 8.5  JSON paths with json_extract()

Pages 188 and 189  ·  [Original program](studies/first/Study75.sql)  ·  [Revised program](studies/change/Study75.sql)

**1.** Look up a missing last-trade field in both expressions.

```sql
WITH raw(doc) AS (
  VALUES ('{"bid":101,"ask":103}')
)
SELECT json_extract(doc, '$.last'),
       typeof(json_extract(doc, '$.last'))
FROM raw;
```

**Revised output**

```text
|null
```

The numeric bid arrives as an integer. Missing paths give SQL NULL, which also occurs for an explicit JSON null. Inspect `json_type` when that distinction matters.

**2.** Read both properties from the original message. What expression calculates the quoted spread without copying either price into the query?

Subtract `json_extract(doc, '$.bid')` from `json_extract(doc, '$.ask')`. The displayed offer of 103 exceeds the bid of 101 by two price units.

**Repair to the original program, line 4**

```sql
SELECT json_extract(doc, '$.bid'),
```

JSON paths begin at the root marker. Add a dot before the property name to descend into the object.

### 8.6  Partial unique indexes with WHERE

Pages 190 and 191  ·  [Original program](studies/first/Study76.sql)  ·  [Revised program](studies/change/Study76.sql)

**1.** Apply uniqueness to all rows by removing the index predicate.

```sql
CREATE TABLE orders(id TEXT, live INTEGER);
CREATE UNIQUE INDEX one_live ON orders(id);
INSERT OR IGNORE INTO orders VALUES
  ('A', 0), ('A', 0), ('A', 1), ('A', 1);
SELECT live, count(*) FROM orders
GROUP BY live ORDER BY live;
```

**Revised output**

```text
0|1
```

Both closed rows and one live row originally survive. With a global rule the first closed record blocks every later version, including the open order.

**2.** After closing the existing live order, could another live order with the same identifier enter the original table?

Yes. Once the former order no longer satisfies the predicate, it leaves the unique index and frees that identifier for reuse.

**Repair to the original program, line 3**

```sql
WHERE live = 1;
```

Check which flag the order table uses for live rows. The partial index predicate shares that table's namespace.

### 8.7  Expression indexes on text functions

Pages 192 and 193  ·  [Original program](studies/first/Study77.sql)  ·  [Revised program](studies/change/Study77.sql)

**1.** Keep case normalization but allow spaces to distinguish codes.

```sql
CREATE TABLE assets(code TEXT);
CREATE UNIQUE INDEX symbols
ON assets(upper(code));
INSERT OR IGNORE INTO assets VALUES
  ('AB'), ('ab'), (' AB ');
SELECT count(*) FROM assets;
```

**Revised output**

```text
2
```

The original rule treats three spellings as one. Without trimming, the space-padded identifier survives beside AB. SQLite's built-in uppercase conversion covers ASCII letters in this example.

**2.** Would the original index combine `'A B'` with `'AB'`? Specify which part of the text survives both transformations.

No. The internal space survives because trimming affects the ends and uppercase conversion changes letters. Both normalized keys remain distinct.

**Repair to the original program, line 3**

```sql
ON assets(upper(trim(code)));
```

Uppercase conversion takes one text expression. Nest the space-removal function inside that expression before changing case.

### 8.8  Type enforcement in STRICT tables

Pages 194 and 195  ·  [Original program](studies/first/Study78.sql)  ·  [Revised program](studies/change/Study78.sql)

**1.** Drop strict mode and replace the numeric text with a vendor marker.

```sql
CREATE TABLE trades(q INTEGER);
INSERT INTO trades VALUES (7), ('n/a');
SELECT q, typeof(q)
FROM trades
ORDER BY q;
```

**Revised output**

```text
7|integer
n/a|text
```

Both initial entries store as integers because the text 12 converts without loss. Once the table permits mixed storage, the marker survives as text. Strict mode would reject it as incompatible with the column.

**2.** What storage type should the original strict integer column assign to a numeric value of `12.0` if the insertion succeeds?

Twelve has an exact integer representation. SQLite can convert the real input without loss and retain it with the integer storage class.

**Repair to the original program, line 1**

```sql
CREATE TABLE trades(q INTEGER) STRICT;
```

Strict SQLite tables accept a limited set of declared types. Use the supported whole-number name for quantities.

### 8.9  COLLATE BINARY and NOCASE

Pages 196 and 197  ·  [Original program](studies/first/Study79.sql)  ·  [Revised program](studies/change/Study79.sql)

**1.** Count identifiers with case-insensitive ASCII comparison.

```sql
WITH ids(code) AS (
  VALUES ('AAA'), ('aaa'), ('BBB')
)
SELECT count(DISTINCT code COLLATE NOCASE)
FROM ids;
```

**Revised output**

```text
2
```

The count drops from three to two because the first pair shares a spelling after case folding. Both source rows are still present. The collation changed the equality test used by the aggregate.

**2.** How many distinct identifiers would remain if an additional row contained lowercase bbb and the case-sensitive rule stayed in force?

Four distinct spellings remain because bbb differs from BBB and the two earlier versions of AAA already occupy separate entries.

**Repair to the original program, line 4**

```sql
SELECT count(DISTINCT code COLLATE BINARY)
```

Spell out the bytewise collation name. SQLite looks up a registered comparison rule for the supplied identifier.

### 8.10  Index access in EXPLAIN QUERY PLAN

Pages 198 and 199  ·  [Original program](studies/first/Study80.sql)  ·  [Revised program](studies/change/Study80.sql)

**1.** Wrap the key in an arithmetic expression with the same value.

```sql
CREATE TABLE price(k INTEGER, px INTEGER);
CREATE INDEX lookup ON price(k, px);
EXPLAIN QUERY PLAN
SELECT px FROM price WHERE k + 0 = 17;
```

**Revised output**

```text
QUERY PLAN
`--SCAN price
```

The direct key test allows a search with a covering index. SQLite's plan for the expression scans the sample table here. Engine versions and statistics can change the plan, so inspect it on the target database.

**2.** Where would you look in the original plan for evidence that SQLite can obtain the price without reading the table row?

Look for the covering index description. The search key and returned price both appear in the index, allowing SQLite to answer from its entries.

**Repair to the original program, line 4**

```sql
SELECT px FROM price WHERE k = 17;
```

Keep the lookup condition on the field leading the index. The table stores that key as `k`.

### Chapter 8 review, pages 200 and 201

**1.** Our recursive CTE starts from `k = 2` and adds three while the input satisfies `k < 10`. Trace the emitted values and adjust the predicate to prevent any value above ten.

The seed two produces five, then eight, then eleven. Eight passed the test even though the next value exceeded ten. Use `WHERE k + 3 <= 10` to test what the branch would emit, leaving two, five and eight.

**2.** Two executions share an identifier after normalization. Codes appear as `'x1'` and `' X1 '`. Write a unique expression index for `trade(code)` on a new empty table and explain which insert would conflict.

Use `CREATE UNIQUE INDEX normalized ON trade(upper(trim(code)));` before loading either record. Both strings map to X1 after trimming spaces and converting ASCII case. Whichever arrives second conflicts with the first even though their original text differs.

**3.** The JSON message contains the array `[8,14,3]`. Write a query to read the second element using `json_each` and explain why the same filter could pick a different trade in a reordered payload.

Write `SELECT value FROM json_each('[8,14,3]') WHERE key = 1;`. The position count begins at zero, placing fourteen at index one. Each array index identifies a location in this particular message. Stable trade identity requires a separate field that travels with the record.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  9.1 CREATE TABLE and INSERT INTO

Exercise on page 203  ·  Solution on page 230

Try to insert `ALFA` again. How many assets remain? What key could distinguish instruments that share a symbol?

Run the statements separately at the prompt. The primary key prevents a second `ALFA`, so the insert fails and the count stays at three. Where symbols recur, assign each instrument a distinct identifier and store its symbol alongside it.

```sql
INSERT INTO asset(symbol) VALUES ('ALFA');
SELECT COUNT(*) FROM asset;
```

### Exercise 2  9.3 WHERE, ORDER BY and LIMIT

Exercise on page 206  ·  Solution on page 230

Move the first eligible day to January 6. Which row slips back into the result if you remove the parentheses around the volume test?

The ungrouped test admits ALFA on January 5. Because `AND` binds more tightly than `OR`, missing volume suffices on its own. Restore the parentheses around the two alternatives to keep both subject to the date limits.

```sql
SELECT symbol, day FROM bar
WHERE symbol IN ('ALFA', 'BETA')
  AND day >= '2027-01-06'
  AND day < '2027-01-08'
  AND vol >= 200 OR vol IS NULL
ORDER BY day DESC, symbol LIMIT 3;
```

### Exercise 3  9.4 CASE expressions and NULL comparisons

Exercise on page 207  ·  Solution on page 231

Display zero wherever ALFA volume is missing. Which dates now look alike, and how would that replacement affect the mean?

January 5 and 6 both display zero. One zero stands in for an unknown volume. The vendor reported the other. Across the four displayed values, 400 shares give a mean of 100. Restrict the denominator to the three known values and the mean rises to 133.33 shares to two decimal places.

```sql
SELECT day, COALESCE(vol, 0) AS shown
FROM bar WHERE symbol = 'ALFA'
ORDER BY day;
```

### Exercise 4  9.5 GROUP BY and aggregate functions

Exercise on page 209  ·  Solution on page 231

Add a count of days with positive volume to each group. Preserve every row used for the other measures.

Place the expression below in the `SELECT` list with a comma between it and its neighbor. Each positive observation contributes one. All other rows contribute zero. ALFA has two positive days and BETA has three.

```sql
SUM(CASE WHEN vol > 0 THEN 1 ELSE 0 END)
  AS positive_days
```

### Exercise 5  9.6 LEFT JOIN and aggregate counts

Exercise on page 210  ·  Solution on page 232

Count matching closes on January 5 alone. Keep an entry for each instrument in the catalog.

The date belongs in `ON` so that unmatched instruments survive. ALFA returns one despite the missing volume because its date is present. BETA and GAMA return zero because neither has a close that day.

```sql
SELECT a.symbol, COUNT(b.day) AS n
FROM asset AS a LEFT JOIN bar AS b
  ON a.symbol = b.symbol
 AND b.day = '2027-01-05'
GROUP BY a.symbol ORDER BY a.symbol;
```

### Exercise 6  9.8 UNION ALL and duplicate detection

Exercise on page 212  ·  Solution on page 232

Use `EXCEPT` to identify catalog symbols without any close. Why does this check miss a gap in BETA?

GAMA remains after we remove the symbols that occur in `bar`. Even one close would remove BETA from the result. Detect the missing January 5 observation by comparing expected and recorded pairs of symbol and date.

```sql
SELECT symbol FROM asset
EXCEPT
SELECT symbol FROM bar;
```

### Exercise 7  9.10 Window aggregates over prior rows

Exercise on page 215  ·  Solution on page 233

Reconstruct the prior mean for BETA on January 7. Does the window cover the two preceding sessions on the exercise calendar?

BETA closed at 4,900 cents on January 6 and 5,000 on January 4. Their mean is 4,950 cents. BETA has no observation on January 5, so the two rows fail a rule requiring the two preceding sessions. Check the dates against the calendar before accepting the mean.

```sql
SELECT day, px FROM bar
WHERE symbol = 'BETA' AND day < '2027-01-07'
ORDER BY day DESC LIMIT 2;
```

### Exercise 8  9.12 Recursive CTEs with ROW_NUMBER

Exercise on page 217  ·  Solution on page 233

Run the recursive balance calculation for BETA. What path does an initial 100 follow, and why does the recursion stop?

Replace the source line inside `steps` with the one below. As the price falls from 5,000 to 4,900 cents and stays there, the balances read 100, 98 and 98 on January 4, 6 and 7. Each pass seeks the next row number. Row three has no successor.

```sql
FROM returns WHERE symbol = 'BETA'
```

### Exercise 9  9.14 Correlated timestamp lookups

Exercise on page 220  ·  Solution on page 233

Move the January 6 cutoff to 09:00. Compare a decision that includes the release at that instant with one taken before it is processed.

The inclusive test selects the new volume of 80. Change `<=` to `<` and the latest eligible release becomes the January 5 record, whose volume is `NULL`. Both comparisons use the same clock.

```sql
SELECT vol FROM revision
WHERE symbol = 'ALFA' AND day = '2027-01-05'
  AND known <= '2027-01-06 09:00'
ORDER BY known DESC LIMIT 1;
```

### Exercise 10  9.15 CREATE INDEX and query plans

Exercise on page 221  ·  Solution on page 234

Compare the query plans for extracting the year and month and for testing a range of dates. Keep the `by_day` index in place.

Both filters select seven rows. SQLite may scan the index to evaluate the prefix expression. With the range, it can search between two bounds on the first index column. Look for `SCAN` and `SEARCH` in your plans. Versions and statistics can affect the choice.

```sql
EXPLAIN QUERY PLAN
SELECT symbol, px FROM bar
WHERE substr(day, 1, 7) = '2027-01';
EXPLAIN QUERY PLAN
SELECT symbol, px FROM bar
WHERE day >= '2027-01-01'
  AND day < '2027-02-01';
```

### Exercise 11  9.17 Parent and child table definitions

Exercise on page 224  ·  Solution on page 234

Join the orders to their fills before grouping. What quantity would a sum of the ALFA order sizes suggest?

Tickets X and Y each bring back the same request for 40 shares. Their joined rows would give 80 requested, while the two fills sum to 10 plus 30, or 40. Aggregate the fills by order before attaching the requested size.

```sql
SELECT o.id, f.ticket, o.wanted, f.qty
FROM orders AS o JOIN fill AS f
  ON o.id = f.oid
ORDER BY o.id, f.ticket;
```

### Exercise 12  9.19 SQL assertions within transactions

Exercise on page 226  ·  Solution on page 235

Test the report for repeated order identifiers and for missing orders. Could a comparison of row counts detect both faults together?

Neither query returns a row. One looks for a key appearing more than once and the other keeps order keys absent from the report. Any repeated row could offset one missing row in a comparison of totals.

```sql
SELECT id FROM report
GROUP BY id HAVING COUNT(*) > 1;
SELECT id FROM orders
EXCEPT SELECT id FROM report;
```

### Exercise 13  9.20 Chained CTEs and aggregate expressions

Exercise on page 228  ·  Solution on page 235

Split the last fill into two purchases of 30 shares at the same price. Recalculate the shortfall in cents and basis points.

Replace the `VALUES` clause inside `fills`. The price contribution remains 100 cents because the quantity at each price is unchanged. Three fees add 30 cents. Divide 130 by 250,200 and multiply by 10,000 to get 5.20 basis points to two decimal places.

```sql
VALUES (40, 2500), (30, 2505), (30, 2505)
```
