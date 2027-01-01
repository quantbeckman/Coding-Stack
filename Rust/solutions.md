# Rust | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 198 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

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

**Bindings, types and arithmetic**

### 1.1  let bindings and println! formatting

Pages 19 and 20  ·  [Original program](studies/first/Study01.rs)  ·  [Revised program](studies/change/Study01.rs)

**1.** Revise the price to 990 cents.

```rust
fn main() {
    let bid = 990;
    println!("Bid {bid} cents");
}
```

**Revised output**

```text
Bid 990 cents
```

The printed label stays fixed while the value between the words changes. Rust reads `bid` when the print statement runs, so the five-cent revision reaches the report.

**2.** Which part of the output would remain if the format string contained `"Bid cents"` without the braces?

Both words would still print. Without the named placeholder there is no request to display the value held in `bid`.

**Repair to the original program, line 3**

```rust
    println!("Bid {bid} cents");
```

Close the macro's argument list after the format string. The braces inside the text serve a different purpose.

### 1.2  Mutable bindings and compound assignment

Pages 21 and 22  ·  [Original program](studies/first/Study02.rs)  ·  [Revised program](studies/change/Study02.rs)

**1.** Apply a two-cent reduction with `-=` instead.

```rust
fn main() {
    let mut bid = 985;
    println!("{bid}");
    bid -= 2;
    println!("{bid}");
}
```

**Revised output**

```text
985
983
```

The two reports start at the same price. By the second line the distance between the revised bids is four cents because one moved up and the other down.

**2.** What price would the second line show if the same two-cent improvement ran twice before the final print?

Together the two updates add four cents to 985. The second print therefore shows 989 while the first remains at 985.

**Repair to the original program, line 2**

```rust
    let mut bid = 985;
```

The next statement revises the bid. Give the original binding permission to change before using compound assignment.

### 1.3  Variable shadowing with let

Pages 23 and 24  ·  [Original program](studies/first/Study03.rs)  ·  [Revised program](studies/change/Study03.rs)

**1.** Count the original bytes by removing `.trim()`.

```rust
fn main() {
    let size = "  120";
    println!("{}", size.len());
    let size = size.len();
    println!("{size}");
}
```

**Revised output**

```text
5
5
```

Both strings contain three digits, but the original text also contains two spaces. The new binding stores a length, so printing it reports the count rather than the field itself.

**2.** What happens to the measured width when the field contains a space between two digits and none around them?

Interior spaces survive trimming. With the value `"1 2"` both measurements give three bytes because neither end contains whitespace to remove.

**Repair to the original program, line 4**

```rust
    let size = size.trim().len();
```

Even a shadowed name needs one assignment sign. The expression on its right can inspect the older binding.

### 1.4  Typed constants and literal suffixes

Pages 25 and 26  ·  [Original program](studies/first/Study04.rs)  ·  [Revised program](studies/change/Study04.rs)

**1.** Change the lot definition to fifty shares.

```rust
fn main() {
    const LOT: u32 = 50;
    let orders = 3_u32;
    let shares = orders * LOT;
    println!("{shares} shares");
}
```

**Revised output**

```text
150 shares
```

Three orders still arrive. The share count falls by half because each unit in the input now represents half as many shares.

**2.** Is the number of shares ever updated inside the constant declaration, or does the calculation create a separate value?

Each calculation creates a separate share count. The lot definition remains unchanged and can serve another order in the same scope.

**Repair to the original program, line 2**

```rust
    const LOT: u32 = 100;
```

Unlike an ordinary inferred binding, a named constant needs its type between the name and the initializer.

### 1.5  Integer division and casts to f64

Pages 27 and 28  ·  [Original program](studies/first/Study05.rs)  ·  [Revised program](studies/change/Study05.rs)

**1.** Convert both operands to `f64` before dividing.

```rust
fn main() {
    let fee = 11_i64;
    let n = 4_i64;
    let avg = fee as f64 / n as f64;
    println!("{avg:.2}");
}
```

**Revised output**

```text
2.75
```

The first display has two decimal places but the average already lost its fraction. Once both operands are floating-point values, each fill receives 2.75 cents in the calculation.

**2.** If the fee were a refund of eleven cents, what value would the original integer calculation show after conversion?

Signed integer division truncates toward zero. The result is minus two, displayed as `-2.00` after conversion and formatting to two decimal places.

**Repair to the original program, line 4**

```rust
    let avg = (fee / n) as f64;
```

The fee and count are integers. Convert them before division if the calculation must retain the fractional charge.

### 1.6  Quotients and remainders with / and %

Pages 29 and 30  ·  [Original program](studies/first/Study06.rs)  ·  [Revised program](studies/change/Study06.rs)

**1.** Increase the order to 125 shares.

```rust
fn main() {
    let shares = 125;
    let block = 25;
    println!("{} blocks", shares / block);
    println!("{} left", shares % block);
}
```

**Revised output**

```text
5 blocks
0 left
```

The extra six shares complete one block. All 125 shares now fit into five blocks, leaving none outside them.

**2.** Which quantity can be reconstructed from four complete blocks, nineteen remaining shares and the block size in the program?

Four blocks contain one hundred shares. Add the nineteen outside those blocks to recover 119, the initial quantity presented to both operations.

**Repair to the original program, line 3**

```rust
    let block = 25;
```

Lot division and remainder here use whole shares. Keep the block size in the same integer type as the quantity.

### 1.7  Overflow detection with checked_add

Pages 31 and 32  ·  [Original program](studies/first/Study07.rs)  ·  [Revised program](studies/change/Study07.rs)

**1.** Add six shares instead of five.

```rust
fn main() {
    let shares: u8 = 250;
    let revised = shares.checked_add(6);
    println!("{revised:?}");
}
```

**Revised output**

```text
None
```

The first revision reaches the highest representable value and returns it in `Some`. One more share requires 256, so the absent result signals a need for a wider field.

**2.** Would a checked addition of zero to 250 return an absent value because the quantity did not change?

Zero is a valid increment. Since 250 remains representable, the method returns `Some(250)` even though no change occurred in the quantity.

**Repair to the original program, line 4**

```rust
    println!("{revised:?}");
```

The debug format belongs inside a macro invocation. Check the punctuation immediately after the print name.

### 1.8  Saturating and wrapping arithmetic

Pages 33 and 34  ·  [Original program](studies/first/Study08.rs)  ·  [Revised program](studies/change/Study08.rs)

**1.** Switch from `saturating_add` to `wrapping_add`.

```rust
fn main() {
    let count = 254_u8;
    let after = count.wrapping_add(3);
    println!("{after}");
}
```

**Revised output**

```text
1
```

The true count is 257. Saturation returns 255 and wrapping returns one. Either result would lose information if this field were meant to be an accurate total.

**2.** Could a displayed result of 255 distinguish an exact final count from an overflow when the program uses saturation?

No. Both an increase of one and an increase of three produce 255 from 254. Preserve an overflow indicator when that distinction matters.

**Repair to the original program, line 3**

```rust
    let after = count.saturating_add(3);
```

This counter has an unsigned type. Supply a positive increment to test saturation at its upper boundary.

### 1.9  Precision in format strings

Pages 35 and 36  ·  [Original program](studies/first/Study09.rs)  ·  [Revised program](studies/change/Study09.rs)

**1.** Print three decimal places on the first line.

```rust
fn main() {
    let price = 101.375_f64;
    println!("{price:.3}");
    println!("{}", price * 8.0);
}
```

**Revised output**

```text
101.375
811
```

The third digit becomes visible while the eight-share amount stays at 811. Even when the display shows fewer decimal places, multiplication still uses the original price.

**2.** Does the precision option on the first print also constrain how the product on the second line is displayed?

Each formatting invocation has its own instructions. The second uses its ordinary display field and prints 811 without two mandatory trailing zeros.

**Repair to the original program, line 3**

```rust
    println!("{price:.2}");
```

Keep the precision after the decimal point and remove the unsupported formatting letter that follows it.

### 1.10  UTF-8 byte and character counts

Pages 37 and 38  ·  [Original program](studies/first/Study10.rs)  ·  [Revised program](studies/change/Study10.rs)

**1.** Replace `"Paris"` with `"Par\u{ed}s"` using the Unicode escape for an accented i.

```rust
fn main() {
    let venue = "Par\u{ed}s";
    println!("{} bytes", venue.len());
    println!("{} chars", venue.chars().count());
}
```

**Revised output**

```text
6 bytes
5 chars
```

Both spellings have five scalar values. The accented letter needs an extra byte in UTF-8, which matters when a record reserves a fixed number of bytes for its name.

**2.** What byte count and scalar count would a single digit appended to the original venue name produce?

The original five ASCII letters each occupy one byte. Another ASCII digit contributes one byte and one scalar, bringing both totals to six.

**Repair to the original program, line 4**

```rust
    println!("{} chars", venue.chars().count());
```

Text cannot be indexed by a single integer. Iterate over its scalar values before counting them.

### Chapter 1 review, pages 39 and 40

**1.** The desk calculates the price of each share from `let paid = 407_i64;` and `let n = 4_i64;`. Compare `(paid / n) as f64` with `paid as f64 / n as f64`.

The first expression divides integers and obtains 101 before conversion. With floating-point division the second result is 101.75. Multiply either answer by four to see which calculation recovers all 407 cents in the original purchase amount.

**2.** The first bid is 99. Compare `let mut bid = 99; bid += 2;` with `let bid = 99; let bid = bid + 2;`. Explain which version permits a later change of type through another binding.

Both versions end with a value of 101. The first updates an existing integer and the second introduces a new binding. Either can later use another `let` to shadow the name with a different type, such as a formatted string.

**3.** The count starts at `253_u8` and increases by five. Predict what checked, saturating and wrapping addition each return. Which result makes an overflow visible to the caller without requiring a second calculation?

The actual sum is 258. Checked addition returns `None`, saturation returns 255 and wrapping returns two after subtracting 256. The absent checked result identifies failure without further interpretation. Either numeric value could also have arisen from a valid calculation.

## Chapter 2

**Control flow and pattern matching**

### 2.1  if and else as expressions

Pages 42 and 43  ·  [Original program](studies/first/Study11.rs)  ·  [Revised program](studies/change/Study11.rs)

**1.** Set `buy` to `false`.

```rust
fn main() {
    let buy = false;
    let price = if buy { 102 } else { 99 };
    println!("Price {price}");
}
```

**Revised output**

```text
Price 99
```

The lower price applies to the sale. Neither quoted price has changed, so the three-cent gap reflects the direction of the transaction.

**2.** Why does the semicolon follow the closing brace of the conditional rather than either of its two numerical prices?

Each block supplies a final expression to the conditional. The outer semicolon ends the binding after the selected value reaches `price`.

**Repair to the original program, line 3**

```rust
    let price = if buy { 102 } else { 99 };
```

Both price branches must agree on their result type. Remove the quotes around the sell price.

### 2.2  Branch priority in else if chains

Pages 44 and 45  ·  [Original program](studies/first/Study12.rs)  ·  [Revised program](studies/change/Study12.rs)

**1.** Replace both zeros with positive prices of 100.

```rust
fn main() {
    let (bid, ask) = (100, 100);
    let state = if bid <= 0 || ask <= 0 {
        "missing"
    } else if bid == ask {
        "locked"
    } else {
        "unequal"
    };
    println!("{state}");
}
```

**Revised output**

```text
locked
```

Equality holds in both samples. With a positive bid and ask, neither side of the initial `||` test holds, allowing the second branch to identify a locked quote.

**2.** How would the program classify a positive bid of 105 paired with a positive ask of 102?

Both prices pass the first check and differ, so the last branch reports `unequal`. This label does not distinguish crossed quotes from positive spreads.

**Repair to the original program, line 10**

```rust
    println!("{state}");
```

The closing quote completes the format string. Finish the surrounding print invocation before the semicolon.

### 2.3  Short-circuit evaluation of &&

Pages 46 and 47  ·  [Original program](studies/first/Study13.rs)  ·  [Revised program](studies/change/Study13.rs)

**1.** Use an empty record with zero cost and zero units.

```rust
fn main() {
    let (cost, units) = (0, 0);
    let eligible = units > 0 && cost / units < 20;
    println!("{eligible}");
}
```

**Revised output**

```text
false
```

The first decision uses a unit cost of seventeen. With no units the decision becomes false before a zero denominator can reach the division.

**2.** What decision follows for a total of sixty across three units, and which operator determines the boundary?

Sixty divided by three gives twenty. Because the comparison uses a strict less-than sign, equality fails even though the count is positive.

**Repair to the original program, line 3**

```rust
    let eligible = units > 0 && cost / units < 20;
```

Separate the guarded comparison from the report that follows it by terminating the eligibility binding.

### 2.4  Inclusive range patterns in match

Pages 48 and 49  ·  [Original program](studies/first/Study14.rs)  ·  [Revised program](studies/change/Study14.rs)

**1.** Raise the size to eleven.

```rust
fn main() {
    let size = 11;
    let band = match size {
        0 => "empty",
        1..=10 => "small",
        11..=50 => "medium",
        _ => "other",
    };
    println!("{band}");
}
```

**Revised output**

```text
medium
```

The last small trade has ten shares. One more share matches the next range, while the wildcard still covers every value outside the explicit cases.

**2.** Which label reaches the report for a quantity of zero, and why is it distinct from a small trade?

Zero matches the dedicated empty case. The first interval for small trades begins at one, keeping zero-size records in their own category.

**Repair to the original program, line 7**

```rust
        _ => "other",
```

One more integer pattern cannot cover every possible size. Reserve a wildcard branch for all unclassified values.

### 2.5  Variable bindings and match guards

Pages 50 and 51  ·  [Original program](studies/first/Study15.rs)  ·  [Revised program](studies/change/Study15.rs)

**1.** Lower the limit to fifteen shares.

```rust
fn main() {
    let cap = 15;
    let request = 18;
    match request {
        q if q > cap => println!("Excess {}", q - cap),
        q => println!("Accepted {q}"),
    }
}
```

**Revised output**

```text
Excess 3
```

Both patterns can bind the requested quantity. The guard now succeeds and the first arm reports the excess of three shares before the fallback can run.

**2.** How many shares of excess does the program report when the request equals the account limit?

No excess line appears. Equality fails the strict guard, so the next branch prints the accepted quantity, which equals the limit.

**Repair to the original program, line 5**

```rust
        q if q > cap => println!("Excess {}", q - cap),
```

The guard needs a logical test. Compare the bound quantity with the cap before computing excess shares.

### 2.6  Tuple patterns and wildcards

Pages 52 and 53  ·  [Original program](studies/first/Study16.rs)  ·  [Revised program](studies/change/Study16.rs)

**1.** Mark the ask as present as well.

```rust
fn main() {
    let sides = (true, true);
    let status = match sides {
        (true, true) => "two sides",
        (true, _) => "bid",
        (_, true) => "ask",
        _ => "empty",
    };
    println!("{status}");
}
```

**Revised output**

```text
two sides
```

The new pair would satisfy both of the first two patterns. Because the first match takes precedence, the report identifies a complete quote before it reaches the lone-bid case.

**2.** If the bid disappears while the ask remains available, which components of the matching arm matter?

With `(false, true)` the first two alternatives fail. The third accepts either bid status and requires a present ask, so it prints `ask`.

**Repair to the original program, line 4**

```rust
        (true, true) => "two sides",
```

Match the shape of the input. Two side flags require a pair of patterns in the first arm.

### 2.7  Return values from loop and break

Pages 54 and 55  ·  [Original program](studies/first/Study17.rs)  ·  [Revised program](studies/change/Study17.rs)

**1.** Require a size strictly above five.

```rust
fn main() {
    let mut size = 1;
    let first = loop {
        if size > 5 { break size; }
        size += 2;
    };
    println!("{first}");
}
```

**Revised output**

```text
7
```

Five meets the original boundary. The revised condition forces another pass and lands on seven, the next observable size in the sequence.

**2.** Can the original search ever visit size four before returning its result, and what property of the update explains this?

No. The starting size is odd and every step adds two. All visited candidates therefore remain odd, including the first accepted size of five.

**Repair to the original program, line 2**

```rust
    let mut size = 1;
```

The search advances the candidate size after every failed test. Allow this binding to receive its next value.

### 2.8  Exclusive and inclusive for ranges

Pages 56 and 57  ·  [Original program](studies/first/Study18.rs)  ·  [Revised program](studies/change/Study18.rs)

**1.** Include session four by changing the range to `1..=n`.

```rust
fn main() {
    let n = 4;
    let mut total = 0;
    for day in 1..=n {
        total += day;
    }
    println!("{total}");
}
```

**Revised output**

```text
10
```

The desk buys as many shares as the session number. Once included, the last session adds four shares and brings the total from six to ten.

**2.** If the upper endpoint were one, how much would the original loop add to the initialized total?

The range `1..1` is empty because its upper endpoint is excluded. No addition runs, so the initial total stays at zero.

**Repair to the original program, line 3**

```rust
    let mut total = 0;
```

The loop adds several daily quantities to the same accumulator. Declare that accumulator mutable before entering the range.

### 2.9  while let, continue and break

Pages 58 and 59  ·  [Original program](studies/first/Study19.rs)  ·  [Revised program](studies/change/Study19.rs)

**1.** End the loop on a zero by replacing `continue` with `break`.

```rust
fn main() {
    let mut pending = vec![3, 0, 5];
    let mut done = 0;
    while let Some(n) = pending.pop() {
        if n == 0 { break; }
        done += n;
    }
    println!("{done} {}", pending.len());
}
```

**Revised output**

```text
5 1
```

The five-share trade has already been processed when the zero arrives. Once the revised loop exits, three shares still await processing. The second output exposes that unfinished work.

**2.** How many times does the original loop enter its body if all three pending quantities are zero?

Each removal still yields a present zero and enters the body. After three visits, the empty vector yields `None` and ends the loop.

**Repair to the original program, line 2**

```rust
    let mut pending = vec![3, 0, 5];
```

Each pop changes the vector's length. The pending queue therefore needs a mutable binding even though the pattern reads each value.

### 2.10  Labels on nested loops

Pages 60 and 61  ·  [Original program](studies/first/Study20.rs)  ·  [Revised program](studies/change/Study20.rs)

**1.** Replace the inner `break` with `break 'batch`.

```rust
fn main() {
    let files = [[2, -1], [3, 4]];
    let mut sum = 0;
    'batch: for file in files {
        if file[0] == 0 { continue 'batch; }
        for q in file {
            if q < 0 { break 'batch; }
            sum += q;
        }
    }
    println!("{sum}");
}
```

**Revised output**

```text
2
```

The original break leaves the inner loop and the next file contributes seven shares. With a label, the break exits both loops at the rejection, preserving just the two shares seen before it.

**2.** Which total would appear if the first row of the first file were zero and its second row were positive?

Here the outer `continue` skips that whole file before the inner loop begins. The second file contributes three plus four, giving seven.

**Repair to the original program, line 7**

```rust
            if q < 0 { break; }
```

Check the label on the outer loop. The exit must refer to a declared label visible from this branch.

### Chapter 2 review, pages 62 and 63

**1.** The match arms start with `0..=10 => "small"` and continue with `10..=20 => "medium"` before a wildcard. Which label does ten receive, and how should you remove the overlap while preserving that decision?

Ten satisfies both inclusive ranges, so the first matching arm assigns the small label. Start the next interval at eleven to keep that decision explicit. The wildcard continues to cover any input for which neither numbered interval matches.

**2.** The queue `vec![8, 0, 3]` is drained with `while let Some(n) = q.pop()`. Compare the sum and unprocessed contents when zero triggers a break or a continue before adding that value.

The last element comes out first and contributes three. Zero is removed before either control decision. With a break the total stays three and eight remains in the queue. If execution continues, the loop removes eight as well and finishes at eleven.

**3.** Two batches contain `[[4, -1], [6, 8]]`. Each inner pass adds the current size unless it is negative. Explain where to place a label and how to stop both loops so the sum stays four.

Place `'batch:` before the outer `for` and use `break 'batch;` in the negative branch of the inner loop. The exit then bypasses the rest of the batch collection. Without a label the second batch adds fourteen, producing eighteen.

## Chapter 3

**Ownership, borrowing and slices**

### 3.1  Integer assignments and the Copy trait

Pages 65 and 66  ·  [Original program](studies/first/Study21.rs)  ·  [Revised program](studies/change/Study21.rs)

**1.** Move the assignment to `close` below the update of `live`.

```rust
fn main() {
    let mut live = 101_i64;
    live += 3;
    let close = live;
    println!("{close} {live}");
}
```

**Revised output**

```text
104 104
```

After the edit, the snapshot records the revised price. With the original statement order, the two bindings already hold independent values when the live price changes.

**2.** Once the snapshot has been copied, does printing `close` require a mutable binding for that earlier price?

Ordinary formatting reads the value without changing it. The snapshot can remain immutable while the separate live price receives further updates.

**Repair to the original program, line 2**

```rust
    let mut live = 101_i64;
```

The closing price gets a copy before the live quote changes. Make the live binding mutable to allow that update.

### 3.2  String ownership, moves and clone

Pages 67 and 68  ·  [Original program](studies/first/Study22.rs)  ·  [Revised program](studies/change/Study22.rs)

**1.** Pass `symbol.clone()` and print both the original symbol and the returned key.

```rust
fn qualify(mut s: String) -> String {
    s.push_str(".N");
    s
}
fn main() {
    let symbol = String::from("XYZ");
    let key = qualify(symbol.clone());
    println!("{symbol} {key}");
}
```

**Revised output**

```text
XYZ XYZ.N
```

The first call transfers the original string into the function. With an explicit clone, the function receives its own allocation and the caller retains the unqualified text for the report.

**2.** Why does the qualification function mark its own parameter mutable even when the caller's original name was immutable?

Mutability belongs to a binding. The function owns the moved string through a fresh mutable parameter and can append the venue suffix there.

**Repair to the original program, line 8**

```rust
    println!("{key}");
```

Ownership passed to the function. Print the returned key alone, or clone the symbol before transferring it.

### 3.3  Shared string slices with &str

Pages 69 and 70  ·  [Original program](studies/first/Study23.rs)  ·  [Revised program](studies/change/Study23.rs)

**1.** Measure `symbol.trim()` while preserving the original text in the report.

```rust
fn width(s: &str) -> usize {
    s.len()
}
fn main() {
    let symbol = String::from(" XYZ ");
    let n = width(symbol.trim());
    println!("[{symbol}] {n}");
}
```

**Revised output**

```text
[ XYZ ] 3
```

Both reports retain the two spaces inside the brackets. The trimmed view starts later and ends earlier, so the count falls by two without rewriting the owned string.

**2.** Could the width function also measure a quoted text literal without first building another owned string?

Yes. The literal already supplies a borrowed text slice. Here `width("ABC")` produces three while avoiding an extra allocation for the symbol.

**Repair to the original program, line 6**

```rust
    let n = width(&symbol);
```

The field-width function expects borrowed text. Pass a reference so the original symbol remains available for the report.

### 3.4  Mutable references and dereferencing

Pages 71 and 72  ·  [Original program](studies/first/Study24.rs)  ·  [Revised program](studies/change/Study24.rs)

**1.** Add a second call for a further charge of thirty.

```rust
fn pay(cash: &mut i64, cost: i64) {
    *cash -= cost;
}
fn main() {
    let mut balance = 500;
    pay(&mut balance, 120);
    pay(&mut balance, 30);
    println!("{balance}");
}
```

**Revised output**

```text
350
```

By the time the second call begins, the first mutable borrow has ended. The next deduction starts from 380, leaving 350 after the extra charge.

**2.** What effect would a negative cost of thirty have on the starting balance of five hundred?

The negative charge adds thirty to the original balance and leaves 530. If refunds need separate handling, validate the sign before processing the charge.

**Repair to the original program, line 6**

```rust
    pay(&mut balance, 120);
```

Settlement changes the balance through its parameter. Lend it exclusive access when passing the caller's integer.

### 3.5  Array slices and range bounds

Pages 73 and 74  ·  [Original program](studies/first/Study25.rs)  ·  [Revised program](studies/change/Study25.rs)

**1.** Advance both boundaries by one position.

```rust
fn main() {
    let p = [100, 103, 99, 101, 106];
    let window = &p[2..5];
    println!("{window:?}");
    println!("{}", window[2] - window[0]);
}
```

**Revised output**

```text
[99, 101, 106]
7
```

Inside the slice, index zero always denotes the first price of that window. The shifted window begins at 99 and ends at 106, reversing the sign of the measured move.

**2.** Does the first element of the original window refer to array index one or window index one?

Inside the window the first element has index zero. It refers to array index one because the selected range begins there.

**Repair to the original program, line 3**

```rust
    let window = &p[1..4];
```

Slice endpoints identify discrete positions. Write whole-number indices instead of decimals for the start and excluded end.

### 3.6  Disjoint borrows with split_at_mut

Pages 75 and 76  ·  [Original program](studies/first/Study26.rs)  ·  [Revised program](studies/change/Study26.rs)

**1.** Move the split point from two to three.

```rust
fn main() {
    let mut p = [100, 101, 102, 103];
    let (open, close) = p.split_at_mut(3);
    open[0] += 1;
    close[0] -= 1;
    println!("{p:?}");
}
```

**Revised output**

```text
[101, 101, 102, 102]
```

The first open remains at the start of the array and receives the same change. Meanwhile the first close now refers to the fourth element, moving the subtraction one position to the right.

**2.** What risk would a split at the array's full length create for the subsequent update of `close[0]`?

Although the split is valid, the right slice has no elements. Access through its first index would panic because no element exists there.

**Repair to the original program, line 3**

```rust
    let (open, close) = p.split_at_mut(2);
```

Both halves will receive changes. Choose the split method that supplies two disjoint mutable slices.

### 3.7  Slice access with get and copied

Pages 77 and 78  ·  [Original program](studies/first/Study27.rs)  ·  [Revised program](studies/change/Study27.rs)

**1.** Request the position immediately beyond the final price.

```rust
fn main() {
    let prices = [100_i64, 102, 99];
    let index = 3;
    let value = prices.get(index).copied();
    println!("{value:?}");
}
```

**Revised output**

```text
None
```

The buffer contains three observations indexed from zero. Ask for the fourth observation and `None` distinguishes an unavailable price from a genuine zero.

**2.** How would the output type change if the program kept the successful lookup as a reference instead of copying?

The lookup alone produces `Option<&i64>`. After the copy Rust produces `Option<i64>`, so its successful price can survive independently of the borrowed array.

**Repair to the original program, line 4**

```rust
    let value = prices.get(index).copied();
```

Bracket indexing already yields access to an integer. Use the optional lookup before copying a potentially absent value.

### 3.8  Lifetime parameters on references

Pages 79 and 80  ·  [Original program](studies/first/Study28.rs)  ·  [Revised program](studies/change/Study28.rs)

**1.** Shorten the first venue code to `"NY"`.

```rust
fn shorter<'a>(x: &'a str, y: &'a str) -> &'a str {
    if x.len() <= y.len() { x } else { y }
}
fn main() {
    let first = String::from("NY");
    let second = String::from("LSE");
    println!("{}", shorter(&first, &second));
}
```

**Revised output**

```text
NY
```

The returned view now points into the first string. Even after the edit, either owner might supply the shorter name. The lifetime relationship therefore stays the same.

**2.** If the two venue codes contain equal numbers of bytes, which input supplies the returned reference?

Equal byte lengths satisfy the comparison and select the first input. If equally long codes exchange places, the result changes while its measured length stays constant.

**Repair to the original program, line 1**

```rust
fn shorter<'a>(x: &'a str, y: &'a str) -> &'a str {
```

Declare the shared lifetime parameter immediately after the function name before referring to it in any argument type.

### 3.9  Mutable reference reborrows

Pages 81 and 82  ·  [Original program](studies/first/Study29.rs)  ·  [Revised program](studies/change/Study29.rs)

**1.** Replace the second increment with `*handle += 4;`.

```rust
fn add(q: &mut i32) { *q += 1; }
fn main() {
    let mut filled = 7;
    let handle = &mut filled;
    add(handle);
    *handle += 4;
    println!("{handle}");
}
```

**Revised output**

```text
12
```

One call raises the fill count to eight. Once the call returns, the same handle can apply the larger second change, taking the total to twelve.

**2.** Why can a binding declared with `let handle` still permit updates even though the name itself lacks `mut`?

The name keeps the same reference throughout. Its type permits mutation of the integer behind that reference, so no reassignment of the handle is necessary.

**Repair to the original program, line 4**

```rust
    let handle = &mut filled;
```

The increment function requires exclusive access. Borrow the original count mutably when creating the reusable handle.

### 3.10  Owned slice copies with to_vec

Pages 83 and 84  ·  [Original program](studies/first/Study30.rs)  ·  [Revised program](studies/change/Study30.rs)

**1.** Retain the final two values through `raw[2..]`.

```rust
fn main() {
    let saved = {
        let raw = vec![98, 102, 101, 105];
        raw[2..].to_vec()
    };
    println!("{saved:?}");
}
```

**Revised output**

```text
[101, 105]
```

With the upper endpoint omitted, the slice reaches the end of the buffer. The temporary vector leaves scope before the print in both versions, but the selected prices survive in their own vector.

**2.** What happens if a semicolon is placed immediately after `to_vec()` inside the block that initializes `saved`?

With that semicolon the block discards its vector result and yields unit. Since debug formatting supports unit, the final line would show `()`.

**Repair to the original program, line 4**

```rust
        raw[1..3].to_vec()
```

The local buffer will disappear at the closing brace. Return an owned copy of its selected prices.

### Chapter 3 review, pages 85 and 86

**1.** Suppose `let symbol = String::from("ABC");` precedes `let archived = symbol;`. Explain why printing both names fails and give two ways to preserve access to the original, depending on who should own the text.

The assignment moves ownership into `archived`. Use `let archived = &symbol;` when the archive needs a temporary view and the original remains alive. Use `let archived = symbol.clone();` when the archive must own an independent string that can outlive the source.

**2.** The price buffer is `[99, 102, 105, 101, 100]`. Write a borrowed slice covering the middle three observations. Which original index corresponds to slice index two, and what is the endpoint change?

Write `let w = &p[1..4];`. The borrowed elements are 102, 105 and 101. Here 101 has slice index two and original index three. Subtract the opening 102 from the final 101 to obtain a decline of one.

**3.** The report must update positions one and three of the mutable array `[10, 20, 30, 40]`, using zero-based indices. Split at two and give one assignment per slice to add five to each position.

Write `let (left, right) = p.split_at_mut(2);`, then `left[1] += 5;` and `right[1] += 5;`. Each half has its own index one. The final array is `[10, 25, 30, 45]` and the exclusive slices never refer to the same element.

## Chapter 4

**Structs, enums and error handling**

### 4.1  Struct fields and initializer shorthand

Pages 88 and 89  ·  [Original program](studies/first/Study31.rs)  ·  [Revised program](studies/change/Study31.rs)

**1.** Set the bid field to `bid + 1` and keep the shorthand for the ask.

```rust
struct Quote { bid: i64, ask: i64 }
fn main() {
    let bid = 100;
    let ask = 104;
    let q = Quote { bid: bid + 1, ask };
    println!("{}", q.ask - q.bid);
}
```

**Revised output**

```text
3
```

The stored bid now includes the extra cent even though the original local variable remains 100. Since the ask stays at 104, the spread narrows by one.

**2.** Could the initializer list the ask before the bid while still printing the same spread in Rust?

Yes. Rust matches these named fields by their identifiers, so `Quote { ask, bid }` retains the same prices and the spread stays four.

**Repair to the original program, line 5**

```rust
    let q = Quote { bid, ask };
```

Check the record declaration for every required field. The short initializer still needs a binding for the ask.

### 4.2  Struct update syntax with ..

Pages 90 and 91  ·  [Original program](studies/first/Study32.rs)  ·  [Revised program](studies/change/Study32.rs)

**1.** Revise the ask to 105 instead of revising the bid.

```rust
struct Quote { bid: i64, ask: i64 }
fn main() {
    let old = Quote { bid: 100, ask: 104 };
    let new = Quote { ask: 105, ..old };
    println!("{} {}", old.ask - old.bid,
             new.ask - new.bid);
}
```

**Revised output**

```text
4 5
```

The first update improves the bid while carrying forward the ask. After the edit, the bid stays put and the ask rises, widening the spread beyond its original value.

**2.** Why must the original quote supply a value for the ask even when the new record mentions the bid alone?

Every completed record needs both fields. The update syntax obtains the omitted ask from the earlier record, so the later subtraction has both inputs.

**Repair to the original program, line 4**

```rust
    let new = Quote { bid: 102, ..old };
```

Prefix the earlier quote with two dots so it supplies omitted fields instead of naming a new field.

### 4.3  Tuple structs and the newtype pattern

Pages 92 and 93  ·  [Original program](studies/first/Study33.rs)  ·  [Revised program](studies/change/Study33.rs)

**1.** Pay 108 cents per share for the same quantity.

```rust
struct Shares(i64);
struct Cents(i64);
fn payment(q: Shares, p: Cents) -> Cents {
    Cents(q.0 * p.0)
}
fn main() {
    let cost = payment(Shares(4), Cents(108));
    println!("{} cents", cost.0);
}
```

**Revised output**

```text
432 cents
```

Three extra cents across four shares add twelve cents to the bill. The function's signature would also catch an accidental reversal of the two argument types at compile time.

**2.** Would a zero number of shares be rejected just because the function gives share counts their own type?

No. The wrapper still accepts the integer zero. With zero shares, the multiplication produces zero cents unless additional validation rejects the quantity.

**Repair to the original program, line 7**

```rust
    let cost = payment(Shares(4), Cents(105));
```

Read the units in the payment signature. Supply the share count before the price in cents.

### 4.4  impl blocks, Self and &self

Pages 94 and 95  ·  [Original program](studies/first/Study34.rs)  ·  [Revised program](studies/change/Study34.rs)

**1.** Reverse the endpoints supplied to the constructor.

```rust
struct Bar { start: i64, end: i64 }
impl Bar {
    fn new(start: i64, end: i64) -> Self {
        Self { start, end }
    }
    fn change(&self) -> i64 { self.end - self.start }
}
fn main() {
    let bar = Bar::new(101, 105);
    println!("{}", bar.change());
}
```

**Revised output**

```text
4
```

The constructor stores the order supplied by its caller. Since the method subtracts the start from the end, reversing time reverses the sign of the measured change.

**2.** Can the same bar supply its change to two reports without being reconstructed between the two method calls?

Both calls borrow the bar through a shared receiver. The first call leaves the original instance available, so another report can repeat the calculation.

**Repair to the original program, line 6**

```rust
    fn change(&self) -> i64 { self.end - self.start }
```

This calculation reads fields of a particular bar. Give the method a borrowed receiver before using its fields.

### 4.5  Methods that take ownership of self

Pages 96 and 97  ·  [Original program](studies/first/Study35.rs)  ·  [Revised program](studies/change/Study35.rs)

**1.** Cancel five shares when closing the order.

```rust
struct Order { size: i64 }
struct Receipt(i64);
impl Order {
    fn close(self, canceled: i64) -> Receipt {
        Receipt(self.size - canceled)
    }
}
fn main() {
    let order = Order { size: 12 };
    let receipt = order.close(5);
    println!("{}", receipt.0);
}
```

**Revised output**

```text
7
```

Two more canceled shares reduce the receipt from nine to seven. The caller cannot close the same order again because the first call consumed it. These examples assume cancellations stay within the order size.

**2.** What receipt would the current formula return if a cancellation claimed fifteen shares against the original twelve?

The difference would be minus three. Ownership prevents reuse of the order, while a separate quantity check must rule out excessive cancellations.

**Repair to the original program, line 11**

```rust
    println!("{}", receipt.0);
```

The close operation consumed the order. The receipt remains available, but the original order cannot be inspected afterward.

### 4.6  Enum variants and match patterns

Pages 98 and 99  ·  [Original program](studies/first/Study36.rs)  ·  [Revised program](studies/change/Study36.rs)

**1.** Inspect the second event by changing the index to one.

```rust
enum Event { Quote(i64, i64), Trade(i64) }
fn main() {
    let events = [Event::Quote(99, 103),
                  Event::Trade(102)];
    match &events[1] {
        Event::Quote(b, a) => println!("Gap {}", a - b),
        Event::Trade(p) => println!("Paid {p}"),
    }
}
```

**Revised output**

```text
Paid 102
```

The quote branch computes a difference between two fields. Once a trade arrives, the output refers to one execution price, so its label changes along with the number.

**2.** Why does the program place a reference marker before the chosen event when starting the match?

Here the match inspects an event through a borrow. Its fields can be read without moving a noncopyable event out of the array.

**Repair to the original program, line 6**

```rust
        Event::Quote(b, a) => println!("Gap {}", a - b),
```

The quote variant carries two prices. Bind both of them before subtracting the bid from the ask.

### 4.7  Option, map and unwrap_or

Pages 100 and 101  ·  [Original program](studies/first/Study37.rs)  ·  [Revised program](studies/change/Study37.rs)

**1.** Set the optional quote to `None`.

```rust
fn main() {
    let last: Option<i64> = None;
    let adjusted = last.map(|p| p - 1);
    println!("{}", adjusted.unwrap_or(99));
}
```

**Revised output**

```text
99
```

The first observation loses one cent and reaches 102. With no observation the closure never runs, so the fallback of 99 appears without any adjustment.

**2.** Can the printed result of 99 reveal whether the last price was present when the adjustment ran?

No. When present, a price of 100 becomes 99 after adjustment and an absent price also displays 99. Preserve presence separately to tell them apart.

**Repair to the original program, line 4**

```rust
    println!("{}", adjusted.unwrap_or(99));
```

Look for the option method that supplies a default when the adjusted price is absent.

### 4.8  Early returns with let-else

Pages 102 and 103  ·  [Original program](studies/first/Study38.rs)  ·  [Revised program](studies/change/Study38.rs)

**1.** Remove the comma and price from the record.

```rust
fn price(row: &str) -> &str {
    let Some((_, p)) = row.split_once(',') else {
        return "missing";
    };
    p
}
fn main() {
    println!("{}", price("XYZ"));
}
```

**Revised output**

```text
missing
```

The split now produces no pair, so the early return supplies the diagnostic. Empty text after a comma would still match the pair and needs a separate content check.

**2.** What does the price function return if the complete input consists of the symbol followed by a comma?

Since the separator exists, the pattern matches. The returned second field is empty text, which prints as a blank line rather than the missing marker.

**Repair to the original program, line 3**

```rust
        return "missing";
```

On failure there is no bound price. Exit the function from the alternative block before control reaches the final expression.

### 4.9  Result and the ? operator

Pages 104 and 105  ·  [Original program](studies/first/Study39.rs)  ·  [Revised program](studies/change/Study39.rs)

**1.** Append the unit letters to make the input `"104ct"`.

```rust
use std::num::ParseIntError;
fn cents(s: &str) -> Result<i64, ParseIntError> {
    let value = s.parse::<i64>()?;
    Ok(value)
}
fn main() {
    match cents("104ct") {
        Ok(p) => println!("Price {p}"),
        Err(_) => println!("Invalid field"),
    }
}
```

**Revised output**

```text
Invalid field
```

The parser requires the field to represent a whole integer. Once the unit letters are present, conversion fails and the caller receives an error instead of a price.

**2.** Would a leading minus sign trigger the invalid-field branch when it precedes the digits of a price?

Signed integer parsing accepts a valid negative number. The program would print its value even if a separate market rule prohibited negative prices.

**Repair to the original program, line 3**

```rust
    let value = s.parse::<i64>()?;
```

The parser returns a result containing an integer. Propagate its possible error before wrapping the successful integer again.

### 4.10  Error conversion with map_err

Pages 106 and 107  ·  [Original program](studies/first/Study40.rs)  ·  [Revised program](studies/change/Study40.rs)

**1.** Supply the numeric string `"-1"`.

```rust
fn validate(s: &str) -> Result<i64, &'static str> {
    let p = s.parse::<i64>().map_err(|_| "text")?;
    if p <= 0 { return Err("nonpositive"); }
    Ok(p)
}
fn main() {
    println!("{:?}", validate("-1"));
}
```

**Revised output**

```text
Err("nonpositive")
```

Both records fail validation. The first fails before it becomes a number, while the second passes parsing and reaches the positivity check. Their different errors tell the data owner which rule failed.

**2.** What does a plain input of zero establish about the difference between successful parsing and successful validation?

Zero has a valid integer representation. Once conversion succeeds, the nonpositive branch rejects it, showing that syntactic acceptance alone leaves a business rule unchecked.

**Repair to the original program, line 7**

```rust
    println!("{:?}", validate("bad"));
```

Match the call to the validation function's declared name. The last two letters have traded places.

### Chapter 4 review, pages 108 and 109

**1.** Suppose `struct Quote { bid: i64, ask: i64 }` and the earlier quote has bid 95 and ask 99. Write an update expression that changes the ask to 97 and explain why the earlier quote remains readable.

Use `let new = Quote { ask: 97, ..old };`. The omitted bid comes from the earlier record. Its integer type implements `Copy`, so the update preserves access to the original record. The quoted spread falls from four to two.

**2.** The loader receives `Option<i64>` and evaluates `p.map(|x| x + 2).unwrap_or(100)`. Trace the result for `None` and `Some(0)`. Which rearrangement would also apply the adjustment to the fallback?

Absence skips the mapping closure and produces 100. The observed zero goes through the closure and becomes two. Write `p.unwrap_or(100) + 2` to adjust the fallback as well. The missing case then yields 102 and the observed zero still yields two.

**3.** The function `fn price(s: &str) -> Result<i64, ParseIntError>` begins with `let p = s.parse::<i64>()?;`. Trace the successful and failed paths for `"97"` and `"97ct"`, assuming the function ends with `Ok(p)`.

The numeric field parses to an integer, so the question mark extracts 97 and the final expression returns `Ok(97)`. With a unit suffix, conversion fails. Its parser error returns through the question mark before the last expression can run.

## Chapter 5

**Collections and string methods**

### 5.1  Vec capacity and initialization

Pages 111 and 112  ·  [Original program](studies/first/Study41.rs)  ·  [Revised program](studies/change/Study41.rs)

**1.** Create eight actual zeros with `vec![0; 8]` in place of the reserved vector.

```rust
fn main() {
    let mut q = vec![0; 8];
    q.push(5);
    q.push(7);
    println!("{} {:?}", q.len(), q);
}
```

**Revised output**

```text
10 [0, 0, 0, 0, 0, 0, 0, 0, 5, 7]
```

Both programs append the same two records. The version initialized with zeros now counts ten observations, which would bias a mean that divided by the recorded length.

**2.** How many more elements can the original vector accept without another allocation after the first two insertions?

Its capacity is at least eight and its length is two. Six further insertions therefore fit within the initial reservation.

**Repair to the original program, line 2**

```rust
    let mut q = Vec::with_capacity(8);
```

Storage is reserved when the vector is created. Subsequent insertions require a mutable binding for that vector.

### 5.2  Vec methods remove and swap_remove

Pages 113 and 114  ·  [Original program](studies/first/Study42.rs)  ·  [Revised program](studies/change/Study42.rs)

**1.** Use `swap_remove` at the same index.

```rust
fn main() {
    let mut ids = vec![10, 20, 30, 40];
    let removed = ids.swap_remove(1);
    println!("{removed} {ids:?}");
}
```

**Revised output**

```text
20 [10, 40, 30]
```

The cancellation still removes identifier twenty. Now forty fills the gap and moves ahead of thirty. This change matters whenever the vector doubles as a chronological log.

**2.** When the final element is removed instead, would the two removal methods leave the remaining identifiers in different orders?

Both would return forty and leave ten, twenty and thirty in place. There is no later element to shift or swap into the last position.

**Repair to the original program, line 3**

```rust
    let removed = ids.remove(1);
```

Vector positions are unsigned and start at zero. Use index one to cancel the second fill.

### 5.3  In-place filtering with Vec::retain

Pages 115 and 116  ·  [Original program](studies/first/Study43.rs)  ·  [Revised program](studies/change/Study43.rs)

**1.** Require a strictly positive quantity.

```rust
fn main() {
    let mut q = vec![4, 0, -1, 7];
    q.retain(|&x| x > 0);
    println!("{q:?}");
}
```

**Revised output**

```text
[4, 7]
```

The correction marker disappears from both reports. With the stricter predicate the observed zero disappears as well, shortening the sample without reducing total quantity.

**2.** What would an empty vector look like after applying the original retention rule, and how many predicates would run?

The vector would remain empty. With no element available to inspect, the predicate would run zero times and the debug output would be `[]`.

**Repair to the original program, line 2**

```rust
    let mut q = vec![4, 0, -1, 7];
```

The retention method removes elements from the vector itself. Allow a mutable borrow of the collection.

### 5.4  VecDeque insertion and removal

Pages 117 and 118  ·  [Original program](studies/first/Study44.rs)  ·  [Revised program](studies/change/Study44.rs)

**1.** Remove from the back after the insertion.

```rust
use std::collections::VecDeque;
fn main() {
    let mut q = VecDeque::from([99, 100, 103]);
    q.push_back(101);
    let dropped = q.pop_back();
    println!("{dropped:?} {q:?}");
}
```

**Revised output**

```text
Some(101) [99, 100, 103]
```

Now the incoming 101 is the discarded observation. All three original prices remain in the queue, a stale window that a length check would miss.

**2.** Which operation could report absence if applied immediately to a newly constructed deque with no observations?

Either removal operation would return `None` because no element exists. Here the preceding append guarantees at least one observation before removal.

**Repair to the original program, line 4**

```rust
    q.push_back(101);
```

Specify which end receives the incoming observation. New arrivals belong at the back of this queue.

### 5.5  HashMap entries and or_insert

Pages 119 and 120  ·  [Original program](studies/first/Study45.rs)  ·  [Revised program](studies/change/Study45.rs)

**1.** Start each newly encountered symbol with five shares.

```rust
use std::collections::HashMap;
fn main() {
    let mut book = HashMap::new();
    for (s, q) in [("A", 4), ("B", 2), ("A", -1)] {
        *book.entry(s).or_insert(5) += q;
    }
    println!("{} {}", book["A"], book["B"]);
}
```

**Revised output**

```text
8 7
```

Both balances rise by five. Symbol A appears twice, yet its starting inventory enters the total once because the second visit finds the existing slot.

**2.** Does the program need the hash table's internal iteration order to print A before B every time?

Both lookups use explicit keys inside one format call. Their positions in the output follow the argument order regardless of the table's internal arrangement.

**Repair to the original program, line 5**

```rust
        *book.entry(s).or_insert(0) += q;
```

The entry lookup returns a mutable reference. Dereference it to add the trade quantity to the stored integer.

### 5.6  BTreeMap range queries with next

Pages 121 and 122  ·  [Original program](studies/first/Study46.rs)  ·  [Revised program](studies/change/Study46.rs)

**1.** Begin the range at 101.

```rust
use std::collections::BTreeMap;
fn main() {
    let ask = BTreeMap::from([(103, 4), (100, 9)]);
    let level = ask.range(101..).next();
    println!("{level:?}");
}
```

**Revised output**

```text
Some((103, 4))
```

The first search admits the nine shares offered at 100. Once the minimum rises, the first eligible offer is four shares at 103.

**2.** What result would the search return if the lower price were raised above every key in the sorted map?

No entry would lie within the requested range. Its first request therefore returns `None`, leaving the program without a qualifying price and size.

**Repair to the original program, line 4**

```rust
    let level = ask.range(100..).next();
```

Obtain the first eligible level with the iterator method that advances one step through the sorted range.

### 5.7  Duplicate detection with HashSet::insert

Pages 123 and 124  ·  [Original program](studies/first/Study47.rs)  ·  [Revised program](studies/change/Study47.rs)

**1.** Give the last message a distinct identifier of nine.

```rust
use std::collections::HashSet;
fn main() {
    let mut seen = HashSet::new();
    let mut total = 0;
    for (id, q) in [(7, 5), (8, 3), (9, 5)] {
        if seen.insert(id) { total += q; }
    }
    println!("{total}");
}
```

**Revised output**

```text
13
```

The two five-share messages now have different keys. Since the rule compares identifiers, it accepts five more shares and leaves any economic reconciliation to a later check.

**2.** If the repeated identifier carried a revised size of six, how would the original inventory filter treat that correction?

The repeated key would still fail insertion, leaving the total at eight. Corrections require more information than membership in the set.

**Repair to the original program, line 6**

```rust
        if seen.insert(id) { total += q; }
```

The set insertion already returns a Boolean. Use it as the condition without applying an option method.

### 5.8  BinaryHeap ordering with Reverse

Pages 125 and 126  ·  [Original program](studies/first/Study48.rs)  ·  [Revised program](studies/change/Study48.rs)

**1.** Wrap each input with `std::cmp::Reverse` using the array's `map` method.

```rust
use std::collections::BinaryHeap;
fn main() {
    let p = [100, 98, 102].map(std::cmp::Reverse);
    let mut levels = BinaryHeap::from(p);
    println!("{:?}", levels.pop());
}
```

**Revised output**

```text
Some(Reverse(98))
```

The largest original value gives way to the smallest one. Notice the wrapper in the debug output. The heap stores reversed keys and returns a value of that same type.

**2.** Would the heap have the same number of elements after a successful removal as it had before the call?

Each successful removal decreases the heap size by one. With three starting prices and one removal, two levels remain available.

**Repair to the original program, line 4**

```rust
    println!("{:?}", levels.pop());
```

The heap chooses the next price by priority. Removal takes no positional index.

### 5.9  split_once and rsplit_once

Pages 127 and 128  ·  [Original program](studies/first/Study49.rs)  ·  [Revised program](studies/change/Study49.rs)

**1.** Select the final separator with `rsplit_once`.

```rust
fn main() {
    let key = "NYSE.ABC.A";
    if let Some((left, right)) = key.rsplit_once('.') {
        println!("{left} / {right}");
    }
}
```

**Revised output**

```text
NYSE.ABC / A
```

The first cut separates the venue from the qualified symbol. With the last cut, the venue stays attached to the ticker and the share class stands apart.

**2.** What would the program print if the composite key contained no period anywhere in the input?

Without a separator, the split would return `None`. Since the conditional handles successful pairs and has no fallback branch, the program would print nothing.

**Repair to the original program, line 3**

```rust
    if let Some((left, right)) = key.split_once('.') {
```

The option contains one payload, itself a pair. Nest the two field names inside a tuple pattern.

### 5.10  Suffix matching with strip_suffix

Pages 129 and 130  ·  [Original program](studies/first/Study50.rs)  ·  [Revised program](studies/change/Study50.rs)

**1.** Look for `".csv"` instead.

```rust
fn main() {
    let file = "prices.csv.gz";
    let raw = file.strip_suffix(".csv").unwrap_or(file);
    println!("{raw}");
}
```

**Revised output**

```text
prices.csv.gz
```

The CSV extension occurs inside the name but does not end it. Without a match at the end, the original filename survives with its compression extension intact.

**2.** How much of the name remains when the original suffix operation is applied once to `"prices.csv.gz.gz"`?

One matching suffix is removed. The resulting name is `prices.csv.gz`, because the method processes the final match once per call.

**Repair to the original program, line 3**

```rust
    let raw = file.strip_suffix(".gz").unwrap_or(file);
```

The successful suffix removal returns borrowed text. Supply the original filename as a fallback of that same type.

### Chapter 5 review, pages 131 and 132

**1.** The vector `[11, 12, 13, 14]` represents messages in time order. Predict the remaining elements after `remove(1)` and `swap_remove(1)` on separate copies. Which method preserves chronology, and what does each call return?

Both calls return twelve. Ordinary removal shifts later elements and leaves `[11, 13, 14]` in arrival order. Swap removal moves the last message into the gap and leaves `[11, 14, 13]`. The second sequence would reverse two neighboring events during a replay.

**2.** The trades for XYZ are `+4`, `-2` and `+7`. With an empty map, repeat `*book.entry("XYZ").or_insert(3) += q;` for each trade. Show each balance and explain when the starting value is used.

The first lookup creates a position of three and the first purchase raises it to seven. After the sale five remain, and the final purchase brings the total to twelve. Later lookups find the existing key, so the starting value enters once.

**3.** One feed uses the composite name `"US.XYZ.A"`. Predict the two parts returned by `split_once('.')` and `rsplit_once('.')`. Which operation preserves the class marker together with the original ticker?

The first split yields `"US"` and `"XYZ.A"`, retaining the class with the ticker. By comparison, the last split gives `"US.XYZ"` and `"A"`. Both methods return an optional pair of borrowed slices, so the source string must stay available while those slices are used.

## Chapter 6

**Iterators and closures**

### 6.1  Ownership in iter and into_iter

Pages 134 and 135  ·  [Original program](studies/first/Study51.rs)  ·  [Revised program](studies/change/Study51.rs)

**1.** Consume the vector with `q.into_iter()` and remove the vector from the print statement.

```rust
fn main() {
    let q = vec![3_i64, 5, 7];
    let sum: i64 = q.into_iter().sum();
    println!("{sum}");
}
```

**Revised output**

```text
15
```

Both sums include fifteen shares. Once the iterator owns the vector, the final statement can print the total but an attempt to print the old binding would fail at compile time.

**2.** What does the explicit type assigned to `sum` tell the compiler about the result expected from the iterator?

The annotation requests an integer total of type `i64`. It specifies the reduction's result even though the iterator itself yields references to integers.

**Repair to the original program, line 3**

```rust
    let sum: i64 = q.iter().sum();
```

The report still needs the vector after calculating the sum. Iterate over borrowed values to preserve ownership.

### 6.2  Iterator order in enumerate and filter

Pages 136 and 137  ·  [Original program](studies/first/Study52.rs)  ·  [Revised program](studies/change/Study52.rs)

**1.** Filter out zero before calling `enumerate` and print each surviving pair.

```rust
fn main() {
    let p = [101, 0, 105];
    let valid = p.into_iter().filter(|&x| x > 0);
    for (i, x) in valid.enumerate() {
        println!("{i} {x}");
    }
}
```

**Revised output**

```text
0 101
1 105
```

The prices still appear in the same order. Their second index falls from two to one because the new counter never sees the zero between them.

**2.** Which expression would let the report show one-based source line numbers while preserving the original row positions?

Keep enumeration before the condition and display `i + 1`. The original source indices zero and two then appear as lines one and three.

**Repair to the original program, line 3**

```rust
    for (i, x) in p.into_iter().enumerate() {
```

Each raw item contains just one price. Attach a counter before unpacking each item into index and price.

### 6.3  Iterator pairing with zip and map

Pages 138 and 139  ·  [Original program](studies/first/Study53.rs)  ·  [Revised program](studies/change/Study53.rs)

**1.** Add a final quantity of one to `q`.

```rust
fn main() {
    let p = [100, 103, 105];
    let q = [2, 4, 1];
    let amount: i32 = p.into_iter().zip(q)
        .map(|(price, size)| price * size)
        .sum();
    println!("{amount}");
}
```

**Revised output**

```text
717
```

The price of 105 had no partner and contributed nothing to the first sum. Once a quantity arrives, the third pair contributes 105. If every row must match, compare lengths before zipping.

**2.** Could equal array lengths establish that each quantity belongs to the correct price when the files arrive separately?

No. Equal lengths prevent truncation but say nothing about order. Check common timestamps or identifiers before trusting the paired observations.

**Repair to the original program, line 4**

```rust
    let amount: i32 = p.into_iter().zip(q)
```

The second input must supply actual quantities. Its length is a single integer and cannot produce trading pairs.

### 6.4  Slice methods windows and chunks_exact

Pages 140 and 141  ·  [Original program](studies/first/Study54.rs)  ·  [Revised program](studies/change/Study54.rs)

**1.** Use nonoverlapping pairs from `chunks_exact(2)`.

```rust
fn main() {
    let p = [100, 103, 101, 105];
    let d: Vec<_> = p.chunks_exact(2)
        .map(|w| w[1] - w[0])
        .collect();
    println!("{d:?}");
}
```

**Revised output**

```text
[3, 4]
```

The decline from 103 to 101 crosses the boundary between the two separate pairs. It disappears from the second calculation even though every price still appears in one group.

**2.** With a single observed price, how many changes can the original window calculation place in its result vector?

No pair is available from one observation. The window iterator yields nothing, so collection creates an empty vector without inventing a zero change.

**Repair to the original program, line 5**

```rust
        .collect();
```

The final consumer must gather the calculated differences into a vector. Check the spelling of `collect`.

### 6.5  Fallible parsing with filter_map

Pages 142 and 143  ·  [Original program](studies/first/Study55.rs)  ·  [Revised program](studies/change/Study55.rs)

**1.** Keep every row by using `map` and the parser's `unwrap_or(0)` fallback.

```rust
fn main() {
    let raw = ["4", "NA", "7"];
    let q: Vec<_> = raw.iter()
        .map(|s| s.parse::<i32>().unwrap_or(0))
        .collect();
    println!("{q:?}");
}
```

**Revised output**

```text
[4, 0, 7]
```

The total stays at eleven, yet the sample now has three elements. Any average over the new vector would treat the missing observation as a genuine zero.

**2.** If the middle token contains `"0"` rather than letters, how many elements survive the original pipeline?

Zero parses as an integer and becomes a present value. All three tokens therefore contribute elements, producing the vector `[4, 0, 7]`.

**Repair to the original program, line 4**

```rust
        .filter_map(|s| s.parse::<i32>().ok())
```

The parser produces an optional value here. Select the adapter that extracts present values while discarding absent ones.

### 6.6  Iterator collection into Result

Pages 144 and 145  ·  [Original program](studies/first/Study56.rs)  ·  [Revised program](studies/change/Study56.rs)

**1.** Replace the malformed field with `"6"`.

```rust
fn main() {
    let raw = ["4", "6", "7"];
    let q: Result<Vec<_>, _> = raw.iter()
        .map(|s| s.parse::<i32>())
        .collect();
    match q {
        Ok(xs) => println!("{xs:?}"),
        Err(_) => println!("Batch rejected"),
    }
}
```

**Revised output**

```text
[4, 6, 7]
```

The first failure prevents a partial vector from reaching the successful branch. After the repair all three values arrive together, preserving their order and the original row count.

**2.** If the final token is also malformed, how many errors can the displayed result identify in a single pass?

Collection stops at the first parsing failure. The branch reports a rejected batch but does not count additional errors in unvisited fields.

**Repair to the original program, line 5**

```rust
        .collect();
```

The expected result type already specifies a fallible collection. Finish the iterator with the correctly spelled collection method.

### 6.7  Tuple accumulators in fold

Pages 146 and 147  ·  [Original program](studies/first/Study57.rs)  ·  [Revised program](studies/change/Study57.rs)

**1.** Carry forward a prior cost of 97 and one prior share.

```rust
fn main() {
    let rows = [(100, 2), (103, 4)];
    let (cost, size) = rows.into_iter()
        .fold((97, 1), |(c, n), (p, q)| {
            (c + p * q, n + q)
        });
    println!("{cost} {size}");
}
```

**Revised output**

```text
709 7
```

The running state now includes the earlier share before the first row is read. Both totals rise by the supplied opening balances without requiring an extra row in the array.

**2.** What average price follows from the original pair of accumulated balances, and which denominator determines that figure?

Divide 612 cents by six shares to obtain 102 cents per share. The denominator counts shares even though the batch has two rows.

**Repair to the original program, line 4**

```rust
        .fold((0, 0), |(c, n), (p, q)| {
```

The closure unpacks a cost and a quantity. Give the initial state that same two-component shape.

### 6.8  Mutable iterator state in scan

Pages 148 and 149  ·  [Original program](studies/first/Study58.rs)  ·  [Revised program](studies/change/Study58.rs)

**1.** Give the desk an opening position of five shares.

```rust
fn main() {
    let trades = [4, -1, 3];
    let path: Vec<_> = trades.into_iter()
        .scan(5, |state, q| {
            *state += q;
            Some(*state)
        })
        .collect();
    println!("{path:?}");
}
```

**Revised output**

```text
[9, 8, 11]
```

Every output rises by five because each position inherits the opening balance. Consecutive changes inside the reported path remain the same.

**2.** If a zero-size trade appears between the first two original trades, what happens to the reported path?

Here the new step emits the current position unchanged. The resulting path is `[4, 4, 3, 6]`, with one additional observation and the same final balance.

**Repair to the original program, line 6**

```rust
            Some(*state)
```

Each emitted balance needs an option wrapper. Without the wrapper the iterator cannot identify an available value.

### 6.9  Iterator direction with rev and take

Pages 150 and 151  ·  [Original program](studies/first/Study59.rs)  ·  [Revised program](studies/change/Study59.rs)

**1.** Insert `rev()` before `take(2)` and keep the result in that order.

```rust
fn main() {
    let p = [97, 99, 101, 104];
    let sample: Vec<_> = p.into_iter()
        .rev().take(2).collect();
    println!("{sample:?}");
}
```

**Revised output**

```text
[104, 101]
```

The selected pair now comes from the end of the series. Its order runs from the most recent price backward, which would reverse the sign of a difference computed in output order.

**2.** Would requesting six elements from the original four-price iterator create any extra prices or signal an error?

The request limits how many items may be collected. Since the source ends after four prices, all four appear without padding or failure.

**Repair to the original program, line 3**

```rust
    let sample: Vec<_> = p.into_iter().take(2).collect();
```

Check the conversion from array to iterator before limiting the number of observations. Its final letters should read `iter`.

### 6.10  Closure capture with move and impl Fn

Pages 152 and 153  ·  [Original program](studies/first/Study60.rs)  ·  [Revised program](studies/change/Study60.rs)

**1.** Construct the rule with a cap of eight.

```rust
fn rule(cap: i64) -> impl Fn(i64) -> bool {
    move |q| q <= cap
}
fn main() {
    let accepted = rule(8);
    for q in [8, 10, 12] {
        println!("{q} {}", accepted(q));
    }
}
```

**Revised output**

```text
8 true
10 false
12 false
```

The eight-share request survives and the twelve-share request still fails. Between them, the ten-share request changes status because the closure carries a new threshold.

**2.** Would a negative request pass the original closure, and what change would also impose a minimum quantity of one?

Negative numbers satisfy the upper bound. Use `q >= 1 && q <= cap` to restrict acceptance to positive quantities within the allowed limit.

**Repair to the original program, line 2**

```rust
    move |q| q <= cap
```

The returned test can survive the function that created it. Capture the integer cap by value.

### Chapter 6 review, pages 154 and 155

**1.** Prices are `[101, 103, 106]` and sizes are `[2, 5]`. Find the gross amount produced by zipping and multiplying pairs. What check should precede the calculation if partial records must fail?

The pairs contribute 202 and 515, totaling 717. There is no quantity for 106, so that price never reaches the multiplication. Compare the lengths before constructing the zip and reject unequal lengths if every price should have a corresponding quantity.

**2.** The source includes `["3", "no", "6"]`. Compare a pipeline that applies `filter_map` with parsing and `ok()` against one that maps parsing results and collects a `Result<Vec<i32>, _>`. What reaches the caller?

The optional pipeline discards the malformed field and collects three and six. With fallible collection the caller receives a parsing error instead of a successful partial vector. Choose the second route when the number of records must match the source.

**3.** The series `[4, -1, 2]` starts with inventory six. Predict the result of a fold accumulating shares and a scan emitting positions after each update. How would a pre-trade scan differ?

The fold ends at eleven. After each update the scan emits ten, nine and eleven. With a pre-trade scan, save the old state before adding the current fill and emit that saved value. The resulting observations are six, ten and nine.

## Chapter 7

**Generics, traits and macros**

### 7.1  Generic type bounds with Ord

Pages 157 and 158  ·  [Original program](studies/first/Study61.rs)  ·  [Revised program](studies/change/Study61.rs)

**1.** Raise the share limit to 150 while leaving inventory unchanged.

```rust
fn cap<T: Ord>(x: T, limit: T) -> T {
    if x > limit { limit } else { x }
}
fn main() {
    let shares = cap(120_u32, 150);
    let inventory = cap(-12_i64, 10);
    println!("{shares} {inventory}");
}
```

**Revised output**

```text
120 -12
```

The unsigned request now fits without a reduction. Signed inventory stays at minus twelve because the function caps the value without constraining its absolute magnitude.

**2.** What happens when the original cap function receives a value equal to its limit in either integer type?

Equality fails the strict test and the function returns the supplied value. Its numerical result agrees with the limit even though the other branch was skipped.

**Repair to the original program, line 1**

```rust
fn cap<T: Ord>(x: T, limit: T) -> T {
```

The comparison needs an ordering guarantee on the generic type. Restore the total-order bound in the declaration.

### 7.2  where clauses and Sub bounds

Pages 159 and 160  ·  [Original program](studies/first/Study62.rs)  ·  [Revised program](studies/change/Study62.rs)

**1.** Reverse the two fractional arguments.

```rust
use std::ops::Sub;
fn change<T>(first: T, last: T) -> T
where T: Sub<Output = T> {
    last - first
}
fn main() {
    println!("{}", change(100, 103));
    println!("{}", change(0.75, 0.5));
}
```

**Revised output**

```text
3
-0.25
```

The integer calculation still reports a gain of three. With the fractional inputs reversed, the same subtraction gives a loss of one quarter.

**2.** Can one call combine an integer first argument with a floating-point second argument in this generic difference function?

Both parameters share the same type variable. Convert the integer to the desired floating-point type before calling the function with mixed source representations.

**Repair to the original program, line 3**

```rust
where T: Sub<Output = T> {
```

Subtraction can return a different type from its operands. Constrain its associated output to the function's declared result.

### 7.3  Const generics for array lengths

Pages 161 and 162  ·  [Original program](studies/first/Study63.rs)  ·  [Revised program](studies/change/Study63.rs)

**1.** Append 100 to the array.

```rust
fn samples<const N: usize>(_: &[i64; N]) -> usize {
    N
}
fn main() {
    let p = [99, 101, 103, 100];
    println!("{}", samples(&p));
}
```

**Revised output**

```text
4
```

The compiler now infers four for `N` at the call site. Since the count follows from the array type, the pattern `_` can ignore the actual prices.

**2.** Why can the function return a length without giving its array parameter a name inside the body?

The array type carries its length through the constant parameter. Rust infers that length from the argument and the body returns it without inspecting prices.

**Repair to the original program, line 6**

```rust
    println!("{}", samples(&p));
```

The function reads an array through a reference. Borrow the buffer when passing it to the size calculation.

### 7.4  Default methods in traits

Pages 163 and 164  ·  [Original program](studies/first/Study64.rs)  ·  [Revised program](studies/change/Study64.rs)

**1.** Override `bill` in the implementation with a flat charge of five in addition to the variable charge.

```rust
trait Fee {
    fn rate(&self) -> i64;
    fn bill(&self, n: i64) -> i64 {
        n * self.rate()
    }
}
struct Desk(i64);
impl Fee for Desk {
    fn rate(&self) -> i64 { self.0 }
    fn bill(&self, n: i64) -> i64 {
        5 + n * self.rate()
    }
}
fn main() {
    println!("{}", Desk(2).bill(8));
}
```

**Revised output**

```text
21
```

The desk still supplies two cents per share through `rate`. Its own billing method now takes precedence over the trait default and adds five cents to this execution.

**2.** How much would the original default tariff charge if the transaction contained no shares at all?

By default the calculation multiplies quantity by the per-share rate. With zero shares it produces zero, which a separate minimum commission rule could change.

**Repair to the original program, line 9**

```rust
    fn rate(&self) -> i64 { self.0 }
```

Match the trait's declared rate type. The implementation must return a numerical fee per share.

### 7.5  Trait objects and dynamic dispatch

Pages 165 and 166  ·  [Original program](studies/first/Study65.rs)  ·  [Revised program](studies/change/Study65.rs)

**1.** Change the quantity in the variable policy to six shares.

```rust
trait Fee { fn cents(&self) -> i64; }
struct Flat;
struct Variable(i64);
impl Fee for Flat { fn cents(&self) -> i64 { 5 } }
impl Fee for Variable {
    fn cents(&self) -> i64 { self.0 * 2 }
}
fn main() {
    let rules: [&dyn Fee; 2] = [&Flat, &Variable(6)];
    for rule in rules {
        println!("{}", rule.cents());
    }
}
```

**Revised output**

```text
5
12
```

The first policy remains a flat five cents. Meanwhile the second now charges twelve. Both policies use the same call site despite relying on different data.

**2.** Would reversing the entries in the array of fee policies change either of the two charges themselves?

Each object retains its own behavior and data. With the array reversed, the charges of five and eight cents appear in the opposite order.

**Repair to the original program, line 9**

```rust
    let rules: [&dyn Fee; 2] = [&Flat, &Variable(4)];
```

Trait objects have no single fixed size. Store references to those objects in the fixed-size array.

### 7.6  From implementations and Into

Pages 167 and 168  ·  [Original program](studies/first/Study66.rs)  ·  [Revised program](studies/change/Study66.rs)

**1.** Express a refund by passing minus 1005 cents.

```rust
struct Cents(i64);
struct Dollars(f64);
impl From<Cents> for Dollars {
    fn from(p: Cents) -> Self {
        Self(p.0 as f64 / 100.0)
    }
}
fn main() {
    let value: Dollars = Cents(-1005).into();
    println!("{:.2}", value.0);
}
```

**Revised output**

```text
-10.05
```

The sign survives the conversion, turning the same nominal amount into a refund. This floating-point wrapper serves display purposes here. Large integer balances can lose precision when converted.

**2.** Can the report convert the dollar wrapper back into cents through the same trait implementation automatically?

The supplied implementation defines a conversion from cents to dollars. Conversion in the opposite direction needs its own rule, including how to round fractional cents.

**Repair to the original program, line 9**

```rust
    let value: Dollars = Cents(1005).into();
```

The target type annotation does not invoke the conversion. Request the conversion after constructing the cents value.

### 7.7  Operator overloading with Add

Pages 169 and 170  ·  [Original program](studies/first/Study67.rs)  ·  [Revised program](studies/change/Study67.rs)

**1.** Replace the two-share sale with a two-share purchase.

```rust
use std::ops::Add;
struct Shares(i64);
impl Add for Shares {
    type Output = Self;
    fn add(self, right: Self) -> Self {
        Self(self.0 + right.0)
    }
}
fn main() {
    let net = Shares(7) + Shares(2);
    println!("{}", net.0);
}
```

**Revised output**

```text
9
```

The arithmetic moves from seven minus two to seven plus two. Since the operator returns `Shares`, the resulting position could enter another addition subject to the same unit contract.

**2.** What would `Shares(7) + Shares(-2) + Shares(1)` contain after both addition operations in this expression finish executing?

Seven minus two produces a five-share object. Its type can serve as the next left operand, so the final object holds six shares.

**Repair to the original program, line 4**

```rust
    type Output = Self;
```

The addition method returns another share quantity. The associated output type needs to match that declared result.

### 7.8  Module paths and pub visibility

Pages 171 and 172  ·  [Original program](studies/first/Study68.rs)  ·  [Revised program](studies/change/Study68.rs)

**1.** Attempt construction with a zero price.

```rust
mod market {
    pub struct Price(i64);
    impl Price {
        pub fn new(p: i64) -> Option<Self> {
            (p > 0).then_some(Self(p))
        }
        pub fn cents(&self) -> i64 { self.0 }
    }
}
fn main() {
    let p = market::Price::new(0);
    println!("{:?}", p.map(|x| x.cents()));
}
```

**Revised output**

```text
None
```

The module now returns `None` and the mapping closure never receives an instance. Code outside the module cannot bypass the check by writing the private tuple field in a constructor call.

**2.** Would the constructor expose an invalid price if the raw integer were minus one rather than zero?

Both nonpositive inputs yield an empty option. The mapping closure receives no price instance, leaving the report unable to access an invalid field.

**Repair to the original program, line 11**

```rust
    let p = market::Price::new(102);
```

The raw field belongs to the module. Use the public constructor so the price undergoes validation.

### 7.9  Blanket implementations with Display

Pages 173 and 174  ·  [Original program](studies/first/Study69.rs)  ·  [Revised program](studies/change/Study69.rs)

**1.** Replace the numeric field with a Boolean value of `true`.

```rust
use std::fmt::Display;
trait Field { fn field(&self) -> String; }
impl<T: Display> Field for T {
    fn field(&self) -> String {
        format!("[{self}]")
    }
}
fn main() {
    println!("{}", true.field());
    println!("{}", "XYZ".field());
}
```

**Revised output**

```text
[true]
[XYZ]
```

Both integers and Boolean values already implement the required formatting trait. The brackets therefore remain part of the protocol when the first field changes type, while the symbol stays intact.

**2.** How could a report preserve the formatted result after the original receiver has gone out of scope?

Store the string returned by `field()`. The formatting macro creates owned text, allowing the report to keep that text after the receiver disappears.

**Repair to the original program, line 3**

```rust
impl<T: Display> Field for T {
```

The formatting braces require a printable receiver. Reinstate the display constraint on the blanket implementation.

### 7.10  Expression matching in macro_rules!

Pages 175 and 176  ·  [Original program](studies/first/Study70.rs)  ·  [Revised program](studies/change/Study70.rs)

**1.** Raise the fee to 102 cents.

```rust
macro_rules! valid {
    ($p:expr) => { ($p) > 0 };
}
fn main() {
    let bid = 102;
    let fee = 102;
    println!("{}", valid!(bid - fee));
}
```

**Revised output**

```text
false
```

The expression passed to the macro now evaluates to zero. Parentheses in the expansion make the subtraction a unit before the comparison, so the result describes the net amount.

**2.** If the macro argument calls a function with a side effect, how often does this expansion evaluate the supplied expression?

The expansion inserts its input once before the comparison. One invocation therefore evaluates the expression once, even though its syntax was processed during compilation.

**Repair to the original program, line 2**

```rust
    ($p:expr) => { ($p) > 0 };
```

The macro argument contains subtraction. Accept a full expression instead of restricting the argument to one identifier.

### Chapter 7 review, pages 177 and 178

**1.** The generic comparison `fn cap<T>(x: T, max: T) -> T` relies on `x > max`. Supply a sufficient ordering bound and explain whether ordinary floating-point prices satisfy that chosen total-order requirement.

Write `fn cap<T: Ord>(x: T, max: T) -> T`. Integer types meet the total-order requirement. Ordinary `f64` values implement partial ordering because a NaN can be unordered, so this stronger bound excludes them. The comparison itself could also use `PartialOrd` with an explicit NaN policy.

**2.** The trait declares `fn fee(&self) -> i64;` and supplies a default `bill` method calling `self.fee()` twice. One implementation returns three cents and another returns seven. What does the unchanged default bill produce for each?

The method calls the receiver's implementation each time. With three cents per call it totals six, while the other implementation returns fourteen across two calls. Neither type needs to override the bill method because its common calculation already uses the varying rate.

**3.** The type `Shares` implements `Add` with `type Output = Self;`. If the two operands represent eight shares and a sale of three, what should the method return and why would a bare integer fail?

Return `Shares(5)` when the stored counts are eight and minus three. The associated output type promises another instance of the same share type. Without the wrapper, a bare five would violate the trait method's return signature.

## Chapter 8

**I/O, threads and checked integers**

### 8.1  Buffered I/O with Cursor and BufRead

Pages 180 and 181  ·  [Original program](studies/first/Study71.rs)  ·  [Revised program](studies/change/Study71.rs)

**1.** Insert an empty line between the two observations.

```rust
use std::io::{BufRead, Cursor};
fn main() {
    let source = Cursor::new(b"100\n\n104\n");
    for line in source.lines() {
        let text = line.expect("Read failed");
        println!("[{text}]");
    }
}
```

**Revised output**

```text
[100]
[]
[104]
```

The empty record appears between brackets on its own line. Since the final newline ends the last record without creating another one, the extra observation comes from the internal blank line.

**2.** How does the line iterator handle an input whose last valid record lacks a terminating newline?

When the stream ends, any remaining text still appears as a final line. The report retains the final price without requiring another delimiter.

**Repair to the original program, line 1**

```rust
use std::io::{BufRead, Cursor};
```

The cursor provides the bytes, but a trait supplies the line reader. Import the trait alongside the cursor.

### 8.2  Byte buffers and the write! macro

Pages 182 and 183  ·  [Original program](studies/first/Study72.rs)  ·  [Revised program](studies/change/Study72.rs)

**1.** Replace the comma with a two-character separator of comma and space.

```rust
use std::io::Write;
fn main() {
    let mut bytes = Vec::new();
    for p in [100, 102] {
        write!(&mut bytes, "{p}, ").unwrap();
    }
    println!("{}", bytes.len());
    println!("{}", String::from_utf8(bytes).unwrap());
}
```

**Revised output**

```text
10
100, 102, 
```

Each write now emits one more byte, including the final write. The count grows by two even though the trailing space can be difficult to spot on a display.

**2.** Why must the byte count be read before the vector is handed to the UTF-8 conversion in this program?

The conversion takes ownership of the vector. Measure its length beforehand or obtain the resulting string's byte length after a successful conversion.

**Repair to the original program, line 5**

```rust
        write!(&mut bytes, "{p},").unwrap();
```

Each write grows the output buffer. Pass the formatter an exclusive reference to the byte vector.

### 8.3  Duration units and conversions

Pages 184 and 185  ·  [Original program](studies/first/Study73.rs)  ·  [Revised program](studies/change/Study73.rs)

**1.** Use `as_secs_f64` for the first display.

```rust
use std::time::Duration;
fn main() {
    let delay = Duration::from_millis(1550);
    println!("{}", delay.as_secs_f64());
    println!("{}", delay.as_millis());
}
```

**Revised output**

```text
1.55
1550
```

The second line confirms that the interval itself never changed. Expressed as fractional seconds, the delay retains the 550 milliseconds the whole-second count had left out.

**2.** What duration would a reader reconstruct by multiplying the original whole-second count by one thousand milliseconds?

One whole second gives a reconstructed interval of one thousand milliseconds, leaving 550 milliseconds of the original delay outside that measurement.

**Repair to the original program, line 3**

```rust
    let delay = Duration::from_millis(1550);
```

The millisecond constructor expects a whole count. Convert seconds into an integer number of milliseconds before constructing the interval.

### 8.4  Thread ownership with spawn and join

Pages 186 and 187  ·  [Original program](studies/first/Study74.rs)  ·  [Revised program](studies/change/Study74.rs)

**1.** Compute the product of the three sizes with `product::<i64>()` instead.

```rust
use std::thread;
fn main() {
    let batch = vec![2_i64, 3, 5];
    let job = thread::spawn(move || {
        batch.into_iter().product::<i64>()
    });
    let total = job.join().expect("Worker failed");
    println!("{total}");
}
```

**Revised output**

```text
30
```

The worker processes the same three values but applies a different reduction. Addition measures total shares. Multiplication gives thirty, which has no interpretation as a share count here.

**2.** Which line would prevent an ordinary total from being reported if the worker panicked before producing its sum?

The call to `join` reports failure and `expect` then panics with the supplied message. Control never reaches the final print statement.

**Repair to the original program, line 8**

```rust
    println!("{total}");
```

The worker owns and consumes the batch. After joining, display the returned total rather than the moved vector.

### 8.5  Scoped threads and borrowed slices

Pages 188 and 189  ·  [Original program](studies/first/Study75.rs)  ·  [Revised program](studies/change/Study75.rs)

**1.** Move the split to index three.

```rust
use std::thread;
fn main() {
    let q = [2_i64, 3, 7, 5];
    let (left, right) = q.split_at(3);
    thread::scope(|s| {
        let x = s.spawn(|| left.iter().sum::<i64>());
        let y = right.iter().sum::<i64>();
        println!("{} {y}", x.join().unwrap());
    });
}
```

**Revised output**

```text
12 5
```

Seven shares move from the second subtotal to the first. The two results still add to seventeen, so the boundary changes how much work each side receives without changing the total.

**2.** Does the order in which the two subtotals are printed identify which thread completed its calculation first?

Output order follows the argument positions in the print call. Either calculation could finish first without changing which subtotal appears on the left.

**Repair to the original program, line 4**

```rust
    let (left, right) = q.split_at(2);
```

The split denotes a position counted from the start. Use a valid unsigned boundary between the two slices.

### 8.6  Bounded and unbounded mpsc channels

Pages 190 and 191  ·  [Original program](studies/first/Study76.rs)  ·  [Revised program](studies/change/Study76.rs)

**1.** Replace the unbounded channel with `mpsc::sync_channel(1)` and add a final quantity of ten.

```rust
use std::sync::mpsc;
use std::thread;
fn main() {
    let (tx, rx) = mpsc::sync_channel(1);
    let job = thread::spawn(move || {
        for q in [4, 6, 8, 10] { tx.send(q).unwrap(); }
    });
    let data: Vec<_> = rx.into_iter().collect();
    job.join().unwrap();
    println!("{data:?}");
}
```

**Revised output**

```text
[4, 6, 8, 10]
```

One available buffer slot can force the producer to wait for the consumer. After each receive the slot becomes available again, so the fourth message still reaches the final vector in order.

**2.** What would keep the receiving iterator waiting after the worker finishes, even if its three messages had all arrived?

Another live sender would keep the channel open. Drop any spare sender before collecting if the worker should determine when the stream ends.

**Repair to the original program, line 9**

```rust
    job.join().unwrap();
```

Wait for the sending thread through its join handle. Check the letter order in the method name.

### 8.7  Shared mutable state with Arc and Mutex

Pages 192 and 193  ·  [Original program](studies/first/Study77.rs)  ·  [Revised program](studies/change/Study77.rs)

**1.** Report a three-share sale instead of the purchase of three shares.

```rust
use std::sync::{Arc, Mutex};
use std::thread;
fn main() {
    let total = Arc::new(Mutex::new(0));
    thread::scope(|s| {
        for n in [-3, 7] {
            let copy = Arc::clone(&total);
            s.spawn(move || {
                *copy.lock().unwrap() += n;
            });
        }
    });
    println!("{}", *total.lock().unwrap());
}
```

**Revised output**

```text
4
```

Both workers still update the same integer. The total falls by six because the first contribution changes sign. No output order between the workers is required to reproduce this sum.

**2.** Is a second independent balance created when each worker clones the reference-counted handle to the mutex?

All clones point to the same allocation. They provide distinct ownership handles, while the mutex inside that allocation still protects one shared balance.

**Repair to the original program, line 9**

```rust
                *copy.lock().unwrap() += n;
```

The successful lock returns a guard. Dereference it to update the protected balance rather than the guard object.

### 8.8  AtomicUsize and relaxed ordering

Pages 194 and 195  ·  [Original program](studies/first/Study78.rs)  ·  [Revised program](studies/change/Study78.rs)

**1.** Increase the added batch to eight messages.

```rust
use std::sync::atomic::{AtomicUsize, Ordering};
fn main() {
    let count = AtomicUsize::new(7);
    let before = count.fetch_add(8, Ordering::Relaxed);
    let after = count.load(Ordering::Relaxed);
    println!("{before} {after}");
}
```

**Revised output**

```text
7 15
```

The returned old count stays at seven while the later load changes. If a worker reported the return value as its updated balance, it would omit its own contribution.

**2.** Would the ordering selected here establish that a separate ordinary data structure was ready for another thread to read?

Relaxed ordering protects the counter operation itself. Publication of other data requires a suitable synchronization mechanism before another thread relies on the counter.

**Repair to the original program, line 5**

```rust
    let after = count.load(Ordering::Relaxed);
```

Atomic reads require a memory ordering argument. Specify the relaxed policy for this independent observation.

### 8.9  Checked integer conversion with TryFrom

Pages 196 and 197  ·  [Original program](studies/first/Study79.rs)  ·  [Revised program](studies/change/Study79.rs)

**1.** Increase the quantity by one.

```rust
fn main() {
    let quantity = 65_536_u32;
    match u16::try_from(quantity) {
        Ok(q) => println!("Encoded {q}"),
        Err(_) => println!("Too large"),
    }
}
```

**Revised output**

```text
Too large
```

With 65,535 shares the field is full. One more share triggers a conversion error, preventing a truncated amount from appearing as a valid report of zero shares.

**2.** Could a quantity of zero follow the successful branch even if the application requires strictly positive orders?

Zero fits the unsigned destination type. The checked conversion therefore succeeds, and the application needs a separate positive-size check before accepting the order.

**Repair to the original program, line 3**

```rust
    match u16::try_from(quantity) {
```

The wider unsigned source may exceed the field. Use the checked conversion whose result can represent failure.

### 8.10  Overflow checks with try_fold

Pages 198 and 199  ·  [Original program](studies/first/Study80.rs)  ·  [Revised program](studies/change/Study80.rs)

**1.** Increase the second fill to sixteen shares.

```rust
fn main() {
    let fills = [240_u8, 16, 3];
    let sum = fills.into_iter()
        .try_fold(0_u8, |n, q| n.checked_add(q));
    println!("{sum:?}");
}
```

**Revised output**

```text
None
```

The original three fills use the range through its final unit. After the revision, two fills already exceed the limit and the last observation never enters the reduction. Wider counters can preserve the full quantity.

**2.** How would the original reduction behave with no fills when the initial value is still an unsigned zero?

No addition takes place and no failure occurs. The fallible reduction returns `Some(0)`, retaining the supplied initial state inside a successful result.

**Repair to the original program, line 4**

```rust
        .try_fold(0_u8, |n, q| n.checked_add(q));
```

The fallible reduction needs a success or failure signal from each step. Use checked addition to supply an option.

### Chapter 8 review, pages 200 and 201

**1.** The delay lasts 2,375 milliseconds. Predict the outputs from `as_secs()`, `as_secs_f64()` and `as_millis()` on the same duration. Which one preserves all the information while keeping the result in integer milliseconds?

The whole-second count is two, the floating-point seconds are 2.375 and the integer milliseconds are 2,375. Choose `as_millis()` for a record with millisecond units. The first conversion discards 375 milliseconds from its result while the stored duration retains them.

**2.** The consumer collects from a channel until it closes. After sending three records the producer exits, yet the consumer keeps waiting. Explain how an unused sender in the main thread causes this behavior and how to fix it.

The channel stays open while any sender remains alive. Once the consumer drains the three records, its next request waits for another message. Drop the spare sender before collecting, or move the sole sender into the producer so its exit closes the channel.

**3.** Suppose `AtomicUsize::new(9)` initializes a count. Two sequential calls to `fetch_add` add four and then six, with no other writers. Predict the two returned values and the count loaded afterward.

The first update returns nine and stores thirteen. Before raising the count to nineteen, the next update returns thirteen. Once both updates finish, the later load sees nineteen. Report that final load if the task needs the balance after both contributions rather than the previous count.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  9.2 Boolean operators and if expressions

Exercise on page 204  ·  Solution on page 228

Give `state.rs` a bid and ask of zero, then try 1005 on both sides. Why might equal prices lead to different labels?

Replace the two bindings with the pair below. The first test rejects zero prices, so the program prints `invalid` before reaching the equality test. Change both zeros to 1005 and both prices pass the first test. Equality now selects `locked`.

```rust
let bid = 0_i64;
let ask = 0_i64;
```

### Exercise 2  9.3 Option returns and checked arithmetic

Exercise on page 206  ·  Solution on page 228

Change the last quantity in `amount.rs` from two to one. What does the final line print? Can the function tell its caller why it failed on the earlier input?

Replace the final print statement. The largest signed 64-bit integer multiplied by one fits, so the output is `Some(9223372036854775807)`. Multiplication by two and an invalid quantity both return `None`. Distinct error variants in a `Result` would let the caller tell those causes apart.

```rust
println!("{:?}", amount(i64::MAX, 1));
```

### Exercise 3  9.4 Arrays, vectors and loop control

Exercise on page 207  ·  Solution on page 229

Print the retained positions in `indices.rs` in their original time order. Give the sequence of index and value pairs.

Each call to `pop` removed the last element. Use the loop below in place of the last loop. The new loop visits the stored indices from the front and prints `0 3`, `1 2` and `3 4` on successive lines. Index 2 is still absent because the earlier filter rejected the negative value there.

```rust
for i in indices {
    println!("{i} {}", series[i]);
}
```

### Exercise 4  9.5 Slice arguments and sliding windows

Exercise on page 208  ·  Solution on page 229

Call `changes` in `windows.rs` with an empty slice. What is the difference between the result and a vector containing one zero?

Add this statement in `main`. The loop needs two entries to form a window. With none available it never calls `push` and the output is `[]`. By contrast, `[0]` would record two observed prices with no change between them.

```rust
println!("{:?}", changes(&[]));
```

### Exercise 5  9.6 Moves, copies and string borrowing

Exercise on page 210  ·  Solution on page 229

Call `show(&original);` in `symbol.rs` just after assigning `original` to `record`. Explain the compiler's objection and let the two names own independent strings.

The first assignment moved ownership into `record`, leaving no value to borrow through `original`. Replace that assignment with the lines below. The new call prints `Instrument XYZ`. After the suffix is appended, `record` holds `XYZ.A` while `original` still holds `XYZ`.

```rust
let mut record = original.clone();
show(&original);
```

### Exercise 6  9.7 Mutable borrows and lifetime parameters

Exercise on page 211  ·  Solution on page 230

Keep the maximum of the two prices in `borrow.rs` so it can still be printed after the correction. What happens to the original pair?

Replace the binding for `before` and move its print statement below the call to `correct`. The star reads the integer through the returned reference. Because `i64` is copied, the earlier maximum remains 4 while the corrected pair becomes `[3, 3]`.

```rust
let before = *larger(&series[0],
                     &series[1]);
```

### Exercise 7  9.8 Struct definitions and impl blocks

Exercise on page 212  ·  Solution on page 230

Give `Quote::new` a bid of 1002 and an ask of 1001 in `quote.rs`. Explain the missing output and make the rejection visible.

The ask falls below the bid, so the constructor returns `None`. With the original `if let`, that case produced no output. Replace the conditional in `main` with this one to print `Rejected` and keep the original display for a valid quote.

```rust
if let Some(q) = Quote::new(1002, 1001) {
    println!("{q:?} {}", q.spread());
} else {
    println!("Rejected");
}
```

### Exercise 8  9.9 Result variants and match expressions

Exercise on page 214  ·  Solution on page 230

Predict the three lines in `errors.rs`. Add the pair `(9, 9)` and explain which pattern processes it.

Use this array in the loop. The original cases print `Width 2`, `Bad price` and `Crossed by 2`. Equal positive prices satisfy the checks and yield `Ok(0)`. That arm precedes `Ok(n)`, so the fourth line reads `Locked`.

```rust
[(7, 9), (0, 9), (11, 9), (9, 9)]
```

### Exercise 9  9.11 HashMap entries and key lookup

Exercise on page 217  ·  Solution on page 231

Feed `counts.rs` two occurrences of DEF separated by XYZ. Keep the lookup order unchanged. Which symbol is absent?

Replace the first array with the one below. One occurrence of DEF brings the counter to one and the next raises it to two. The lookup loop prints `ABC missing`, `XYZ 1` and `DEF 2`. Its own array determines the display order, independent of how the map stores the keys.

```rust
["DEF", "XYZ", "DEF"]
```

### Exercise 10  9.12 Iterator adapters and closures

Exercise on page 218  ·  Solution on page 231

Compute mean excess in `excess.rs` across all observations and then across breaches. How should the second calculation handle a sample with no breaches?

Add the expressions below after `sum` is computed. The excesses 1, 3 and 2 add up to six cents. Division by six observations gives 1 and division by three breaches gives 2. With no breaches, the conditional mean has no denominator. The guard keeps the second calculation out of that case.

```rust
println!("{}", sum as f64 / widths.len() as f64);
if !excess.is_empty() {
    println!("{}", sum as f64 / excess.len() as f64);
}
```

### Exercise 11  9.13 Generic functions and trait bounds

Exercise on page 219  ·  Solution on page 231

Raise the limit in both calls to `wide` in `traits.rs` to three. Will the two implementations of `Width` agree at that boundary?

Use these arguments in place of the final print statement. Subtract 1002 from 1005 and the result agrees with the stored width of three. Each comparison asks whether three exceeds three, so the program prints `false false`. If the threshold should pass, use `>=`.

```rust
println!("{} {}", wide(&q, 3),
         wide(&saved, 3));
```

### Exercise 12  9.15 Thread communication with mpsc

Exercise on page 222  ·  Solution on page 232

Append a zero to the input array in `channel.rs`. Make the receiver distinguish this run from the original even when the sum agrees.

Send `[3_i64, 2, 4, 0]`. Replace the declaration of `total` and the receiving loop with these lines. The count reaches four because the zero travels through the channel too. Expect `4 9` and then the original total of 9. The earlier three messages would have given `3 9`.

```rust
let (mut total, mut count) = (0_i64, 0);
for width in rx {
    total += width;
    count += 1;
}
println!("{count} {total}");
```

### Exercise 13  9.16 Tuple patterns and optional state

Exercise on page 223  ·  Solution on page 232

Trace the accepted widths in `replay.rs`. Check the two changes and state how many sequence steps the last change covers.

After widths of 3 and 2, the duplicate number 2 fails the sequence test and number 3 carries a crossed quote. Number 4 has width 5. The changes are minus one and plus three, with the latter measured from 2 to 4. Add this assertion after the print statement. Incremental messages would require recovery of the missing updates.

```rust
assert_eq!(replay(&rows),
           vec![(2, -1), (4, 3)]);
```

### Exercise 14  9.18 Checked arithmetic with try_fold

Exercise on page 226  ·  Solution on page 233

Calculate the result of `cost` in `shortfall.rs` for the two fills and for an empty slice. How would you verify that the example covers 100 shares?

Forty shares contribute minus eighty cents before charges, sixty contribute 180 and the two fees add twenty. The function returns `Some(120)`. With an empty slice the fold leaves the initial sum at zero, yielding `Some(0)`. Append both checks to `main`. Here a separate volume check confirms 100 shares.

```rust
assert_eq!(cost(&[]), Some(0));
let qty: i64 = rows.iter().map(|r| r.0).sum();
assert_eq!(qty, 100);
```
