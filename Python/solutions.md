# Python | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 201 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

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

**Names, types and operators**

### 1.1  Expressions and literals in print()

Pages 19 and 20  ·  [Original program](studies/first/Study01.py)  ·  [Revised program](studies/change/Study01.py)

**1.** Let the first line evaluate the same multiplication as the second.

```python
print(4 * 25)
print(4 * 25)
```

**Revised output**

```text
100
100
```

Both calls now receive an integer. The original quotation marks told Python to preserve the spaces and the star as part of a description.

**2.** What would `print("4" * 3)` display? Decide which operand makes this multiplication different.

Python repeats the text three times and writes `444`. The left operand is a string, so the integer counts repetitions.

**Repair to the original program, line 1**

```python
print("4 * 25")
```

The final quote ends the text. One more closing character must end the call that contains it.

### 1.2  Name binding and reassignment

Pages 21 and 22  ·  [Original program](studies/first/Study02.py)  ·  [Revised program](studies/change/Study02.py)

**1.** Move the snapshot to just after the revision.

```python
bid = 120
bid = 124
saved = bid
print(saved, bid)
```

**Revised output**

```text
124 124
```

The first snapshot retained 120 because the name `saved` still referred to the earlier integer. After the edit both assignments read the revised bid.

**2.** What would a fourth assignment `saved = saved + 1` do to the two values in the original?

It would print `121 124`. The addition produces a new integer and gives it to `saved`. The binding of `bid` survives.

**Repair to the original program, line 2**

```python
saved = bid
```

Capitalization distinguishes two names even when both refer to the buyer in ordinary speech.

### 1.3  Comments and quoted # characters

Pages 23 and 24  ·  [Original program](studies/first/Study03.py)  ·  [Revised program](studies/change/Study03.py)

**1.** Restore the 35-cent debit. Preserve the account label.

```python
cash = 800
cash = cash - 35
print("Account #4", cash)
```

**Revised output**

```text
Account #4 765
```

The cash balance falls to 765. Inside the string the same sign belongs to the account number, so it remains visible in both runs.

**2.** Suppose the debit shares a line with a note. Where would you put the number sign?

Write `cash = cash - 35  # fee`. Python completes the subtraction before the comment starts, leaving 765 for account 4.

**Repair to the original program, line 1**

```python
cash = 800
```

The double sign asks for a comparison before cash has received its first value. The suggested name is unrelated.

### 1.4  Arithmetic precedence and parentheses

Pages 25 and 26  ·  [Original program](studies/first/Study04.py)  ·  [Revised program](studies/change/Study04.py)

**1.** Make the two-cent charge apply to every share.

```python
size = 30
edge = 5
fee = 2
print(size * (edge - fee))
```

**Revised output**

```text
90
```

Thirty charges consume 60 cents of the 150-cent gross gain. The difference between the two answers is the cost of the 29 extra charges.

**2.** If the fee becomes zero, can that test distinguish the two formulas? Give a second input that can.

Both versions produce 150 at zero cost. Two shares, an edge of five and a fee of one produce nine versus eight.

**Repair to the original program, line 4**

```python
print(size * edge - fee)
```

The comma would print two arguments. This calculation needs an operator connecting the quantity with its payoff.

### 1.5  Floor division (//) and remainder (%)

Pages 27 and 28  ·  [Original program](studies/first/Study05.py)  ·  [Revised program](studies/change/Study05.py)

**1.** Represent the sale with a negative quantity and check both lines.

```python
q = -23
lots = q // 10
odd = q % 10
print(lots, odd)
print(10 * lots + odd)
```

**Revised output**

```text
-3 7
-23
```

The integer below −2.3 is −3. Three negative lots plus seven shares give −23. If the desk needs two whole lots sold, split the magnitude before restoring the sign.

**2.** Suppose a settlement report needs the number of ten-share lots required to cover 23 shares. Is the quotient enough?

Two lots cover twenty shares. Add one when the remainder is positive, which brings the requirement to three whole lots.

**Repair to the original program, line 2**

```python
lots = q // 10
```

The divisor stands for shares in a lot. Check that the lot size is positive before computing either output.

### 1.6  Exponentiation (**) and unary minus

Pages 29 and 30  ·  [Original program](studies/first/Study06.py)  ·  [Revised program](studies/change/Study06.py)

**1.** Raise both expressions to an odd power. Compare the signs.

```python
print(-3 ** 3)
print((-3) ** 3)
```

**Revised output**

```text
-27
-27
```

The cube of a negative number gives a negative result, so the two readings now agree. The earlier square exposed a difference that the odd power hides.

**2.** What does the exponent mean in `2 ** -2`? Predict the sign and the value.

The minus belongs to the exponent. Two to the power minus two is the reciprocal of four, so Python prints `0.25`.

**Repair to the original program, line 1**

```python
print(-3 ** 2)
```

Two stars belong to a power. Its exponent can hold three without adding a third star.

### 1.7  Type introspection with type()

Pages 31 and 32  ·  [Original program](studies/first/Study07.py)  ·  [Revised program](studies/change/Study07.py)

**1.** Preserve the decimal digits as they arrived in a file.

```python
price = 25
print(type(price).__name__)
price = "25.0"
print(type(price).__name__)
```

**Revised output**

```text
int
str
```

The quotation marks keep the digits in a string. Python still has to parse that string before it can compare the price with another number.

**2.** Does `25 == 25.0` have to be false because the two printed type names differ?

Numeric comparison accepts these two representations of the same quantity and returns `True`. The type test would answer a different question.

**Repair to the original program, line 2**

```python
print(type(price).__name__)
```

The inspection form needs one object. Keep a single occurrence of the price inside the inner call.

### 1.8  Tuple unpacking and parallel assignment

Pages 33 and 34  ·  [Original program](studies/first/Study08.py)  ·  [Revised program](studies/change/Study08.py)

**1.** Try the exchange in two ordinary assignments.

```python
bid, ask = 105, 103
bid = ask
ask = bid
print(bid, ask)
```

**Revised output**

```text
103 103
```

The first statement replaces 105 with 103. By the time the second reads `bid` the earlier value has disappeared from both names. Simultaneous assignment preserved both original operands.

**2.** Could the right side compute a new bid and ask from both old values? Try `ask - 1, bid + 1`.

Both calculations use the original quotes because the right side finishes before assignment. The new pair is `102, 106`.

**Repair to the original program, line 1**

```python
bid, ask = 105, 103
```

The trailing comma packs one value. Two receiving names require the offer as well as the bid.

### 1.9  Augmented assignment with -=

Pages 35 and 36  ·  [Original program](studies/first/Study09.py)  ·  [Revised program](studies/change/Study09.py)

**1.** Assign the negative price instead of subtracting it from the balance.

```python
cash = 1000
price = 260
cash = -price
print(cash)
```

**Revised output**

```text
-260
```

The revised statement ignores the opening balance. Both versions compile, so a syntax check cannot expose the missing thousand cents. You need the ledger to check the final balance.

**2.** If two more purchases at the same price follow, what expression would deduct their combined cost from the remaining cash?

Use `cash -= 2 * price`. The multiplication produces 520, which reduces the remaining 740 to a balance of 220.

**Repair to the original program, line 3**

```python
cash -= price
```

Whitespace between the minus sign and the equals sign splits the assignment operator into two tokens.

### 1.10  Chained comparisons and conjunctions

Pages 37 and 38  ·  [Original program](studies/first/Study10.py)  ·  [Revised program](studies/change/Study10.py)

**1.** Include 110 in the first interval and leave the expanded expression as a control.

```python
price = 110
print(100 <= price <= 110)
print(100 <= price and price < 110)
```

**Revised output**

```text
True
False
```

The boundary observation changes membership in the first interval. Both comparisons in the second line of output must still succeed, and 110 fails its strict upper test.

**2.** What happens at the lower end of both original tests when the price equals 100?

Both tests admit the lower endpoint. Equality satisfies the first comparison, and the second still puts the price below 110.

**Repair to the original program, line 2**

```python
print(100 <= price < 110)
```

The interpreter's suggestion tests equality. The intended comparison must accept values below the boundary too.

### Chapter 1 review, pages 39 and 40

**1.** Thirty shares cost 207 cents each. One ticket costs seven cents. Write both possible expressions for the bill when that fee applies per share or per ticket, then recover the difference.

Write `30 * (207 + 7)` for 6,420 cents per order with a per-share fee and `30 * 207 + 7` for 6,217 with a ticket fee. The difference is 203 cents, or 29 extra charges of seven cents.

**2.** Suppose `limit = 75` and `last = limit`. You now execute `limit += 5`. Which name still holds the old threshold? Write one comparison that accepts the old boundary and excludes the new one.

The assignment leaves `last` bound to 75. The update binds `limit` to 80. The comparison `last <= price < limit` admits the first value and excludes the second. Try 74, 75 and 80 to test both endpoints.

**3.** What pair of integers should a report display for a signed sale of 31 shares in lots of 12 if it uses floor division and remainder? Check the reconstruction.

The quotient `-31 // 12` gives minus three, because minus two would lie above the exact quotient. The remainder `-31 % 12` is five. The two numbers reconcile as three negative lots plus five shares, giving minus 31.

## Chapter 2

**Strings and numeric formats**

### 2.1  String concatenation and int()

Pages 42 and 43  ·  [Original program](studies/first/Study11.py)  ·  [Revised program](studies/change/Study11.py)

**1.** Calculate total volume from the two text fields.

```python
a = "04"
b = "15"
print(int(a) + int(b))
```

**Revised output**

```text
19
```

The leading zero had a place in the identifier but adds nothing to a quantity. Conversion drops that formatting detail and changes the meaning of the operator.

**2.** Which order of operations turns the pair of text fields into the integer 415?

Join the fields first with `a + b`. The constructor `int` treats the leading zero of the result as decimal padding.

**Repair to the original program, line 3**

```python
print(a + b)
```

The left operand still holds text. Make both operands strings for a label or both integers for a sum.

### 2.2  Escape sequences and repr()

Pages 44 and 45  ·  [Original program](studies/first/Study12.py)  ·  [Revised program](studies/change/Study12.py)

**1.** Keep the backslash and the letter instead of the tab character.

```python
line = r"ABC\t105"
print(len(line))
print(repr(line))
```

**Revised output**

```text
8
'ABC\\t105'
```

The raw string gains one character. Its printed representation escapes the backslash to show how to reconstruct the text in an ordinary literal.

**2.** How many characters does Python count if the tab in the original line becomes four ordinary spaces?

Three letters, four spaces and three digits give ten characters. The tab may look just as wide while occupying one character.

**Repair to the original program, line 2**

```python
print(len(line))
```

Brackets request an item from the function object. Use call syntax to pass the line to the function.

### 2.3  String splitting with split and rsplit

Pages 46 and 47  ·  [Original program](studies/first/Study13.py)  ·  [Revised program](studies/change/Study13.py)

**1.** Make the first dot determine the break.

```python
ticker = "BRK.B.XNYS"
name, venue = ticker.split(".", 1)
print(name)
print(venue)
```

**Revised output**

```text
BRK
B.XNYS
```

The split from the left assigns B.XNYS to the venue and loses the share class from the symbol. Both methods return two parts, so a count check alone would miss the error.

**2.** Which part of the assignment needs protection if a ticker arrives without any dot?

The split would produce a single element. Check the number of parts before unpacking or use `rpartition` to expose a missing separator.

**Repair to the original program, line 2**

```python
name, venue = ticker.rsplit(".", 1)
```

Zero permitted cuts leave the full ticker in one piece. Two target names require one successful cut.

### 2.4  Prefix removal and lstrip()

Pages 48 and 49  ·  [Original program](studies/first/Study14.py)  ·  [Revised program](studies/change/Study14.py)

**1.** Try treating the three prefix characters as a set to trim.

```python
raw = "US:USB"
print(raw.lstrip("US:"))
```

**Revised output**

```text
B
```

After the colon, U and S still belong to the set. The method continues through them and stops at B, which changes the identity of the stock.

**2.** What should the original prefix rule do to an identifier such as `"GB:USB"`?

It leaves the letters intact. The method looks at the beginning of the string and requires the complete prefix in the stated order.

**Repair to the original program, line 2**

```python
print(raw.removeprefix("US:"))
```

Look up the spelling of the string method. Its two English words run together in Python.

### 2.5  Precision and % in f-strings

Pages 50 and 51  ·  [Original program](studies/first/Study15.py)  ·  [Revised program](studies/change/Study15.py)

**1.** Report a decimal fraction with four digits after the point.

```python
r = 0.01235
print(f"Return {r:.4f}")
print(r)
```

**Revised output**

```text
Return 0.0123
0.01235
```

The percent format scales the display by 100. Both displays round down here because the stored binary fraction falls just below the apparent decimal tie. The last line confirms that formatting left the original rate alone.

**2.** Would formatting a rate as a percentage change a later calculation that multiplies `r` by 10,000?

The format creates text for display. The original number stays available at its stored precision for the basis point calculation.

**Repair to the original program, line 2**

```python
print(f"Return {r:.2%}")
```

The final format character selects a representation of the return. Restore the percentage type after the precision.

### 2.6  Field width and zero padding

Pages 52 and 53  ·  [Original program](studies/first/Study16.py)  ·  [Revised program](studies/change/Study16.py)

**1.** Try a sequence number longer than the reserved width.

```python
seq = 1234567
tag = f"T{seq:06d}"
print(tag, len(tag))
```

**Revised output**

```text
T1234567 8
```

The field expands to preserve every digit. The trading interface with a fixed maximum length needs a separate size check before the message goes out.

**2.** How could you use the same template to write a six-digit hexadecimal number after T?

Change `d` to `X`. The width and zero padding remain in force, so decimal 37 gives the identifier `T000025`.

**Repair to the original program, line 2**

```python
tag = f"T{seq:06d}"
```

The width and zero padding belong before a single decimal presentation type. Delete both stray letters at the end.

### 2.7  Whitespace in split() and join()

Pages 54 and 55  ·  [Original program](studies/first/Study17.py)  ·  [Revised program](studies/change/Study17.py)

**1.** Specify a single space as the delimiter.

```python
line = "ABC  10   105"
items = line.split(" ")
print(len(items))
print("|".join(items))
```

**Revised output**

```text
6
ABC||10|||105
```

Every individual space now creates a boundary. Adjacent boundaries yield empty strings, so the six resulting fields include three empty ones.

**2.** What happens to a line that consists of three spaces when you call `split()` without a delimiter?

It yields an empty list. Whitespace separates fields in this mode, and the line contains no characters that could form a field.

**Repair to the original program, line 2**

```python
items = line.split()
```

The empty string gives no separator to find. Omit the argument to delegate whitespace handling to the method.

### 2.8  UTF-8 encoding and byte lengths

Pages 56 and 57  ·  [Original program](studies/first/Study18.py)  ·  [Revised program](studies/change/Study18.py)

**1.** Replace the three letters by the Unicode escape for the euro sign.

```python
tag = "\u20ac"
wire = tag.encode("utf-8")
print(len(tag), len(wire))
print(wire.hex())
```

**Revised output**

```text
1 3
e282ac
```

The symbol occupies one Unicode code point and three bytes in UTF-8. Both versions require the same byte count, although a character count would predict different lengths.

**2.** How do you recover the original text from `wire`, and what assumption must the reader share?

Use `wire.decode("utf-8")`. Both parties must agree on the encoding so the same byte sequences represent the same characters.

**Repair to the original program, line 2**

```python
wire = tag.encode("utf-8")
```

The extra digit changes the codec name. The error concerns the requested encoding, even for an ASCII ticker.

### 2.9  Floating-point equality and isclose()

Pages 58 and 59  ·  [Original program](studies/first/Study19.py)  ·  [Revised program](studies/change/Study19.py)

**1.** Allow an absolute difference of one trillionth with no relative tolerance.

```python
from math import isclose
gross = 0.1 + 0.2
print(gross)
print(isclose(gross, 0.3, abs_tol=1e-12, rel_tol=0))
```

**Revised output**

```text
0.30000000000000004
True
```

The printed number is unchanged. The new comparison accepts the tiny difference. The tolerance that resolves a binary representation issue could be too large for another unit of account.

**2.** Why might `round(gross, 2)` be a poor repair if the next step sums thousands of amounts?

Each intermediate rounding can discard a real fraction of a cent. Specify whether the business rule rounds each item or the final amount.

**Repair to the original program, line 1**

```python
from math import isclose
```

The module name is in place. Insert the keyword that selects a name from that module.

### 2.10  Decimal.quantize and rounding modes

Pages 60 and 61  ·  [Original program](studies/first/Study20.py)  ·  [Revised program](studies/change/Study20.py)

**1.** Round the positive tie away from zero.

```python
from decimal import Decimal as D
from decimal import ROUND_HALF_EVEN, ROUND_HALF_UP
x = D("1.025")
rule = ROUND_HALF_UP
print(x.quantize(D("0.01"), rounding=rule))
```

**Revised output**

```text
1.03
```

The even rule selected the neighbor whose last retained digit was 2. Half up gives the other neighbor, a cent more on this charge. Both calls start from the same decimal string.

**2.** Send `"1.035"` through both rounding rules. Would that case distinguish the policies?

Both give `1.04`. The upper neighbor ends in an even digit, so ties to even and ties away from zero agree here.

**Repair to the original program, line 5**

```python
print(x.quantize(D("0.01"), rounding=rule))
```

The scale argument must itself be a decimal number. Use the same constructor that created the price.

### Chapter 2 review, pages 62 and 63

**1.** The identifier `"US.BRK.B"` consists of a country and an instrument. How do you split it once while preserving the share class? What operation would instead isolate the class?

Use `country, name = raw.split(".", 1)` after assigning the text to `raw`. The country is US and the instrument is BRK.B. The call `raw.rsplit(".", 1)` gives US.BRK and B, which answers the second question.

**2.** The feed supplies `"0025"` as a client code and `"0025"` as a quantity. Which needs conversion? Explain what a later concatenation and a later addition should produce with the same second field.

Keep the client identifier as text. Its concatenation with `"01"` gives `"002501"` with every zero intact. Convert both numeric fields with `int` before adding them as quantities. The resulting total is 26 regardless of the padding.

**3.** Suppose 7.125 is a decimal tie at the cent boundary. Use decimal input strings and name both rounding policies needed to justify 7.12 and 7.13.

Import `Decimal`, `ROUND_HALF_EVEN` and `ROUND_HALF_UP` from `decimal`. Set `x = Decimal("7.125")` and `c = Decimal("0.01")`. The call `x.quantize(c, rounding=ROUND_HALF_EVEN)` gives 7.12 since two is even. The alternative `ROUND_HALF_UP` gives 7.13.

## Chapter 3

**Lists, dictionaries and sets**

### 3.1  Positive and negative list indices

Pages 65 and 66  ·  [Original program](studies/first/Study21.py)  ·  [Revised program](studies/change/Study21.py)

**1.** Append a fourth closing price without changing the indices.

```python
close = [50, 51, 52, 48]
print(close[2], close[-1])
```

**Revised output**

```text
52 48
```

The third observation still reads 52 while the latest close has fallen to 48. The fixed index identifies a position in this history. Its negative counterpart measures distance from the end.

**2.** Which index remains safe for a one-price list, and what happens if the history is empty?

Index `-1` still points to the one price. Empty lists have no last element, so that lookup raises `IndexError`.

**Repair to the original program, line 2**

```python
print(close[2], close[-1])
```

Count from zero. The first list ends at position two, even though its length is three.

### 3.2  Slice bounds and the excluded stop

Pages 67 and 68  ·  [Original program](studies/first/Study22.py)  ·  [Revised program](studies/change/Study22.py)

**1.** Begin the second period one row earlier.

```python
day = ["M", "Tu", "W", "Th"]
print(day[:2])
print(day[1:])
```

**Revised output**

```text
['M', 'Tu']
['Tu', 'W', 'Th']
```

Tuesday appears twice. The revised slices now contain five entries from a four-day record. That duplication would put the same observation on both sides of a sample split.

**2.** Where would the two segments end if the cut position were ten and the list still held four days?

The left slice contains every day and the right slice is empty. Slice bounds beyond the end are clipped to the available range.

**Repair to the original program, line 2**

```python
print(day[:2])
```

The slice must advance or retreat between selections. Specify a stop after the first two items.

### 3.3  Slice steps and reverse indexing

Pages 69 and 70  ·  [Original program](studies/first/Study23.py)  ·  [Revised program](studies/change/Study23.py)

**1.** Take every other tick from the right.

```python
ticks = [0, 1, 2, 3, 4, 5]
print(ticks[::-2])
```

**Revised output**

```text
[5, 3, 1]
```

The forward selection visits even positions. From the last tick the sequence visits odd positions instead. The original sample in reverse would have kept its even positions.

**2.** How would you visit every other tick starting at the second observation while preserving time order?

Write `ticks[1::2]`. Index one supplies the first observation selected, the stop stays open and each step advances two places.

**Repair to the original program, line 2**

```python
print(ticks[::2])
```

The third slice component is the step. Two separators already establish all three slots.

### 3.4  Slice assignment and list length

Pages 71 and 72  ·  [Original program](studies/first/Study24.py)  ·  [Revised program](studies/change/Study24.py)

**1.** Supply one corrected observation for the two bad rows.

```python
p = [40, 41, 90, 91, 44]
p[2:4] = [42]
print(p, len(p))
```

**Revised output**

```text
[40, 41, 42, 44] 4
```

The last price shifts one position to the left. Unless the associated time series undergoes the same edit, prices and timestamps after the correction cease to line up.

**2.** Could you remove both suspect observations without shifting the remaining prices yourself?

Assign `[]` to `p[2:4]`. Python replaces the selected region with zero elements, and 44 moves into the next available position.

**Repair to the original program, line 2**

```python
p[2:4] = [42, 43]
```

The comma forms a pair of indices. The plain list needs a slice for a contiguous replacement.

### 3.5  List repetition and shared references

Pages 73 and 74  ·  [Original program](studies/first/Study25.py)  ·  [Revised program](studies/change/Study25.py)

**1.** Build the two empty lists independently.

```python
queues = [[] for _ in range(2)]
queues[0].append("E1")
print(queues)
print(queues[0] is queues[1])
```

**Revised output**

```text
[['E1'], []]
False
```

The first construction repeated a reference, so the order appeared in both queues. The identity test now returns false and the second list remains empty.

**2.** Suppose two empty queues compare equal. Which test tells you whether a change to one reaches the other?

Check identity with `is`. Equality compares the current contents and can succeed for two independent queues that happen to be empty.

**Repair to the original program, line 2**

```python
queues[0].append("E1")
```

The receiver is a list. Set insertion uses a different method from appending a new list element.

### 3.6  Starred targets in tuple unpacking

Pages 75 and 76  ·  [Original program](studies/first/Study26.py)  ·  [Revised program](studies/change/Study26.py)

**1.** Remove all three intermediate quotes.

```python
row = ("ABC", "USD")
name, *quotes, unit = row
print(name, quotes, unit)
```

**Revised output**

```text
ABC [] USD
```

The middle target becomes an empty list. Both fixed targets still receive a value. Without the currency, too few fields would remain to unpack.

**2.** What type does the starred target receive when the source record is a tuple with one intermediate quote?

It receives a list containing that quote. The outer record's tuple type places no requirement on the type of the collected values.

**Repair to the original program, line 2**

```python
name, *quotes, unit = row
```

One star can absorb a variable number of fields. Keep the final currency as a fixed target.

### 3.7  Dictionary get() and setdefault()

Pages 77 and 78  ·  [Original program](studies/first/Study27.py)  ·  [Revised program](studies/change/Study27.py)

**1.** Make the fallback part of the book.

```python
book = {"ABC": 5}
print(book.setdefault("XYZ", 0))
print("XYZ" in book, len(book))
```

**Revised output**

```text
0
True 2
```

The lookup returns zero in both cases. Membership and length reveal that the second operation recorded evidence of a zero position, while the first left the symbol absent.

**2.** If `"XYZ"` is present with value `None`, what does `book.get("XYZ", 0)` return?

It returns `None` because the key exists. The fallback covers missing keys and leaves the stored value alone.

**Repair to the original program, line 2**

```python
print(book.get("XYZ", 0))
```

The book has no XYZ entry. Request a fallback explicitly if an absent ticker should report zero.

### 3.8  Dictionary union and key precedence

Pages 79 and 80  ·  [Original program](studies/first/Study28.py)  ·  [Revised program](studies/change/Study28.py)

**1.** Give the defaults precedence over the negotiated terms.

```python
default = {"fee": 5, "lot": 10}
venue = {"fee": 2}
terms = venue | default
print(terms["fee"], terms["lot"])
```

**Revised output**

```text
5 10
```

The lot stays at ten because it appears in one source. The fee reverts to five, a difference of three cents that matters on every fill.

**2.** If the venue adds a currency, does the expression that creates `terms` also change the original defaults?

The union creates a new dictionary. Its currency comes from the venue, while the original defaults keep their previous keys and values.

**Repair to the original program, line 3**

```python
terms = default | venue
```

Ordinary addition provides no conflict rule for dictionaries. Choose the mapping union operator to give the right operand priority.

### 3.9  Set intersection and difference

Pages 81 and 82  ·  [Original program](studies/first/Study29.py)  ·  [Revised program](studies/change/Study29.py)

**1.** Find the symbols that left the universe.

```python
prior = {"ABC", "DEF", "XYZ"}
now = {"DEF", "XYZ", "RST"}
print(sorted(prior - now))
```

**Revised output**

```text
['ABC']
```

The difference keeps ABC because it was in the prior set and is absent now. The opposite difference would identify RST as an arrival.

**2.** How would you list all arrivals as well as departures without including a continuing member?

Use `sorted(prior ^ now)`. The symmetric difference keeps symbols from either side while excluding the intersection, leaving ABC and RST.

**Repair to the original program, line 3**

```python
print(sorted(prior & now))
```

Python uses a single ampersand to intersect sets. The Boolean keyword would test truth without computing that intersection.

### 3.10  Counting keys with Counter

Pages 83 and 84  ·  [Original program](studies/first/Study30.py)  ·  [Revised program](studies/change/Study30.py)

**1.** Remove repeated identifiers before the tally and give ties a stable order.

```python
from collections import Counter
feed = ["E1", "E2", "E1", "E3"]
n = Counter(sorted(set(feed)))
print(n.most_common(1))
print(n["E4"])
```

**Revised output**

```text
[('E1', 1)]
0
```

Each surviving identifier now appears once. E1 remains first through sorted encounter order. The count of the missing fourth identifier stays at zero.

**2.** After reading the count for the unseen identifier, has the number of distinct keys increased?

The missing count reads as zero without inserting a key. The three original identifiers remain the complete set of entries.

**Repair to the original program, line 4**

```python
print(n.most_common(1))
```

The count limit participates in numerical comparisons inside the method. Remove the quotation marks around that limit.

### Chapter 3 review, pages 85 and 86

**1.** The file contains `[8, 9, 12, 14, 17]`. Reserve the last two observations for an independent test and the earlier observations for fitting. Show how to verify the split.

Name the list `p`. Take `train = p[:-2]` and `test = p[-2:]`. The segments contain three and two observations and `train + test == p` confirms their order. The cut before 14 belongs to both slice expressions.

**2.** Two desks begin with empty order lists. Write a two-element list in which appending a fill to the first desk leaves the second untouched. Explain how to prove independence.

Create `books = [[], []]`, then run `books[0].append("E1")`. Check `books[1] == []` and `books[0] is not books[1]`. Each list literal constructed its own object, so the first append affects one desk even though both lists began equal.

**3.** The dictionary `positions = {"A": 0}` represents a flat position. Another instrument has never traded. Why is a zero fallback insufficient, and which two expressions recover both facts for any symbol?

The call `positions.get(symbol, 0)` returns zero in both cases. Evaluate `symbol in positions` as well. The true result identifies a recorded entry even at zero, while a false result lets the report mark that symbol as absent.

## Chapter 4

**Conditions and loops**

### 4.1  Truth values and the None singleton

Pages 88 and 89  ·  [Original program](studies/first/Study31.py)  ·  [Revised program](studies/change/Study31.py)

**1.** Retain zero volume and discard just the missing record.

```python
for q in [None, 0, 15]:
    if q is not None:
        print(q)
```

**Revised output**

```text
0
15
```

The revised branch prints two quantities. Since zero carries information about activity, dropping that row would raise the average on this sample from 7.5 to 15.

**2.** Should the revised condition admit a reported quantity of minus five? What extra test enforces nonnegative volume?

It admits every value except `None`. Write `q is not None and q >= 0` so the comparison runs on known numbers.

**Repair to the original program, line 2**

```python
    if q:
```

The loop already has its colon. The inner conditional needs another one before its own indented block.

### 4.2  Branch order in if, elif and else

Pages 90 and 91  ·  [Original program](studies/first/Study32.py)  ·  [Revised program](studies/change/Study32.py)

**1.** Give the block classification a chance at the upper boundary.

```python
q = 150
if 100 <= q < 150:
    print("large")
elif q >= 150:
    print("block")
else:
    print("small")
```

**Revised output**

```text
block
```

The earlier condition included every block. After narrowing its range the same 150 shares reach the second branch, with no change in the quantity itself.

**2.** Suppose each qualifying category needs its own flag. Which keyword prevents the second successful check from running?

The `elif` belongs to the same decision. Use two independent `if` statements if both categories must be recorded for the same quantity.

**Repair to the original program, line 4**

```python
elif q >= 150:
```

After the fallback keyword Python expects a colon. Use the single keyword that introduces another conditional branch.

### 4.3  Short-circuit evaluation of and

Pages 92 and 93  ·  [Original program](studies/first/Study33.py)  ·  [Revised program](studies/change/Study33.py)

**1.** Supply just enough shares to meet the average-price limit.

```python
amount = 600
volume = 5
ok = volume > 0 and amount / volume <= 120
print(ok)
```

**Revised output**

```text
True
```

The first call skipped the division because volume was zero. Now the quotient is 120, which passes the inclusive comparison. Both runs avoid dividing by zero.

**2.** What if a negative volume reaches this test? Will the expression calculate a negative average?

The first comparison fails, so the division never runs. The result remains false for every nonpositive volume.

**Repair to the original program, line 3**

```python
ok = volume > 0 and amount / volume <= 120
```

The guard needs a short-circuiting Boolean operation. Bitwise punctuation cannot protect the division from a zero denominator.

### 4.4  Conditional expressions with if and else

Pages 94 and 95  ·  [Original program](studies/first/Study34.py)  ·  [Revised program](studies/change/Study34.py)

**1.** Switch from a purchase to a sale.

```python
side = "S"
qty = 8
signed = qty if side == "B" else -qty
print(signed)
```

**Revised output**

```text
-8
```

The result changes by sixteen shares between the two runs. This expression assumes a validated two-code input. Any unknown code would take the sale branch as well.

**2.** The empty side code arrives. Where does the original expression route its quantity, and why is that risky?

Every value other than B takes the negative branch. Reject unknown side codes before computing a signed position.

**Repair to the original program, line 3**

```python
signed = qty if side == "B" else -qty
```

Inspect the comparison before changing the fallback. The branch depends on testing the side, without assigning it.

### 4.5  Index labels with enumerate()

Pages 96 and 97  ·  [Original program](studies/first/Study35.py)  ·  [Revised program](studies/change/Study35.py)

**1.** Reserve row one for the file header.

```python
p = [20, 21, 19]
for row, value in enumerate(p, start=2):
    print(row, value)
```

**Revised output**

```text
2 20
3 21
4 19
```

The first price now belongs to physical row two of the file. The three observations remain in their earlier order. Their list indices still start at zero.

**2.** Does changing `start` change which element supplies the first value? What pair would `start=10` produce first?

The first pair is `10, 20`. Enumeration adds a running label but leaves the traversal and order of prices intact.

**Repair to the original program, line 2**

```python
for row, value in enumerate(p, start=1):
```

The optional counter origin has a documented parameter name. No synonym will bind to it.

### 4.6  Adjacent pairs with zip() and slices

Pages 98 and 99  ·  [Original program](studies/first/Study36.py)  ·  [Revised program](studies/change/Study36.py)

**1.** Measure changes over two intervals with the same four prices.

```python
p = [10, 11, 15, 14]
for start, end in zip(p, p[2:]):
    print(start, end, end - start)
```

**Revised output**

```text
10 15 5
11 14 3
```

Two complete pairs remain. The first spans 10 to 15 and the second 11 to 14. They overlap in time even though their endpoints differ.

**2.** How many price changes can the original loop report if the history holds one closing price?

None. The shifted slice is empty, and `zip` needs one element from each input to form the next pair.

**Repair to the original program, line 2**

```python
for start, end in zip(p, p[1:]):
```

The offset intentionally shortens the second sequence. Strict checking works if you also trim the last element of the first input.

### 4.7  Loop control with continue and break

Pages 100 and 101  ·  [Original program](studies/first/Study37.py)  ·  [Revised program](studies/change/Study37.py)

**1.** Stop the feed at the first zero.

```python
seen = []
for p in [10, 0, 12, 13]:
    if p == 0:
        break
    seen.append(p)
print(seen)
```

**Revised output**

```text
[10]
```

The earlier rule accepted two observations after the gap. The replacement admits a continuous prefix of length one. That is a different definition of a usable history.

**2.** What would happen if the append operation came before the zero check in the original loop?

Zero would already be in the list. The later `continue` skips the remaining work for that iteration without undoing completed changes.

**Repair to the original program, line 4**

```python
        continue
```

This jump accepts no depth or row number. It always resumes the nearest loop.

### 4.8  The else clause of a for loop

Pages 102 and 103  ·  [Original program](studies/first/Study38.py)  ·  [Revised program](studies/change/Study38.py)

**1.** Put a match in the middle of the file.

```python
for q in [2, 10, 9]:
    if q >= 10:
        print("found", q)
        break
else:
    print("absent")
```

**Revised output**

```text
found 10
```

The middle value now ends the search. Since the break skips the completion branch, the report can never claim both a match and an absence.

**2.** Suppose the feed provides no quantities. Which part of the original loop still writes a message?

The `else` suite prints `absent` because iteration finishes without a break. That includes the case where the body never runs.

**Repair to the original program, line 4**

```python
        break
```

The innermost search is the target of the jump. Python takes no numerical argument here.

### 4.9  Deque operations in a while loop

Pages 104 and 105  ·  [Original program](studies/first/Study39.py)  ·  [Revised program](studies/change/Study39.py)

**1.** Take each item from the end where new items arrive.

```python
from collections import deque
q = deque(["A", "B", "C"])
while q:
    print(q.pop())
```

**Revised output**

```text
C
B
A
```

The latest arrival C is served first. Each method still removes one element, so both loops terminate after three passes. Equal counts cannot detect the change in priority.

**2.** Which operation could you use to look at the next item without taking it out of the queue?

Read `q[0]` while the queue has elements. The lookup leaves the length unchanged, so a separate removal is still necessary.

**Repair to the original program, line 4**

```python
    print(q.popleft())
```

The method already specifies the end of the queue. It takes neither a position nor a removal count.

### 4.10  Assignment expressions with :=

Pages 106 and 107  ·  [Original program](studies/first/Study40.py)  ·  [Revised program](studies/change/Study40.py)

**1.** Remove the parentheses surrounding the named expression.

```python
it = iter([4, 0, 6])
while q := next(it, None) is not None:
    print(q)
```

**Revised output**

```text
True
True
True
```

The comparison now runs before the binding. All three printed values are true because each input differs from the end marker. The original loop preserved the actual quantities, including zero.

**2.** Would a real `None` inside the feed be distinguishable from exhaustion? How could you reserve a separate marker?

Create `end = object()` once and compare the result of `next(it, end)` with `end` by identity. Real null entries can then pass through.

**Repair to the original program, line 2**

```python
while (q := next(it, None)) is not None:
```

The comparison needs the item just read. Use the operator that both binds and returns that item.

### Chapter 4 review, pages 108 and 109

**1.** Trace the loop over `[0, None, 7, 0]` if it skips missing values and stops at the first positive quantity. Which values reach a print statement placed after both checks?

Use `if q is None` followed by an indented `continue`, then `if q > 0` followed by an indented `break`. The first zero reaches the print. The missing value skips it, seven ends the loop and the final zero remains unread.

**2.** The closing prices are 12, 15, 14 and 20. Build adjacent pairs and quote the changes. What would reversing the two arguments to `zip` do to each sign?

Use `zip(p, p[1:])` with `p` holding the four closes. Unpack each pair as `old, new` and calculate `new - old` to obtain 3, minus 1 and 6. Every sign changes if you swap the inputs and keep the names.

**3.** You have a cost of 400 and a position of zero. Write a condition that admits a strictly positive quantity with a unit cost below 100. Which boundary quantity fails?

Write `q > 0 and 400 / q < 100`. Zero fails the first test before the division runs. Four also fails since the average equals 100. Five shares bring the cost down to 80 and satisfy both comparisons.

## Chapter 5

**Functions, arguments and scope**

### 5.1  Function definitions and return values

Pages 111 and 112  ·  [Original program](studies/first/Study41.py)  ·  [Revised program](studies/change/Study41.py)

**1.** Print the product inside the function and remove its explicit return.

```python
def pnl(q, move):
    print(q * move)

answer = pnl(7, 3)
print("stored", answer)
```

**Revised output**

```text
21
stored None
```

The product appears before the line labeled stored. Without an explicit return value the call supplies `None`. Any second calculation using that result would have lost the profit.

**2.** Can you reverse the argument order by naming both parameters and still obtain the same result?

Call `pnl(move=3, q=7)`. Names attach the arguments to the intended parameters, so the multiplication still gives 21.

**Repair to the original program, line 2**

```python
    return q * move
```

The multiplication has a left operand but no movement to multiply it by.

### 5.2  Parameter markers / and *

Pages 113 and 114  ·  [Original program](studies/first/Study42.py)  ·  [Revised program](studies/change/Study42.py)

**1.** Supply a twelve-cent commission by name.

```python
def bill(q, price, /, *, fee=5):
    return q * price + fee

print(bill(8, 120, fee=12))
```

**Revised output**

```text
972
```

The inventory cost remains 960. The new fee raises the bill by seven cents. Here 12 as a third positional argument would violate the boundary marked by the star.

**2.** Which part of the signature would you remove to admit `bill(q=8, price=120)` while requiring a named fee?

Remove the slash and its following comma. The star still requires a named fee, while quantity and price can use either style.

**Repair to the original program, line 4**

```python
print(bill(8, 120))
```

The bare star ends positional binding. Name the commission after the first two inputs.

### 5.3  Variable arguments with *args

Pages 115 and 116  ·  [Original program](studies/first/Study43.py)  ·  [Revised program](studies/change/Study43.py)

**1.** Append one more positional quantity after the expanded list.

```python
def total(*sizes):
    print(len(sizes), sum(sizes))

fills = [2, 6, 9]
total(*fills, 4)
```

**Revised output**

```text
4 21
```

The additional fill increases the number of arguments to four and the size to 21. The original list still has three entries because expansion never appended to it.

**2.** What would the body print when called as `total()` with no fills at all?

The collected tuple is empty, so its length is zero. The sum of that empty tuple also starts and ends at zero.

**Repair to the original program, line 5**

```python
total(*fills)
```

Here the function collected a single list as the first quantity. Expand its entries before summing individual quantities.

### 5.4  Keyword expansion with **kwargs

Pages 117 and 118  ·  [Original program](studies/first/Study44.py)  ·  [Revised program](studies/change/Study44.py)

**1.** Keep both original fields and add a venue in the call.

```python
def audit(**fields):
    for key in sorted(fields):
        print(key, fields[key])

row = {"side": "B", "qty": 8}
audit(**row, venue="X")
```

**Revised output**

```text
qty 8
side B
venue X
```

Each key becomes a named argument. The new name appears after side in sorted order. If we reused the key `qty`, Python would receive the same argument twice and raise a type error.

**2.** What happens if an explicit argument supplies a second quantity with the same name as the expanded dictionary?

Python rejects the duplicate keyword with a `TypeError` before entering the function. Decide which quantity wins before expanding the mapping.

**Repair to the original program, line 6**

```python
audit(**row)
```

One star iterates over dictionary keys as positional arguments. Expand the mapping as keyword arguments with two stars.

### 5.5  Mutable default arguments

Pages 119 and 120  ·  [Original program](studies/first/Study45.py)  ·  [Revised program](studies/change/Study45.py)

**1.** Create a fresh list on each call that supplies no log.

```python
def record(x, log=None):
    if log is None:
        log = []
    log.append(x)
    return log

print(record(4))
print(record(9))
```

**Revised output**

```text
[4]
[9]
```

The first call still returns a one-element list. The second no longer contains 4. Callers who want to accumulate observations can still pass a list by name.

**2.** How would you keep a caller's empty list available for updates while still avoiding a shared default?

Use `None` as the default and create a fresh list when `log is None`. Any empty list supplied by the caller keeps its identity.

**Repair to the original program, line 1**

```python
def record(x, log=[]):
```

The method adds an item in place. The tuple cannot grow, so initialize a fresh mutable list for each missing log.

### 5.6  Nested functions and closures

Pages 121 and 122  ·  [Original program](studies/first/Study46.py)  ·  [Revised program](studies/change/Study46.py)

**1.** Build a fee function for the three-cent schedule.

```python
def make_fee(rate):
    def charge(q):
        return rate * q
    return charge

fee = make_fee(3)
print(fee(25), fee(60))
```

**Revised output**

```text
75 180
```

Both calls use the rate chosen when `fee` was built. The increase costs one cent per share, so its effect is greater on the larger order.

**2.** After constructing two fee functions at different rates, will the second call change what the first charges?

Each call to the factory creates its own binding for the rate. Both returned functions can coexist and apply different schedules.

**Repair to the original program, line 4**

```python
    return charge
```

One call would compute the fee now, before the quantity arrives. Return the function itself.

### 5.7  Enclosing scopes and nonlocal

Pages 123 and 124  ·  [Original program](studies/first/Study47.py)  ·  [Revised program](studies/change/Study47.py)

**1.** Make both names refer to the same posting function.

```python
def account():
    cash = 0
    def post(x):
        nonlocal cash
        cash += x
        return cash
    return post

a = account()
b = a
print(a(10), b(-3))
```

**Revised output**

```text
10 7
```

The second posting now changes the balance that received the first ten units. Python evaluates the two arguments to `print` from left to right, so the first reported amount precedes the debit.

**2.** How many times does the original program initialize `cash`? Would a third call to `a` reset that balance?

The two account constructions initialize separate balances. Another call to the posting function updates its existing balance without running the factory.

**Repair to the original program, line 4**

```python
        nonlocal cash
```

The declaration must name a binding in the enclosing function. Follow the balance back to its initializer.

### 5.8  Lambda expressions and late binding

Pages 125 and 126  ·  [Original program](studies/first/Study48.py)  ·  [Revised program](studies/change/Study48.py)

**1.** Bind each fee rate when its function is created.

```python
fees = []
for c in [1, 2, 3]:
    fees.append(lambda q, c=c: c * q)
print([f(10) for f in fees])
```

**Revised output**

```text
[10, 20, 30]
```

The original lambdas all looked up c after the loop ended at three. The new parameter has a separate default for each function, so ten shares now produce three different charges.

**2.** If you assign `c = 9` after the loop, what would all three original functions charge for ten shares?

They read the current value when called. The later assignment makes all three return 90 even though the loop finished with a smaller value.

**Repair to the original program, line 3**

```python
    fees.append(lambda q: c * q)
```

The anonymous function separates its parameter list from the expression with a colon, even when the expression returns a number.

### 5.9  Function decorators and wrappers

Pages 127 and 128  ·  [Original program](studies/first/Study49.py)  ·  [Revised program](studies/change/Study49.py)

**1.** Remove the decorator and keep the function body unchanged.

```python
def positive(fn):
    def checked(q):
        return fn(q) if q > 0 else None
    return checked

def amount(q):
    return 50 * q

print(amount(-3), amount(2))
```

**Revised output**

```text
-150 100
```

The negative order reaches the multiplication and receives a signed value. Before the edit the decorator had the same effect as assigning `amount = positive(amount)` after the definition.

**2.** Which assignment would express the work of the decorator if you removed the line beginning with `@`?

Write `amount = positive(amount)` after the original definition. The name now refers to the wrapper, which can still call the original function.

**Repair to the original program, line 6**

```python
@positive
```

The decorator already expects a function. Empty parentheses invoke it before that function is supplied.

### 5.10  Return annotations with float | None

Pages 129 and 130  ·  [Original program](studies/first/Study50.py)  ·  [Revised program](studies/change/Study50.py)

**1.** Provide a nonzero denominator and inspect the runtime type.

```python
def unit(total: int, q: int) -> float | None:
    if q == 0:
        return None
    return total / q

v = unit(30, 5)
print(v, type(v).__name__)
```

**Revised output**

```text
6.0 float
```

The successful branch uses true division and returns a float even though 30 divides evenly by five. The type hints describe both outcomes without inserting runtime checks.

**2.** If a caller passes `2.5` for the quantity, will the annotation reject the call at run time?

Python accepts the value here. The division returns `12.0` for a total of 30, so an integer requirement needs a separate check.

**Repair to the original program, line 1**

```python
def unit(total: int, q: int) -> float | None:
```

Separate the input annotation from the return annotation. The latter uses an arrow beginning with a minus sign.

### Chapter 5 review, pages 131 and 132

**1.** Design a function with a required positional quantity and a fee that callers must name. The fee should default to two. Show a legal call and an illegal one.

Start with `def total(q, /, *, fee=2):` and indent `return q * 100 + fee`. The expression `total(3, fee=8)` produces 308. The call `total(3, 8)` passes the fee by position, so argument binding fails before the body runs.

**2.** The trader needs separate running totals for two venues. How many times should the factory that creates an inner posting function run? Where should the balance be initialized?

Call the factory once for each venue. Initialize `balance = 0` inside the factory before the inner definition. The inner function declares `nonlocal balance` before updating it. Multiple calls to the same posting function then share one venue's balance.

**3.** Three callables built in a loop should multiply a quantity by 2, 4 and 6. Write the lambda expression needed to preserve each rate and calculate the results for quantity five.

Use `lambda q, r=rate: q * r` on each pass through the rates. The default receives the current integer when the function is created. Calls with a single argument of five then produce ten, twenty and thirty.

## Chapter 6

**Comprehensions and iterators**

### 6.1  Filters in list comprehensions

Pages 134 and 135  ·  [Original program](studies/first/Study51.py)  ·  [Revised program](studies/change/Study51.py)

**1.** Keep quantities of at least four.

```python
q = [1, 0, 4, 8]
cost = [8 / x for x in q if x >= 4]
print(cost)
```

**Revised output**

```text
[2.0, 1.0]
```

The first valid quantity previously contributed eight units of cost. The stronger filter discards that observation altogether. No placeholder remains for the rejected row.

**2.** Does the filter run before the division even though it appears at the end of the expression?

Yes. Each candidate passes the condition before contributing a value. That evaluation order keeps the zero denominator out of the division.

**Repair to the original program, line 2**

```python
cost = [8 / x for x in q if x > 0]
```

The revised filter lets a zero reach the division. Decide whether this quantity deserves exclusion or a missing output.

### 6.2  Conditionals in list comprehensions

Pages 136 and 137  ·  [Original program](studies/first/Study52.py)  ·  [Revised program](studies/change/Study52.py)

**1.** Drop missing averages instead of marking them.

```python
q = [2, 0, 4]
p = [8 / x for x in q if x]
print(p, len(p))
```

**Revised output**

```text
[4.0, 2.0] 2
```

The price 2.0 moves from position two to position one. The index shared with the original quantity series would now associate that price with zero shares.

**2.** Would the original expression compute an average for a quantity of minus two?

It would return minus four. Any nonzero integer counts as true, so a positive-volume policy needs the stronger condition `x > 0`.

**Repair to the original program, line 2**

```python
p = [8 / x if x else None for x in q]
```

The conditional expression must supply a value when the quantity fails. Restore it before the comprehension loop begins.

### 6.3  Duplicate keys in dict comprehensions

Pages 138 and 139  ·  [Original program](studies/first/Study53.py)  ·  [Revised program](studies/change/Study53.py)

**1.** Traverse the records in reverse order.

```python
rows = [("A", 25), ("B", 40), ("A", 26)]
last = {s: p for s, p in reversed(rows)}
print(last["A"])
```

**Revised output**

```text
25
```

The older observation reaches the dictionary last and replaces 26. The source still contains three observations. The choice of traversal decides which price the report retains.

**2.** How many distinct symbols appear in the resulting dictionary, and what happened to the earlier price?

The mapping has two keys. The later price replaces the previous value for A without creating another entry.

**Repair to the original program, line 2**

```python
last = {s: p for s, p in rows}
```

The key and value form a single output expression. The iterator begins with a keyword rather than another comma.

### 6.4  Nested for clauses in comprehensions

Pages 140 and 141  ·  [Original program](studies/first/Study54.py)  ·  [Revised program](studies/change/Study54.py)

**1.** Group the output by time before instrument.

```python
names = ["A", "B"]
times = [1, 2]
pairs = [(s, t) for t in times for s in names]
for pair in pairs:
    print(*pair)
```

**Revised output**

```text
A 1
B 1
A 2
B 2
```

The two middle records exchange places. Both traversals cover the same four pairs, yet a consumer expecting the two prices from time one together requires the revised order.

**2.** If you add a third time, how many records arise from the two symbols? Which loop changes fastest?

Each symbol pairs with three times, producing six records. The rightmost loop advances fastest, so time varies first in the original.

**Repair to the original program, line 3**

```python
pairs = [(s, t) for s in names for t in times]
```

Every loop clause names both its target and its source. Put the membership keyword between them.

### 6.5  Generator expressions and next()

Pages 142 and 143  ·  [Original program](studies/first/Study55.py)  ·  [Revised program](studies/change/Study55.py)

**1.** Inspect all the movements before the summation.

```python
moves = (x - 100 for x in [98, 102, 106])
print(list(moves))
print(sum(moves))
```

**Revised output**

```text
[-2, 2, 6]
0
```

The first run sums the final two values. The extra inspection in the revised run drains the generator, leaving `sum` an empty input. Its default starting value is zero.

**2.** How would you keep the same movements available for both the inspection and a full sum?

Build a list with square brackets. Read the first value using `moves[0]` and pass the full list to `sum` for a total of six.

**Repair to the original program, line 2**

```python
print(next(moves))
```

Generators advance by iteration. Retrieve the next item without requesting a stored position.

### 6.6  Generator input with yield and send()

Pages 144 and 145  ·  [Original program](studies/first/Study56.py)  ·  [Revised program](studies/change/Study56.py)

**1.** Turn the last sale into a purchase.

```python
def book():
    pos = 0
    while True:
        change = yield pos
        pos += change

g = book()
print(next(g), g.send(8), g.send(3))
```

**Revised output**

```text
0 8 11
```

Both runs start at zero and reach eight on the first update. The final message now moves the position up three instead of down three. The generator kept the same balance across calls.

**2.** Why is the first call to `next` necessary before sending a nonzero change into the generator?

It runs the body up to its first suspension. The waiting `yield` expression can then receive a value from the caller.

**Repair to the original program, line 8**

```python
print(next(g), g.send(8), g.send(-3))
```

Before a generator can receive a number, advance it to the first suspension point.

### 6.7  Iteration with yield from

Pages 146 and 147  ·  [Original program](studies/first/Study57.py)  ·  [Revised program](studies/change/Study57.py)

**1.** Preserve the batch boundaries, including the empty batch.

```python
def events(batches):
    for batch in batches:
        yield batch

data = [[2, 4], [], [3]]
print(list(events(data)))
```

**Revised output**

```text
[[2, 4], [], [3]]
```

The delegated form emits three numbers and has nothing to emit for the middle batch. The second version also emits three objects, but they are lists. The count alone would miss the difference.

**2.** If a batch were the string `"AB"`, what would the original delegation contribute to the output?

The string supplies individual characters when traversed. Delegation would yield A followed by B as two separate elements of the resulting list.

**Repair to the original program, line 3**

```python
        yield from batch
```

The delegation expression needs an iterable to forward. The current batch is already bound by the loop.

### 6.8  Adjacent groups with itertools.groupby

Pages 148 and 149  ·  [Original program](studies/first/Study58.py)  ·  [Revised program](studies/change/Study58.py)

**1.** Count across the full file by putting equal symbols together first.

```python
from itertools import groupby
names = ["ABC", "ABC", "XYZ", "ABC"]
for k, group in groupby(sorted(names)):
    print(k, len(list(group)))
```

**Revised output**

```text
ABC 3
XYZ 1
```

Three consecutive runs become two symbol totals. The sort destroys the information about when ABC activity resumed. Keep the original order when the research question concerns runs.

**2.** Why is the count computed before the loop requests the next group?

The groups draw from one underlying iterator. When you advance to the next key, the iterator consumes the remaining items of the previous group, so save its contents first.

**Repair to the original program, line 3**

```python
for k, group in groupby(names):
```

Each group contributes a key and an iterator. Its count becomes available after consuming that iterator.

### 6.9  Composite sort keys and sorted()

Pages 150 and 151  ·  [Original program](studies/first/Study59.py)  ·  [Revised program](studies/change/Study59.py)

**1.** Give a later sequence priority at an equal price.

```python
orders = [(5, 3), (6, 2), (5, 1)]
def priority(row):
    price, seq = row
    return -price, -seq

print(sorted(orders, key=priority))
```

**Revised output**

```text
[(6, 2), (5, 3), (5, 1)]
```

Price six remains ahead of price five. Within price five the more recent order jumps ahead. The sign of the second key decides which order would get the next available share.

**2.** If two orders share both priority fields, which one appears first after sorting?

Python's sort is stable. Equal comparison keys leave the earlier input record ahead of the later one, even when other fields differ.

**Repair to the original program, line 6**

```python
print(sorted(orders, key=priority))
```

The sorter supplies a row when it calls the key. Pass a callable without invoking it first.

### 6.10  Key functions in min()

Pages 152 and 153  ·  [Original program](studies/first/Study60.py)  ·  [Revised program](studies/change/Study60.py)

**1.** When ask prices tie, prefer the larger available size.

```python
rows = [(5, 30), (5, 70), (6, 100)]
best = min(rows, key=lambda x: (x[0], -x[1]))
print(best)
```

**Revised output**

```text
(5, 70)
```

The selection still minimizes the price. Within the two cheapest quotes, −70 is smaller than −30. The original pair retains the positive quantity for the downstream calculation.

**2.** How could you represent the absence of an offer if the input list becomes empty?

Pass `default=None` to `min` along with the key. The empty iterable then produces the chosen marker, which the caller must handle.

**Repair to the original program, line 2**

```python
best = min(rows, key=lambda x: x[0])
```

Each quote contains two components. Read price from slot zero and size from slot one.

### Chapter 6 review, pages 154 and 155

**1.** You are given `[2, 0, 5]` and a cost of 20 for each row. Write a comprehension that keeps three output positions and represents the missing average without evaluating an invalid division.

Use `[20 / q if q else None for q in sizes]`. The middle expression selects the missing marker before attempting division. The result is `[10.0, None, 4.0]` and still lines up with a separate three-row time series.

**2.** After `g = (x * 2 for x in [3, 5, 8])`, a colleague calls `next(g)` and then `sum(g)` twice. Give all three results and explain the changing state.

The first call removes six from the stream. The next consumes ten and sixteen and reports 26. The last call sees an exhausted generator and returns zero. Rebuild the generator or store the results to perform another full traversal.

**3.** Each bid is a pair of price and arrival number. Sort `[(9, 1), (10, 4), (10, 2)]` by highest price and earliest arrival. What is the correct first pair?

Pass `key=lambda row: (-row[0], row[1])` to `sorted`. Negated prices put ten ahead of nine. Within the two equal prices, ascending arrival number places `(10, 2)` first. If you reversed the full tuple, you would reverse time priority as well.

## Chapter 7

**Classes and special methods**

### 7.1  Class and instance attributes

Pages 157 and 158  ·  [Original program](studies/first/Study61.py)  ·  [Revised program](studies/change/Study61.py)

**1.** Leave both instances to read the class attribute.

```python
class Order:
    lot = 100

a, b = Order(), Order()
Order.lot = 50
print(a.lot, b.lot)
```

**Revised output**

```text
50 50
```

The change to the class now reaches both objects. Before the edit, the attribute on a took precedence over the new class value. This lookup rule becomes important when many orders share a setting.

**2.** What happens if you delete `a.lot` after assigning 50 to the class?

The instance loses its own value. The next lookup reaches the class and returns 50, just as it does for the other object.

**Repair to the original program, line 1**

```python
class Order:
```

The class name ends its header. Mark the beginning of its body before indenting the default lot.

### 7.2  Bound methods and self

Pages 159 and 160  ·  [Original program](studies/first/Study62.py)  ·  [Revised program](studies/change/Study62.py)

**1.** Route the second update to the original book.

```python
class Book:
    def __init__(self):
        self.q = 0
    def fill(self, x):
        self.q += x

a, b = Book(), Book()
a.fill(2)
Book.fill(a, 5)
print(a.q, b.q)
```

**Revised output**

```text
7 0
```

Both postings now reach the same instance and the second one keeps its starting balance. The method uses its first argument to decide which quantity changes.

**2.** What would `a.fill(2)` return to a caller trying to store the updated quantity?

The method modifies the object but reaches its end without a return statement. Read `a.q` afterward or return the balance from the method.

**Repair to the original program, line 9**

```python
Book.fill(b, 5)
```

The method was selected through the class. Supply the book that should receive the five shares.

### 7.3  Alternate constructors with @classmethod

Pages 161 and 162  ·  [Original program](studies/first/Study63.py)  ·  [Revised program](studies/change/Study63.py)

**1.** Bypass the conversion and inspect the stored representation.

```python
class Quote:
    def __init__(self, cents):
        self.cents = cents
    @classmethod
    def read(cls, text):
        return cls(text)

x = Quote.read("0050")
print(x.cents, type(x.cents).__name__)
```

**Revised output**

```text
0050 str
```

The method still returns a Quote. Its field now preserves the leading zeros and has type string. The check on the outer object's type alone would miss the change.

**2.** Why construct the result with `cls` if a future subclass will reuse this reader?

The class that receives the call becomes `cls`. The compatible subclass can therefore create its own instances through the inherited method.

**Repair to the original program, line 6**

```python
        return cls(int(text))
```

The text fails integer conversion inside the constructor call. Pass the original numerical field through the parser.

### 7.4  Computed attributes with @property

Pages 163 and 164  ·  [Original program](studies/first/Study64.py)  ·  [Revised program](studies/change/Study64.py)

**1.** Improve the bid instead of raising the offer.

```python
class Market:
    bid, ask = 100, 103
    @property
    def width(self):
        return self.ask - self.bid

m = Market()
old = m.width
m.bid = 102
print(old, m.width)
```

**Revised output**

```text
3 1
```

The saved width remains three cents. The second property access computes a one-cent spread because the offer stayed at 103 while the bid rose to 102.

**2.** If the offer drops to 99 against the original bid, what does the property return?

The subtraction produces minus one. The property calculates a width whenever requested, leaving validation of crossed quotes to a separate rule.

**Repair to the original program, line 3**

```python
    @property
```

Empty parentheses construct a property object before Python can supply the getter. Decorate with the callable itself.

### 7.5  Dataclasses and default_factory

Pages 165 and 166  ·  [Original program](studies/first/Study65.py)  ·  [Revised program](studies/change/Study65.py)

**1.** Pass the first list as an explicit argument for the second object.

```python
from dataclasses import dataclass, field

@dataclass
class Book:
    ids: list = field(default_factory=list)

a = Book()
b = Book(a.ids)
a.ids.append("E7")
print(a, b)
```

**Revised output**

```text
Book(ids=['E7']) Book(ids=['E7'])
```

The explicit argument bypasses the factory for b. The two books now refer to the same list, so an update through one shows up through both.

**2.** Why does `default_factory` receive `list` without parentheses?

The dataclass needs a callable it can invoke whenever an instance needs a default. The immediate call in the declaration would supply an object instead.

**Repair to the original program, line 5**

```python
    ids: list = field(default_factory=list)
```

The initializer needs a callable it can invoke on each construction. You need a callable in that role.

### 7.6  Dataclass ordering and field comparison

Pages 167 and 168  ·  [Original program](studies/first/Study66.py)  ·  [Revised program](studies/change/Study66.py)

**1.** Exclude sequence numbers from the comparison.

```python
from dataclasses import dataclass, field

@dataclass(order=True)
class Ask:
    price: int
    seq: int = field(compare=False)

x = Ask(50, 7)
y = Ask(50, 4)
print(min(x, y), x == y)
```

**Revised output**

```text
Ask(price=50, seq=7) True
```

Both instances now compare equal. With nothing to break the tie, `min` keeps its first argument. The sequence number remains available for display despite its exclusion from equality.

**2.** Suppose the second price rises to 51. Can its lower sequence number still win the original comparison?

Price is the first comparison field. Once those values differ, sequence has no effect, and the offer at 50 wins.

**Repair to the original program, line 3**

```python
@dataclass(order=True)
```

Generated ordering requires compatible generated equality. Restore equality before asking the decorator to compare instances.

### 7.7  Method overrides and super()

Pages 169 and 170  ·  [Original program](studies/first/Study67.py)  ·  [Revised program](studies/change/Study67.py)

**1.** Charge a fixed amount in addition to the variable fee.

```python
class Base:
    def fee(self, q):
        return q * 2

class Desk(Base):
    def fee(self, q):
        return 25 + super().fee(q)

print(Desk().fee(8), Desk().fee(20))
```

**Revised output**

```text
41 65
```

The original method applied a minimum. The new one adds 25 to each base charge. Twenty shares already cleared the minimum, yet the fixed part still applies.

**2.** Which integer quantity first pushes the proportional fee above the minimum in the original method?

Twelve shares cost 24 before applying the minimum. Thirteen cost 26, so the inherited calculation first takes over at thirteen.

**Repair to the original program, line 7**

```python
        return max(25, super().fee(q))
```

The class named super must be called to obtain the lookup proxy for this instance.

### 7.8  Mapping patterns and case guards

Pages 171 and 172  ·  [Original program](studies/first/Study68.py)  ·  [Revised program](studies/change/Study68.py)

**1.** Send a fill with a zero quantity through the same patterns.

```python
row = {"kind": "fill", "q": 0, "id": 7}
match row:
    case {"kind": "fill", "q": q} if q > 0:
        print("post", q)
    case {"kind": "fill"}:
        print("review")
    case _:
        print("unknown")
```

**Revised output**

```text
review
```

The first shape still matches, but the guard fails. The second case requires the event kind and catches the questionable fill before the wildcard can run.

**2.** Would the original pattern reject this fill because it also contains the key `id`?

Mapping patterns permit additional keys. Both requested fields exist here, and the positive quantity satisfies the guard, so the fill reaches the first branch.

**Repair to the original program, line 3**

```python
    case {"kind": "fill", "q": q} if q > 0:
```

Close the mapping pattern after its final binding. The quantity guard belongs outside the braces.

### 7.9  Membership tests with __contains__

Pages 173 and 174  ·  [Original program](studies/first/Study69.py)  ·  [Revised program](studies/change/Study69.py)

**1.** Require a live position for membership.

```python
class Book:
    def __init__(self):
        self.q = {"A": 0, "B": 4}
    def __contains__(self, key):
        return self.q.get(key, 0) != 0

b = Book()
print("A" in b, "B" in b, "C" in b)
```

**Revised output**

```text
False True False
```

The flat symbol A drops out even though its history remains in the dictionary. B still qualifies and the missing C receives zero from the fallback.

**2.** How would `"B" not in b` use the membership method already defined?

Python asks whether B belongs to the book and negates the answer. Since B exists in the stored mapping, the expression returns false.

**Repair to the original program, line 5**

```python
        return key in self.q
```

The membership check looks up a field that the initializer never assigned. Trace the mapping name back to its definition.

### 7.10  Function caching with lru_cache

Pages 175 and 176  ·  [Original program](studies/first/Study70.py)  ·  [Revised program](studies/change/Study70.py)

**1.** Leave room for one quantity and count the calls again.

```python
from functools import lru_cache

@lru_cache(maxsize=1)
def fee(q):
    print("compute", q)
    return 3 * q

print(sum(fee(q) for q in [2, 4, 2]))
print(fee.cache_info().hits)
```

**Revised output**

```text
compute 2
compute 4
compute 2
24
0
```

The bill stays at 24. With room for one key, four evicts two before the last request. Any cached calculation depending on a changing fee schedule would need that schedule in the key.

**2.** If the function starts reading a changing external fee rate, why could a repeated quantity give the wrong amount?

The rate would be absent from the cache key. Pass it as another argument or invalidate the cache whenever the schedule changes.

**Repair to the original program, line 3**

```python
@lru_cache(maxsize=2)
```

The cache limit counts whole entries. Use a nonnegative integer for the bounded cache in this exercise.

### Chapter 7 review, pages 177 and 178

**1.** Suppose the class has `rate = 3`. Two instances are created and one receives `a.rate = 0` before the class rate changes to five. Which rate reaches each instance?

The first instance has its own attribute with value zero. The other still consults the class and sees five. If the class attribute later changes again, the second lookup will follow it while the first stays at zero.

**2.** Choose between a property and a class method for calculating a spread from the current quote and for constructing a quote from a text record. How does the first argument differ?

Give the spread a property whose first parameter is `self`, the quote instance holding both prices. Give the reader a class method whose first parameter is `cls`. It can parse the record and construct a quote by calling that class.

**3.** Two pending orders have equal prices and distinct sequence numbers. You want equality to depend on price alone. How do you configure a dataclass, and what happens to ordering at equal prices?

Declare `@dataclass(order=True)` and mark the sequence with `field(compare=False)`. The generated comparisons skip that field, so the two orders compare equal. The sort preserves their input order, which may differ from arrival order if the records came from separate files.

## Chapter 8

**Exceptions, I/O and concurrency**

### 8.1  The try, except and else clauses

Pages 180 and 181  ·  [Original program](studies/first/Study71.py)  ·  [Revised program](studies/change/Study71.py)

**1.** Supply text that describes a whole quantity.

```python
raw = "12"
try:
    value = int(raw)
except ValueError:
    print("reject", raw)
else:
    print("accept", value)
```

**Revised output**

```text
accept 12
```

Conversion now succeeds and the acceptance branch has a number to print. Neither version establishes how the desk should round a fractional quantity.

**2.** What is the difference between converting the string `"12.5"` and the number `12.5` with `int`?

The string violates the integer text grammar. The numeric value can be converted by truncation toward zero, yielding 12 and losing the fraction.

**Repair to the original program, line 4**

```python
except ValueError:
```

The type of the input is valid text. Its contents cannot represent an integer, which selects a different exception class.

### 8.2  Exception chaining with raise from

Pages 182 and 183  ·  [Original program](studies/first/Study72.py)  ·  [Revised program](studies/change/Study72.py)

**1.** Suppress the explicit cause while keeping the message.

```python
def read(x):
    try:
        return int(x)
    except ValueError as err:
        raise RuntimeError("row 8") from None

try:
    read("x")
except RuntimeError as err:
    print(err, type(err.__cause__).__name__)
```

**Revised output**

```text
row 8 NoneType
```

The printed cause now has type NoneType. Python can still retain the original exception as context, but the standard traceback suppresses that chain when an explicit cause of None is supplied.

**2.** What would a bare `raise` inside the first handler do to the outer handler?

It would propagate the original `ValueError` again. The outer handler catches `RuntimeError`, so it would miss the original conversion failure.

**Repair to the original program, line 5**

```python
        raise RuntimeError("row 8") from err
```

The outer handler expects a reporting exception. Any missing-key error bypasses that handler, even with the same cause.

### 8.3  Return paths through finally

Pages 184 and 185  ·  [Original program](studies/first/Study73.py)  ·  [Revised program](studies/change/Study73.py)

**1.** Take the normal acceptance path instead of returning early.

```python
def quote(p):
    try:
        if p <= 0:
            return "reject"
        return "accept"
    finally:
        print("close journal")

print(quote(12))
```

**Revised output**

```text
close journal
accept
```

Both runs close the journal before the outer print receives the result. The return inside the cleanup clause could mask the pending result or an exception, so keep that clause focused on cleanup.

**2.** What would happen to a pending return if the cleanup block raised an exception of its own?

The new exception would leave the function in place of the return value. The outer print would never receive its argument.

**Repair to the original program, line 6**

```python
    finally:
```

The cleanup keyword opens a new block at the same indentation as the protected block. End its header accordingly.

### 8.4  Context managers and StringIO

Pages 186 and 187  ·  [Original program](studies/first/Study74.py)  ·  [Revised program](studies/change/Study74.py)

**1.** Move the last inspection inside the file context.

```python
from io import StringIO

with StringIO("ABC\nXYZ\n") as f:
    print(f.readline().strip())
    print(f.closed)
```

**Revised output**

```text
ABC
False
```

The earlier inspection took place after the context manager closed the file. The indented check reads false because the handle is still usable at that point. It closes immediately afterward.

**2.** What would a second call to `readline` inside the same block retrieve?

The first read advances the cursor through its newline. The second retrieves XYZ and its newline, which `strip` can remove for display.

**Repair to the original program, line 4**

```python
    print(f.readline().strip())
```

Compare the capitalization with the method defined on the text stream. This name uses lowercase throughout.

### 8.5  Quoted fields with csv.reader

Pages 188 and 189  ·  [Original program](studies/first/Study75.py)  ·  [Revised program](studies/change/Study75.py)

**1.** Replace the reader with a plain string split.

```python
import csv

line = '"ABC, Inc",12,40'
row = line.split(",")
print(len(row), row[0])
```

**Revised output**

```text
4 "ABC
```

The extra comma moves the quantity to a different index. The first field now retains a stray quotation mark as evidence that the delimiter was inside a quoted value.

**2.** Which type does the reader use for the field containing twelve shares?

The default CSV reader returns text fields. Apply `int(row[1])` after parsing to turn the second field into a whole number.

**Repair to the original program, line 4**

```python
row = next(csv.reader([line]))
```

The CSV separator occupies one character. Omit the keyword to accept the default comma.

### 8.6  JSON numbers and parse_float

Pages 190 and 191  ·  [Original program](studies/first/Study76.py)  ·  [Revised program](studies/change/Study76.py)

**1.** Preserve the decimal scale supplied in the message.

```python
import json
from decimal import Decimal

s = '{"price": 25.10}'
p = json.loads(s, parse_float=Decimal)["price"]
print(type(p).__name__, p)
```

**Revised output**

```text
Decimal 25.10
```

The numeric reading still describes the same quoted level. Decimal retains the trailing zero, which can matter to an export format. Integer input would use the separate integer conversion hook.

**2.** Would the decimal parsing hook also change a numeric value enclosed in quotes in the JSON document?

Quoted values represent strings. The decoder leaves them as text, so any decimal conversion must then follow an explicit schema rule.

**Repair to the original program, line 5**

```python
p = json.loads(s)["price"]
```

The decoder expecting a file tries to read from it. Here the argument already contains the JSON text.

### 8.7  UTC offsets and astimezone()

Pages 192 and 193  ·  [Original program](studies/first/Study77.py)  ·  [Revised program](studies/change/Study77.py)

**1.** Attach the UTC label while keeping the displayed hour fixed.

```python
from datetime import datetime, timezone

t = datetime.fromisoformat("2025-01-02T09:30-05:00")
u = t.replace(tzinfo=timezone.utc)
print(u.isoformat(), t == u)
```

**Revised output**

```text
2025-01-02T09:30:00+00:00 False
```

The new label moves the instant five hours earlier. The two timestamps now compare unequal even though both still display 09:30 in their respective zones.

**2.** If the local clock advances an hour next summer, can this single offset tell you the new opening time?

The offset describes one relationship to UTC. Use a named time zone with transition rules to interpret an exchange calendar across clock changes.

**Repair to the original program, line 3**

```python
t = datetime.fromisoformat("2025-01-02T09:30-05:00")
```

The year gained a digit. Restore the four-digit calendar format before changing any time zone logic.

### 8.8  Generator contexts with @contextmanager

Pages 194 and 195  ·  [Original program](studies/first/Study78.py)  ·  [Revised program](studies/change/Study78.py)

**1.** Return a symbol and a sequence number as the context value.

```python
from contextlib import contextmanager

@contextmanager
def session():
    print("open")
    try:
        yield ("ABC", 2)
    finally:
        print("close")

with session() as name:
    print(name)
```

**Revised output**

```text
open
('ABC', 2)
close
```

The caller receives the pair as one tuple. The order of the opening and closing messages stays fixed because the number of suspensions has not changed.

**2.** What does the code before `yield` accomplish, and when does execution resume after it?

Entry runs the setup and supplies the yielded value to the block. When the block exits, the generator resumes so its cleanup can run.

**Repair to the original program, line 7**

```python
        yield "ABC"
```

The manager must reach one suspension before the body starts. The empty delegated sequence provides none.

### 8.9  Coroutine results with asyncio.gather

Pages 196 and 197  ·  [Original program](studies/first/Study79.py)  ·  [Revised program](studies/change/Study79.py)

**1.** Repair the second divisor while keeping the scheduling code.

```python
import asyncio
async def price(q):
    return 60 // q
async def main():
    jobs = [price(3), price(4)]
    out = await asyncio.gather(
        *jobs, return_exceptions=True)
    print([type(x).__name__ for x in out])
asyncio.run(main())
```

**Revised output**

```text
['int', 'int']
```

The second slot now holds an integer. The original slot held a division exception because the caller requested exception objects. No ordering assumption about task completion was needed.

**2.** If the second coroutine finishes first, which result appears first in the returned list?

The order follows the arguments supplied to `gather`. The first coroutine's result occupies the first position even if it finishes later.

**Repair to the original program, line 6**

```python
    out = await asyncio.gather(
```

The closing character already belongs to a function call. Match its opener to the operation applied to the awaitables.

### 8.10  ThreadPoolExecutor.map and result order

Pages 198 and 199  ·  [Original program](studies/first/Study80.py)  ·  [Revised program](studies/change/Study80.py)

**1.** Reverse submission order and compare the list with its sum.

```python
from concurrent.futures import ThreadPoolExecutor

def value(pair):
    q, p = pair
    return q * p

rows = [(2, 50), (4, 30), (1, 90)]
with ThreadPoolExecutor(max_workers=2) as pool:
    out = list(pool.map(value, reversed(rows)))
print(out, sum(out))
```

**Revised output**

```text
[90, 120, 100] 310
```

The returned list reverses with submission order. Addition of the integer amounts still gives 310, so the total cannot catch a change in row alignment. Worker count alone offers no guarantee of a speedup.

**2.** If one worker raises an exception, at what point can the main thread encounter it in this example?

The iterator reports the failure when consumption reaches that input's position. Here `list` drives consumption, so construction of the complete result fails.

**Repair to the original program, line 8**

```python
with ThreadPoolExecutor(max_workers=2) as pool:
```

The worker pool needs at least one worker. Zero is not a request for automatic capacity.

### Chapter 8 review, pages 200 and 201

**1.** The row contains the text `"3.5"` in a whole-share field. How should the reader distinguish a rejected conversion from a later error while still closing its file?

Use `with open(path) as f` followed by a colon and an indented body. Wrap the integer conversion in a narrow `try` with `except ValueError`. Put downstream processing in `else` or after a successful conversion so its errors keep their own meaning.

**2.** One company name contains a comma and its quoted CSV field precedes the quantity and price. Which parser preserves all three fields? How would you keep a price such as 12.30 in decimal form?

Use `csv.reader` to respect the field delimiters and quotes. Pass the original text of the third field into `Decimal(row[2])`. Conversion through a binary float can change the value and lose the original decimal scale.

**3.** Two coroutines receive quantities four and zero. One returns 15 and the other raises a division error. How can the caller keep both outcomes aligned with their requests?

Use `await asyncio.gather(*jobs, return_exceptions=True)` inside a coroutine. The returned list follows input order and carries the ordinary exception in the second position. Check each outcome before downstream arithmetic so the failed request retains its identity.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  9.1 Integer arithmetic with divmod()

Exercise on page 203  ·  Solution on page 229

Give the buyer 65,035 cents. How many whole shares fit after the entry fee, how much remains and what profit survives both fees? Compound two separate gains of 2% as well.

The 35-cent entry fee leaves 65,000 cents, enough for 13 shares with nothing left. Their gain of 1,625 cents less 70 cents in fees gives $15.55. Two gains of 2% multiply wealth by 1.0404, a return of 4.04%.

```python
cash = 65_035
shares, left = divmod(cash - fee, price)
gain = shares * (5_125 - price) - 2 * fee
print(shares, left, gain / 100)
print(f"{1.02 ** 2 - 1:.2%}")
```

### Exercise 2  9.2 String methods and Decimal conversion

Exercise on page 204  ·  Solution on page 229

Check whether the input line contains `ABC`. Display the line with a quantity of eight, then inspect the original quantity.

Membership returns `True`. The call to `replace` produces a new string containing eight. Since the assignment to `line` still refers to the original text, its middle field remains `12`.

```python
print("ABC" in line)
print(line.replace("12", "8").strip())
print(line.split(",")[1])
```

### Exercise 3  9.3 Boolean expressions and None

Exercise on page 206  ·  Solution on page 230

Remove the offer and pause the desk. Which message appears? Resume the desk while keeping the offer absent.

Set the inputs before the first `if` and rerun the branch twice. With `active = False` the first test selects `paused`. Once `active = True`, the next test finds `None` and selects `missing`. Even an eligible quote would still need a separate fill confirmation.

```python
ask = None
active = False
# Set active = True for the second run.
```

### Exercise 4  9.4 List slicing, copying and aliasing

Exercise on page 207  ·  Solution on page 230

Store a bid of 53 and an offer of 54 as a tuple. Unpack both values, try to replace the first slot and make a tuple containing just the bid.

Once unpacked, `bid` holds 53 and `ask` holds 54. The tuple keeps its slots fixed, so assignment to the first raises `TypeError`. Notice how the comma in `(bid,)` creates a one-element tuple. Parentheses by themselves would leave us with the integer.

```python
quote = (53, 54)
bid, ask = quote
try:
    quote[0] = 52
except TypeError:
    print(bid, ask, (bid,))
```

### Exercise 5  9.5 Iteration with range() and for

Exercise on page 208  ·  Solution on page 231

Use three closes of 100, 110 and 99. Compare the sum of the two returns with the compounded result.

The gain of 10% and the loss of 10% add to zero apart from rounding. Yet ten percent of 110 costs eleven, a dollar more than the gain. Final wealth is 99% of starting wealth, so the return is −1%.

```python
prices = [100, 110, 99]
a = prices[1] / prices[0] - 1
b = prices[2] / prices[1] - 1
print(round(a + b, 10))
print(f"{(1 + a) * (1 + b) - 1:.2%}")
```

### Exercise 6  9.6 Nested tests and loop termination

Exercise on page 209  ·  Solution on page 231

Replace 47 with 49 and rerun both loops. Then move the gap to the start. What changes in each report?

Both paths give `no observed breach` because every known price exceeds 48. The first path has one observation before the gap, the second has zero. Neither report tells us whether a breach occurred during the gap.

```python
path = [52, None, 49, 49, 51]
# Substitute this path on the second run.
# path = [None, 52, 49, 49, 51]
```

### Exercise 7  9.8 Type hints and keyword arguments

Exercise on page 212  ·  Solution on page 231

Call `net_return(52, 50, 0.08)`. Explain the error and repair the call without changing the function.

The star in the definition requires the caller to name `cost`. Python raises `TypeError` for a third positional argument. Name the cost and the loss grows from 2 to 2.08. Relative to the 52 paid, the return is −4%.

```python
r = net_return(52, 50, cost=0.08)
print(f"{r:.2%}")
```

### Exercise 8  9.9 Comprehensions and strict zip()

Exercise on page 213  ·  Solution on page 232

Omit the last size from the pairing. Restore it and reverse the names. Which error can `strict=True` detect?

When the shorter list ends, conversion to a list raises `ValueError`. Reverse all three names and the lengths still agree. Now XYZ gets 15 and ABC gets −4, so a separate check on the order of the symbols is needed.

```python
try:
    list(zip(names, sizes[:-1], strict=True))
except ValueError:
    print("Unequal lengths")
pairs = zip(names[::-1], sizes, strict=True)
print(list(pairs))
```

### Exercise 9  9.10 Exceptions and finite number checks

Exercise on page 214  ·  Solution on page 232

Try `"inf"` and `"-1"` in place of `"oops"`. Where does each value fail the price check?

Both strings convert to numbers. Infinity fails `isfinite`, whereas −1 passes that check and then fails the positive price rule for this instrument. Either rejection produces `invalid price`.

```python
for raw in ["inf", "-1"]:
    try:
        print(parse(raw))
    except ValueError as error:
        print(raw, error)
```

### Exercise 10  9.12 Instance state in a dataclass

Exercise on page 216  ·  Solution on page 233

Value the account at 5,000 cents. Check its cash and compare it with a new account whose starting cash is zero. What would `other = desk` change?

Seven shares remain. The 100-cent mark reduction cuts their value by 700 cents, leaving 65,625 cents including 30,625 in cash. By comparison, the new account holds no cash or shares. Assignment from `desk` would give both names access to the first account.

```python
other = Account(0)
print(desk.value(5_000), desk.cash)
print(other.cash, other.shares)
print(other is desk)
```

### Exercise 11  9.13 Rolling iterators with deque and yield

Exercise on page 218  ·  Solution on page 233

Ask for a window of five over the four observations. Compare `next(stream, None)` with a call that omits the fallback.

Four prices cannot fill the window. The generator ends without yielding a mean, so the first call returns `None`. Without a fallback, a call on an exhausted generator raises `StopIteration`.

```python
stream = rolling([9, 12, 15, 21], 5)
print(next(stream, None))
try:
    next(stream)
except StopIteration:
    print("No complete window")
```

### Exercise 12  9.14 Module imports and unittest

Exercise on page 219  ·  Solution on page 234

Change the expected loss of −200 to a gain of 200 in `test_pnl.py`. Run the tests and explain which sign to restore.

The sale at 5,000 cents loses 100 cents per share on two shares. Since the program returns −200, the comparison with 200 fails. Restore the negative expectation and rerun the suite. Keep explicit input checks in the function since Python can disable ordinary `assert` statements.

```python
self.assertEqual(profit(2, 5100, 5000), -200)
```

### Exercise 13  9.16 DataFrame.shift and rolling windows

Exercise on page 222  ·  Solution on page 234

Substitute `signal` for `held` in the profit calculation. Which dates now earn money? Explain the change and recover the original timing.

The same day's close selects gains of 2, 3 and 1 on Monday, Wednesday and Thursday. Their total of 6 requires advance knowledge. With the delay restored, Tuesday loses 3 and Thursday gains 1, giving −2. Sort dates and shift within each symbol on a larger panel.

```python
move = bars["close"] - bars["open"]
print((move * signal).sum())
held = signal.shift(1, fill_value=False)
print((move * held).sum())
```

### Exercise 14  9.17 Generator functions and tuple state

Exercise on page 223  ·  Solution on page 234

Set Monday's close to 5,000 cents. Which position changes and what happens to net profit?

The close equals the threshold and fails the strict comparison. Tuesday's loss of 310 cents drops out. Thursday still earns 100 cents less two fees of five, leaving 90 cents across all four days.

```python
trial = [("Mon", 4900, 5000)] + sample[1:]
rows = list(replay(trial))
print(rows[1], sum(row[2] for row in rows))
```

### Exercise 15  9.18 Regression tests with assert

Exercise on page 224  ·  Solution on page 235

Change `>` to `>=` in `replay.py`. Why do the existing tests pass? Add a test that detects the error, then restore the strict rule.

None of the earlier tests puts a previous close of 5,000 before a trading decision. Our new case puts that price on day A. With `>=` the desk buys the next day and the assertion fails. Restore `>` to keep it out.

```python
edge = [("A", 5000, 5000), ("B", 5000, 5100)]
rows = list(replay(edge))
assert rows[-1][1] is False
```

### Exercise 16  9.19 Closures and asynchronous generators

Exercise on page 225  ·  Solution on page 235

Pass every price through the filter with `lambda p: True`. Rewrite `collect` to accumulate the accepted prices without retaining their history.

The four values 49, 51, 50 and 52 sum to 202. Replace the old function and its call with these lines. Each pass keeps a running total, so a longer feed needs no list of past prices. The result becomes available once the feed ends.

```python
async def collect(test):
    total = 0
    async for p in quotes():
        if test(p):
            total += p
    return total

print(asyncio.run(collect(lambda p: True)))
```

### Exercise 17  9.20 Structural pattern matching and map()

Exercise on page 227  ·  Solution on page 236

Set the second fill price to 2,502 cents. Compare an extra acknowledgment with a duplicate of the first fill. How much does each change the shortfall?

The first fill saves 80 cents before its fee of ten. Once we include both fees of ten cents, the total comes to −60 cents. Another acknowledgment contributes zero. If we count the first fill twice, we deduct another 70 and get −130. Trade identifiers would let the desk detect the duplicate.

```python
events[-1] = ("fill", 60, 2502)
for more in [[], [("ack",)], [events[1]]]:
    print(sum(map(charge, events + more)))
```
