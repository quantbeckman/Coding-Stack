# SQL | Studies

[Book folder](../README.md) · [Worked solutions](../solutions.md)

The first file in each row is the program printed with the exercises. The second shows the revision on the solution page. The last reproduces the error discussed below it. Compare each repair with the original.

## Chapter 1

**Literals, expressions and types**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 1.1 | 19–20 | SELECT expressions and AS aliases | [Study01.sql](first/Study01.sql) | [Revision](change/Study01.sql) | [Line 3](../repairs/Study01.sql.txt) |
| 1.2 | 21–22 | Arithmetic precedence and parentheses | [Study02.sql](first/Study02.sql) | [Revision](change/Study02.sql) | [Line 5](../repairs/Study02.sql.txt) |
| 1.3 | 23–24 | Integer division and remainder | [Study03.sql](first/Study03.sql) | [Revision](change/Study03.sql) | [Line 4](../repairs/Study03.sql.txt) |
| 1.4 | 25–26 | Real operands in division | [Study04.sql](first/Study04.sql) | [Revision](change/Study04.sql) | [Line 4](../repairs/Study04.sql.txt) |
| 1.5 | 27–28 | Text literals and typeof() | [Study05.sql](first/Study05.sql) | [Revision](change/Study05.sql) | [Line 4](../repairs/Study05.sql.txt) |
| 1.6 | 29–30 | Type conversion with CAST | [Study06.sql](first/Study06.sql) | [Revision](change/Study06.sql) | [Line 3](../repairs/Study06.sql.txt) |
| 1.7 | 31–32 | String concatenation with \|\| | [Study07.sql](first/Study07.sql) | [Revision](change/Study07.sql) | [Line 2](../repairs/Study07.sql.txt) |
| 1.8 | 33–34 | Escaped apostrophes and instr() | [Study08.sql](first/Study08.sql) | [Revision](change/Study08.sql) | [Line 5](../repairs/Study08.sql.txt) |
| 1.9 | 35–36 | Positive and negative substr() offsets | [Study09.sql](first/Study09.sql) | [Revision](change/Study09.sql) | [Line 3](../repairs/Study09.sql.txt) |
| 1.10 | 37–38 | Decimal precision with round() | [Study10.sql](first/Study10.sql) | [Revision](change/Study10.sql) | [Line 4](../repairs/Study10.sql.txt) |

## Chapter 2

**Predicates and NULL**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 2.1 | 42–43 | WHERE with inclusive and strict bounds | [Study11.sql](first/Study11.sql) | [Revision](change/Study11.sql) | [Line 5](../repairs/Study11.sql.txt) |
| 2.2 | 44–45 | BETWEEN and half-open intervals | [Study12.sql](first/Study12.sql) | [Revision](change/Study12.sql) | [Line 6](../repairs/Study12.sql.txt) |
| 2.3 | 46–47 | Precedence of AND and OR | [Study13.sql](first/Study13.sql) | [Revision](change/Study13.sql) | [Line 7](../repairs/Study13.sql.txt) |
| 2.4 | 48–49 | Membership with IN and NOT IN | [Study14.sql](first/Study14.sql) | [Revision](change/Study14.sql) | [Line 6](../repairs/Study14.sql.txt) |
| 2.5 | 50–51 | IS NULL and three-valued logic | [Study15.sql](first/Study15.sql) | [Revision](change/Study15.sql) | [Line 7](../repairs/Study15.sql.txt) |
| 2.6 | 52–53 | Fallback values with COALESCE | [Study16.sql](first/Study16.sql) | [Revision](change/Study16.sql) | [Line 5](../repairs/Study16.sql.txt) |
| 2.7 | 54–55 | NULLIF inside COUNT and AVG | [Study17.sql](first/Study17.sql) | [Revision](change/Study17.sql) | [Line 6](../repairs/Study17.sql.txt) |
| 2.8 | 56–57 | Branch order in CASE WHEN | [Study18.sql](first/Study18.sql) | [Revision](change/Study18.sql) | [Line 6](../repairs/Study18.sql.txt) |
| 2.9 | 58–59 | ORDER BY with ASC and DESC | [Study19.sql](first/Study19.sql) | [Revision](change/Study19.sql) | [Line 7](../repairs/Study19.sql.txt) |
| 2.10 | 60–61 | Pagination with LIMIT and OFFSET | [Study20.sql](first/Study20.sql) | [Revision](change/Study20.sql) | [Line 7](../repairs/Study20.sql.txt) |

## Chapter 3

**Joins, subqueries and sets**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 3.1 | 65–66 | INNER JOIN and qualified columns | [Study21.sql](first/Study21.sql) | [Revision](change/Study21.sql) | [Line 6](../repairs/Study21.sql.txt) |
| 3.2 | 67–68 | Unmatched rows in LEFT JOIN | [Study22.sql](first/Study22.sql) | [Revision](change/Study22.sql) | [Line 8](../repairs/Study22.sql.txt) |
| 3.3 | 69–70 | ON and WHERE in outer joins | [Study23.sql](first/Study23.sql) | [Revision](change/Study23.sql) | [Line 9](../repairs/Study23.sql.txt) |
| 3.4 | 71–72 | Shared columns with USING | [Study24.sql](first/Study24.sql) | [Revision](change/Study24.sql) | [Line 8](../repairs/Study24.sql.txt) |
| 3.5 | 73–74 | Correlated EXISTS and NOT EXISTS | [Study25.sql](first/Study25.sql) | [Revision](change/Study25.sql) | [Line 7](../repairs/Study25.sql.txt) |
| 3.6 | 75–76 | Scalar subqueries in SELECT | [Study26.sql](first/Study26.sql) | [Revision](change/Study26.sql) | [Line 7](../repairs/Study26.sql.txt) |
| 3.7 | 77–78 | Duplicates in UNION and UNION ALL | [Study27.sql](first/Study27.sql) | [Revision](change/Study27.sql) | [Line 7](../repairs/Study27.sql.txt) |
| 3.8 | 79–80 | Set intersection with INTERSECT | [Study28.sql](first/Study28.sql) | [Revision](change/Study28.sql) | [Line 7](../repairs/Study28.sql.txt) |
| 3.9 | 81–82 | Set difference with EXCEPT | [Study29.sql](first/Study29.sql) | [Revision](change/Study29.sql) | [Line 7](../repairs/Study29.sql.txt) |
| 3.10 | 83–84 | Cartesian products with CROSS JOIN | [Study30.sql](first/Study30.sql) | [Revision](change/Study30.sql) | [Line 6](../repairs/Study30.sql.txt) |

## Chapter 4

**Groups and aggregate functions**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 4.1 | 88–89 | COUNT(*) and COUNT(column) | [Study31.sql](first/Study31.sql) | [Revision](change/Study31.sql) | [Line 5](../repairs/Study31.sql.txt) |
| 4.2 | 90–91 | Distinct values in COUNT(DISTINCT x) | [Study32.sql](first/Study32.sql) | [Revision](change/Study32.sql) | [Line 6](../repairs/Study32.sql.txt) |
| 4.3 | 92–93 | Multiple keys in GROUP BY | [Study33.sql](first/Study33.sql) | [Revision](change/Study33.sql) | [Line 7](../repairs/Study33.sql.txt) |
| 4.4 | 94–95 | Group predicates with HAVING | [Study34.sql](first/Study34.sql) | [Revision](change/Study34.sql) | [Line 7](../repairs/Study34.sql.txt) |
| 4.5 | 96–97 | Aggregate filters with FILTER | [Study35.sql](first/Study35.sql) | [Revision](change/Study35.sql) | [Line 6](../repairs/Study35.sql.txt) |
| 4.6 | 98–99 | Weighted means with SUM | [Study36.sql](first/Study36.sql) | [Revision](change/Study36.sql) | [Line 6](../repairs/Study36.sql.txt) |
| 4.7 | 100–101 | Empty inputs to SUM and TOTAL | [Study37.sql](first/Study37.sql) | [Revision](change/Study37.sql) | [Line 5](../repairs/Study37.sql.txt) |
| 4.8 | 102–103 | Input order for group_concat() | [Study38.sql](first/Study38.sql) | [Revision](change/Study38.sql) | [Line 5](../repairs/Study38.sql.txt) |
| 4.9 | 104–105 | Correlated MIN and MAX subqueries | [Study39.sql](first/Study39.sql) | [Revision](change/Study39.sql) | [Line 7](../repairs/Study39.sql.txt) |
| 4.10 | 106–107 | Nested aggregates in derived tables | [Study40.sql](first/Study40.sql) | [Revision](change/Study40.sql) | [Line 5](../repairs/Study40.sql.txt) |

## Chapter 5

**Constraints and transactions**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 5.1 | 111–112 | DEFAULT values and explicit NULL | [Study41.sql](first/Study41.sql) | [Revision](change/Study41.sql) | [Line 5](../repairs/Study41.sql.txt) |
| 5.2 | 113–114 | NOT NULL and CHECK constraints | [Study42.sql](first/Study42.sql) | [Revision](change/Study42.sql) | [Line 2](../repairs/Study42.sql.txt) |
| 5.3 | 115–116 | Composite PRIMARY KEY constraints | [Study43.sql](first/Study43.sql) | [Revision](change/Study43.sql) | [Line 3](../repairs/Study43.sql.txt) |
| 5.4 | 117–118 | REFERENCES and foreign_key_check | [Study44.sql](first/Study44.sql) | [Revision](change/Study44.sql) | [Line 8](../repairs/Study44.sql.txt) |
| 5.5 | 119–120 | ON UPDATE CASCADE and SET NULL | [Study45.sql](first/Study45.sql) | [Revision](change/Study45.sql) | [Line 4](../repairs/Study45.sql.txt) |
| 5.6 | 121–122 | Upserts with ON CONFLICT DO UPDATE | [Study46.sql](first/Study46.sql) | [Revision](change/Study46.sql) | [Line 6](../repairs/Study46.sql.txt) |
| 5.7 | 123–124 | Virtual columns with GENERATED ALWAYS AS | [Study47.sql](first/Study47.sql) | [Revision](change/Study47.sql) | [Line 3](../repairs/Study47.sql.txt) |
| 5.8 | 125–126 | DELETE RETURNING and ROLLBACK | [Study48.sql](first/Study48.sql) | [Revision](change/Study48.sql) | [Line 5](../repairs/Study48.sql.txt) |
| 5.9 | 127–128 | SAVEPOINT, ROLLBACK TO and RELEASE | [Study49.sql](first/Study49.sql) | [Revision](change/Study49.sql) | [Line 6](../repairs/Study49.sql.txt) |
| 5.10 | 129–130 | AFTER UPDATE triggers with OLD and NEW | [Study50.sql](first/Study50.sql) | [Revision](change/Study50.sql) | [Line 7](../repairs/Study50.sql.txt) |

## Chapter 6

**Window functions and frames**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 6.1 | 134–135 | ROW_NUMBER and window order | [Study51.sql](first/Study51.sql) | [Revision](change/Study51.sql) | [Line 5](../repairs/Study51.sql.txt) |
| 6.2 | 136–137 | LAG offsets and default values | [Study52.sql](first/Study52.sql) | [Revision](change/Study52.sql) | [Line 5](../repairs/Study52.sql.txt) |
| 6.3 | 138–139 | LEAD and reverse window order | [Study53.sql](first/Study53.sql) | [Revision](change/Study53.sql) | [Line 5](../repairs/Study53.sql.txt) |
| 6.4 | 140–141 | Cumulative sums with PARTITION BY | [Study54.sql](first/Study54.sql) | [Revision](change/Study54.sql) | [Line 6](../repairs/Study54.sql.txt) |
| 6.5 | 142–143 | Ties in RANK and DENSE_RANK | [Study55.sql](first/Study55.sql) | [Revision](change/Study55.sql) | [Line 5](../repairs/Study55.sql.txt) |
| 6.6 | 144–145 | Named windows with WINDOW | [Study56.sql](first/Study56.sql) | [Revision](change/Study56.sql) | [Line 5](../repairs/Study56.sql.txt) |
| 6.7 | 146–147 | ROWS BETWEEN and PRECEDING | [Study57.sql](first/Study57.sql) | [Revision](change/Study57.sql) | [Line 6](../repairs/Study57.sql.txt) |
| 6.8 | 148–149 | Peer groups in RANGE and ROWS | [Study58.sql](first/Study58.sql) | [Revision](change/Study58.sql) | [Line 6](../repairs/Study58.sql.txt) |
| 6.9 | 150–151 | LAST_VALUE and UNBOUNDED FOLLOWING | [Study59.sql](first/Study59.sql) | [Revision](change/Study59.sql) | [Line 5](../repairs/Study59.sql.txt) |
| 6.10 | 152–153 | Frame exclusion with EXCLUDE CURRENT ROW | [Study60.sql](first/Study60.sql) | [Revision](change/Study60.sql) | [Line 7](../repairs/Study60.sql.txt) |

## Chapter 7

**Dates, timestamps and intervals**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 7.1 | 157–158 | Lexical order of date strings | [Study61.sql](first/Study61.sql) | [Revision](change/Study61.sql) | [Line 6](../repairs/Study61.sql.txt) |
| 7.2 | 159–160 | Order of date() modifiers | [Study62.sql](first/Study62.sql) | [Revision](change/Study62.sql) | [Line 5](../repairs/Study62.sql.txt) |
| 7.3 | 161–162 | Weekday offsets in date() | [Study63.sql](first/Study63.sql) | [Revision](change/Study63.sql) | [Line 5](../repairs/Study63.sql.txt) |
| 7.4 | 163–164 | Unix timestamps with datetime() | [Study64.sql](first/Study64.sql) | [Revision](change/Study64.sql) | [Line 4](../repairs/Study64.sql.txt) |
| 7.5 | 165–166 | Elapsed time with julianday() | [Study65.sql](first/Study65.sql) | [Revision](change/Study65.sql) | [Line 5](../repairs/Study65.sql.txt) |
| 7.6 | 167–168 | UTC offsets and timestamp order | [Study66.sql](first/Study66.sql) | [Revision](change/Study66.sql) | [Line 5](../repairs/Study66.sql.txt) |
| 7.7 | 169–170 | Calendar keys with strftime() | [Study67.sql](first/Study67.sql) | [Revision](change/Study67.sql) | [Line 6](../repairs/Study67.sql.txt) |
| 7.8 | 171–172 | Time predicates and LIMIT 1 | [Study68.sql](first/Study68.sql) | [Revision](change/Study68.sql) | [Line 7](../repairs/Study68.sql.txt) |
| 7.9 | 173–174 | Half-open intervals with LEAD | [Study69.sql](first/Study69.sql) | [Revision](change/Study69.sql) | [Line 4](../repairs/Study69.sql.txt) |
| 7.10 | 175–176 | Time keys in WHERE and ORDER BY | [Study70.sql](first/Study70.sql) | [Revision](change/Study70.sql) | [Line 6](../repairs/Study70.sql.txt) |

## Chapter 8

**Recursion, JSON and indexes**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 8.1 | 180–181 | WITH RECURSIVE and stop conditions | [Study71.sql](first/Study71.sql) | [Revision](change/Study71.sql) | [Line 4](../repairs/Study71.sql.txt) |
| 8.2 | 182–183 | State columns in recursive CTEs | [Study72.sql](first/Study72.sql) | [Revision](change/Study72.sql) | [Line 4](../repairs/Study72.sql.txt) |
| 8.3 | 184–185 | Recursive joins and cycle control | [Study73.sql](first/Study73.sql) | [Revision](change/Study73.sql) | [Line 3](../repairs/Study73.sql.txt) |
| 8.4 | 186–187 | Array elements with json_each() | [Study74.sql](first/Study74.sql) | [Revision](change/Study74.sql) | [Line 4](../repairs/Study74.sql.txt) |
| 8.5 | 188–189 | JSON paths with json_extract() | [Study75.sql](first/Study75.sql) | [Revision](change/Study75.sql) | [Line 4](../repairs/Study75.sql.txt) |
| 8.6 | 190–191 | Partial unique indexes with WHERE | [Study76.sql](first/Study76.sql) | [Revision](change/Study76.sql) | [Line 3](../repairs/Study76.sql.txt) |
| 8.7 | 192–193 | Expression indexes on text functions | [Study77.sql](first/Study77.sql) | [Revision](change/Study77.sql) | [Line 3](../repairs/Study77.sql.txt) |
| 8.8 | 194–195 | Type enforcement in STRICT tables | [Study78.sql](first/Study78.sql) | [Revision](change/Study78.sql) | [Line 1](../repairs/Study78.sql.txt) |
| 8.9 | 196–197 | COLLATE BINARY and NOCASE | [Study79.sql](first/Study79.sql) | [Revision](change/Study79.sql) | [Line 4](../repairs/Study79.sql.txt) |
| 8.10 | 198–199 | Index access in EXPLAIN QUERY PLAN | [Study80.sql](first/Study80.sql) | [Revision](change/Study80.sql) | [Line 4](../repairs/Study80.sql.txt) |
