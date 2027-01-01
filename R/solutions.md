# R | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 193 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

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

**Values, vectors and arithmetic**

### 1.1  Variable assignment with <-

Pages 19 and 20  ·  [Original program](studies/first/Study01.R)  ·  [Revised program](studies/change/Study01.R)

**1.** Recalculate the bill after the second price arrives.

```r
price <- 25
shares <- 12
bill <- price * shares
price <- 26
bill <- price * shares
print(price)
print(bill)
```

**Revised output**

```text
[1] 26
[1] 312
```

Both runs finish with a price of 26. The original bill still holds 300 because R evaluated it at 25. Another assignment brings the amount to 312.

**2.** Where would you place an assignment to `old_price` if the report needs to retain both quotes after the update?

Bind `old_price <- price` while the price still equals 25. Once the second assignment runs, the two names hold 25 and 26.

**Repair to the original program, line 3**

```r
bill <- price * shares
```

Match the plural name assigned to the position size. R treats the singular spelling as a different object.

### 1.2  Console output with print() and cat()

Pages 21 and 22  ·  [Original program](studies/first/Study02.R)  ·  [Revised program](studies/change/Study02.R)

**1.** Set the argument separator of `cat` to the empty string and put a dollar sign before the amount.

```r
qty <- 20
px <- 51
bill <- qty * px
print(bill)
cat("$", bill, "\n", sep = "")
```

**Revised output**

```text
[1] 1020
$1020
```

Although the numeric display keeps its index marker, the text line joins the currency sign to the amount. Both lines still describe a bill of 1,020.

**2.** Suppose another call to `cat` prints a trade identifier immediately afterward. What separates it from the bill in the original output?

The explicit newline ends the bill's line before the next identifier arrives. Without that character, both calls could write on the same line.

**Repair to the original program, line 5**

```r
cat("USD", bill, "\n")
```

Quote the currency label so the console receives text. Without quotes R tries to look up a variable named USD.

### 1.3  Arithmetic precedence and parentheses

Pages 23 and 24  ·  [Original program](studies/first/Study03.R)  ·  [Revised program](studies/change/Study03.R)

**1.** Treat the two-unit charge as a fee on every share.

```r
qty <- 8
price <- 100
fee <- 2
cash <- qty * (price + fee)
print(cash)
```

**Revised output**

```text
[1] 816
```

One fee becomes eight, adding seven charges of two each to the original bill. Whether a fee is quoted per order or per share decides which expression belongs in the model.

**2.** If the fee represents a rebate of two units, how should its sign change and what is the original order cost?

Set `fee <- -2`. Eight shares at 100 still require 800 before adjustments, and adding the negative order fee reduces that amount to 798.

**Repair to the original program, line 4**

```r
cash <- qty * price + fee
```

Check how many closing parentheses follow the fee. Restore the original single charge after multiplying quantity and price.

### 1.4  Integer literals, doubles and typeof()

Pages 25 and 26  ·  [Original program](studies/first/Study04.R)  ·  [Revised program](studies/change/Study04.R)

**1.** Drop the suffix on the lot size.

```r
lots <- 4L
size <- 25
shares <- lots * size
print(shares)
print(typeof(shares))
print(typeof(shares / 2))
```

**Revised output**

```text
[1] 100
[1] "double"
[1] "double"
```

Both products represent 100 shares, but the double input promotes the multiplication result to double. Ordinary division already returned a double in the first program even though the answer was a whole number.

**2.** Compare `typeof(shares)` with `typeof(shares + 0.0)` in the original program. Should their numerical values agree?

Both expressions represent 100 shares. The original product has integer storage, while adding a double zero gives the resulting value double storage.

**Repair to the original program, line 3**

```r
shares <- lots * size
```

The quoted digits form a string. Use the numeric lot-size variable already defined on the preceding line.

### 1.5  Quotients with %/% and remainders with %%

Pages 27 and 28  ·  [Original program](studies/first/Study05.R)  ·  [Revised program](studies/change/Study05.R)

**1.** Represent the position as a signed short quantity.

```r
q <- -227
lot <- 100
whole <- q %/% lot
rest <- q %% lot
print(c(whole, rest))
print(whole * lot + rest)
```

**Revised output**

```text
[1] -3 73
[1] -227
```

Negative 227 divides into minus three lots and a positive remainder of 73. Desks that want two full lots short and 27 shares short can decompose the absolute size and keep direction separate.

**2.** How could you determine whether all 227 shares fit into complete lots without first computing the number of whole lots?

Check `q %% lot == 0`. Here the remainder is 27, so the condition fails and part of the position requires an odd lot.

**Repair to the original program, line 3**

```r
whole <- q %/% lot
```

The divisor was named for one lot. Look up its singular spelling before computing the quotient.

### 1.6  Vector arithmetic with c() and sum()

Pages 29 and 30  ·  [Original program](studies/first/Study06.R)  ·  [Revised program](studies/change/Study06.R)

**1.** Reverse the order of the quantities with `rev` while keeping prices in place.

```r
price <- c(100, 101, 105)
qty <- c(2, 1, 4)
value <- price * rev(qty)
print(value)
print(sum(value))
print(length(value))
```

**Revised output**

```text
[1] 400 101 210
[1] 711
[1] 3
```

All three prices and sizes remain in the file. Four shares now pair with 100 and two with 105, reducing the bill by ten. No count of records would detect that change.

**2.** What average price did the original buyer pay across all seven shares? Specify a calculation using the two existing vectors.

Use `sum(value) / sum(qty)`. The cash outlay is 721 for seven shares, giving a weighted mean price of 103 per share.

**Repair to the original program, line 3**

```r
value <- price * qty
```

Keep quantities in the numeric vector. The added list wrapper prevents elementwise multiplication with the execution prices.

### 1.7  Vector recycling and unequal lengths

Pages 31 and 32  ·  [Original program](studies/first/Study07.R)  ·  [Revised program](studies/change/Study07.R)

**1.** Deduct a single common amount from every observation.

```r
price <- c(100, 200, 300, 400)
discount <- 1
net <- price - discount
print(net)
print(length(discount))
print(length(net))
```

**Revised output**

```text
[1]  99 199 299 399
[1] 1
[1] 4
```

The original four deductions alternate between one and two. Once all four deductions are one, the second and fourth adjusted prices each rise by one.

**2.** If the feed contained a fifth price of 500, which discount would apply and what additional signal should R produce?

The first discount repeats at the fifth position, giving 499. R warns because five entries cannot contain a whole number of two-entry patterns.

**Repair to the original program, line 3**

```r
net <- price - discount
```

Remove the quotation marks to subtract the values already assigned to the discount vector.

### 1.8  Type coercion in named vectors

Pages 33 and 34  ·  [Original program](studies/first/Study08.R)  ·  [Revised program](studies/change/Study08.R)

**1.** Use A and B as names on the two price entries.

```r
p <- c(A = 98, B = 102)
print(p)
print(typeof(p))
print(length(p))
print(is.numeric(p))
```

**Revised output**

```text
  A   B 
 98 102 
[1] "double"
[1] 2
[1] TRUE
```

The first vector has three character entries. With the identifiers stored as labels, the two remaining elements have type double and can enter arithmetic without conversion.

**2.** Which elements of the original mixed vector can become valid numeric prices if you first omit the instrument label?

Choose `p[-1]` and convert those strings with `as.numeric`. Both remaining entries contain valid digits and recover the original prices of 98 and 102.

**Repair to the original program, line 1**

```r
p <- c("A", 98, 102)
```

The first item is a literal instrument label. Place quotes around it before combining it with the two numbers.

### 1.9  Sequence steps and lengths in seq()

Pages 35 and 36  ·  [Original program](studies/first/Study09.R)  ·  [Revised program](studies/change/Study09.R)

**1.** Keep the endpoints but ask for three equally spaced observations.

```r
low <- 99
high <- 101
levels <- seq(low, high, length.out = 3)
print(levels)
print(diff(levels))
print(length(levels))
```

**Revised output**

```text
[1]  99 100 101
[1] 1 1
[1] 3
```

Half-unit spacing gave five levels, including both ends. Three levels leave two intervals across a span of two, so the step rises to one.

**2.** How far would the grid reach if its spacing became 0.6 and all the original bounds stayed in place?

From 99 the sequence steps through 99.6, 100.2 and 100.8. Another step would pass 101, so the final requested boundary remains absent.

**Repair to the original program, line 3**

```r
levels <- seq(low, high, by = 0.5)
```

The endpoint exceeds the start. Give the sequence a positive step so successive levels approach that endpoint.

### 1.10  Repetition with times and each in rep()

Pages 37 and 38  ·  [Original program](studies/first/Study10.R)  ·  [Revised program](studies/change/Study10.R)

**1.** Repeat each instrument twice before advancing to the next one.

```r
names_in <- c("A", "B", "C")
symbol <- rep(names_in, each = 2)
day <- rep(1:2, each = 3)
key <- paste(day, symbol, sep = "-")
print(key)
print(anyDuplicated(key))
```

**Revised output**

```text
[1] "1-A" "1-A" "1-B" "2-B" "2-C" "2-C"
[1] 2
```

Two sessions originally had one observation per instrument. With the revised order the key 1-A appears twice. `anyDuplicated` returns the location of that second occurrence, or zero when every key differs.

**2.** If you removed the separator from each original key, could a reader still distinguish the three symbols on day two here?

Yes, because these day numbers and symbols each use a single character. Variable-length fields could later make the same construction ambiguous.

**Repair to the original program, line 2**

```r
symbol <- rep(names_in, times = 2)
```

Repetition counts cannot be negative. Two full cycles require a positive count of two.

### Chapter 1 review, pages 39 and 40

**1.** The analyst runs `q <- 5`, `fee <- q * 2` and `q <- 8` in sequence. Predict `c(q, fee)`. Which statement must run again to express the latest quantity in the fee?

The vector contains eight and ten. R stored the fee computed with five units when the assignment ran. Execute `fee <- q * 2` once more after updating the quantity and the resulting vector will contain eight and sixteen.

**2.** Three prices are `c(20, 23, 24)`. The desk purchases two of each. Write a vector expression producing the three cash amounts and another expression giving the average paid per unit.

With `p <- c(20, 23, 24)` the expression `2 * p` yields 40, 46 and 48. The total of 134 covers six units, so `sum(2 * p) / 6` gives about 22.33. Equal quantities also make `mean(p)` valid here.

**3.** Compare `rep(c(2, 5), times = 2)` with `rep(c(2, 5), each = 2)`. Pair each vector with prices 10, 20, 30 and 40. How much does their ordering change total cash?

The first pattern assigns quantities 2, 5, 2 and 5, spending 380. With the second pattern, quantities of 2, 2, 5 and 5 cost 410. Three units moved from the price of 20 to the price of 30, increasing total cash by 30.

## Chapter 2

**Subscripts and missing values**

### 2.1  Positive and repeated indices

Pages 42 and 43  ·  [Original program](studies/first/Study11.R)  ·  [Revised program](studies/change/Study11.R)

**1.** Read the last price twice and then the first price.

```r
p <- c(41, 43, 42, 48)
i <- c(4, 4, 1)
out <- p[i]
print(out)
print(sum(out))
```

**Revised output**

```text
[1] 48 48 41
[1] 137
```

The count remains three but the sum increases by six because 48 replaces 42. Repeated subscripts give an observation extra weight in the result.

**2.** What would inserting zero between positions one and three do to the original selection, its length and its sum?

Zero requests no element in an ordinary positive subset. The output remains 41, 42 and 48, with three entries totaling 131.

**Repair to the original program, line 2**

```r
i <- c(1, 3, 4)
```

Choose a consistent indexing convention. All three positions belong in the selection, so each should be positive.

### 2.2  Negative subscripts and exclusion

Pages 44 and 45  ·  [Original program](studies/first/Study12.R)  ·  [Revised program](studies/change/Study12.R)

**1.** Drop the first observation from the denominator vector as well.

```r
p <- c(100, 104, 102, 106)
n <- length(p)
base <- p[-1]
print(base)
print(p[-1] / base - 1)
```

**Revised output**

```text
[1] 104 102 106
[1] 0 0 0
```

Each numerator started one session ahead of its denominator. Once the two vectors contain the same prices, every ratio is one and every measured return is zero.

**2.** Calculate the change over the complete sample from its first and final prices without adding the three simple returns.

Use `p[n] / p[1] - 1`. The opening price of 100 and final price of 106 imply a total gain of six percent.

**Repair to the original program, line 3**

```r
base <- p[-n]
```

Negative indices exclude entries from a subset. Use a single pair of brackets to retain several denominators.

### 2.3  Out-of-range subscripts and NA

Pages 46 and 47  ·  [Original program](studies/first/Study13.R)  ·  [Revised program](studies/change/Study13.R)

**1.** Request the last valid index instead of position four.

```r
r <- c(0.01, -0.02, 0.03)
i <- c(2, length(r))
sample_r <- r[i]
print(sample_r)
print(length(sample_r))
print(anyNA(sample_r))
```

**Revised output**

```text
[1] -0.02  0.03
[1] 2
[1] FALSE
```

Both subsets have length two, yet the original includes an unknown entry. After the edit, both selected positions contain measured returns.

**2.** If the series receives a fourth recorded return of zero, how does the original missingness check respond?

The requested position now exists and contains a measured zero. Both selected observations are present, so the missingness flag changes to false.

**Repair to the original program, line 3**

```r
sample_r <- r[i]
```

Double brackets demand an existing element. Use the vector of positions with ordinary brackets to observe the missing fourth value.

### 2.4  Replacement by logical index

Pages 48 and 49  ·  [Original program](studies/first/Study14.R)  ·  [Revised program](studies/change/Study14.R)

**1.** Mark flagged observations as missing instead of capping them.

```r
r <- c(-0.08, -0.01, 0.04, 0.09)
flag <- r < -0.05
clean <- r
clean[flag] <- NA_real_
print(r)
print(clean)
```

**Revised output**

```text
[1] -0.08 -0.01  0.04  0.09
[1]    NA -0.01  0.04  0.09
```

The original vector keeps the loss of eight percent. One treatment substitutes a five percent loss and the other removes the measured value from the copy. Means over complete values would use different sample sizes.

**2.** How would a return equal to minus five percent behave at the test boundary, and would the output reveal that decision?

Equality fails the strict lower test. The return remains unchanged, although its printed value would coincide with a capped observation at that boundary.

**Repair to the original program, line 4**

```r
clean[flag] <- -0.05
```

The comparison flagged the first return. Supply a replacement value rather than a vector of length zero.

### 2.5  Character subscripts and names()

Pages 50 and 51  ·  [Original program](studies/first/Study15.R)  ·  [Revised program](studies/change/Study15.R)

**1.** Keep the original order of the weights.

```r
w <- c(A = 0.7, B = 0.3)
r <- c(B = -0.01, A = 0.02)
aligned <- w
print(aligned)
print(sum(aligned * r))
```

**Revised output**

```text
  A   B 
0.7 0.3 
[1] -0.001
```

Correct alignment gives A the larger allocation and earns 1.1%. Without the reorder, the first weight falls on B and the aggregate loses 0.1%. The names did not enforce a join.

**2.** Suppose the two weights are correctly aligned but their total becomes 1.2. What separate check would expose this change?

Inspect `sum(aligned)` against the intended budget of one. Name alignment can repair the pairing but cannot reduce the portfolio's total weight.

**Repair to the original program, line 3**

```r
aligned <- w[names(r)]
```

Neither weight carries the name C. Use the observed return labels together to select weights in the correct order.

### 2.6  Missing values and is.na()

Pages 52 and 53  ·  [Original program](studies/first/Study16.R)  ·  [Revised program](studies/change/Study16.R)

**1.** Use a missingness test in place of equality.

```r
q <- c(4, NA, 0, 7)
miss <- is.na(q)
print(miss)
print(which(miss))
print(sum(miss))
```

**Revised output**

```text
[1] FALSE  TRUE FALSE FALSE
[1] 2
[1] 1
```

All four comparisons with NA give unknown results. The revised mask identifies position two and produces a count of one. `which` reports true positions and leaves unknown positions out.

**2.** Count known zero quantities without mistaking missing entries for observations. Which position qualifies in the supplied vector?

Use `which(!is.na(q) & q == 0)`. Position three has a reported zero and the unknown second position fails the presence test.

**Repair to the original program, line 2**

```r
miss <- q == NA
```

The interpreter treats separated equals signs as distinct tokens. Join them for the comparison, then examine its unknown result.

### 2.7  NaN, Inf and is.finite()

Pages 54 and 55  ·  [Original program](studies/first/Study17.R)  ·  [Revised program](studies/change/Study17.R)

**1.** Require every kept number to be finite.

```r
v <- c(1, NA_real_, 0 / 0, 1 / 0, -2)
keep <- is.finite(v)
print(keep)
print(v[keep])
print(mean(v[keep]))
```

**Revised output**

```text
[1]  TRUE FALSE FALSE FALSE  TRUE
[1]  1 -2
[1] -0.5
```

The first screen lets positive infinity survive and the average becomes infinite. Once the finite check leaves one and minus two, their mean is minus one half.

**2.** How would `sum(is.na(v))` compare with the number of nonfinite entries in the original five-item vector?

Two entries are missing or undefined, while three are nonfinite. Positive infinity accounts for the difference and survives the original missingness test.

**Repair to the original program, line 2**

```r
keep <- !is.na(v)
```

The missingness function needs the vector alone. Zero is a possible observation and requires no extra argument here.

### 2.8  Elementwise logic with & and |

Pages 56 and 57  ·  [Original program](studies/first/Study18.R)  ·  [Revised program](studies/change/Study18.R)

**1.** Accept either condition by switching to elementwise OR.

```r
p <- c(99, 101, 102, 95)
q <- c(10, 0, 10, 0)
take <- (p >= 100) | (q > 0)
print(take)
print(which(take))
print(sum(take))
```

**Revised output**

```text
[1]  TRUE  TRUE  TRUE FALSE
[1] 1 2 3
[1] 3
```

The third quote meets both conditions. Once either test suffices, the first quote passes on size and the second passes on price. The fourth still fails both.

**2.** Which positions would qualify if the desk also required the price to be below 102 while keeping both original tests?

None survive. The third quote alone meets both original conditions and its price is 102, which fails a strict upper bound.

**Repair to the original program, line 3**

```r
take <- (p >= 100) & (q > 0)
```

Both comparisons produce four answers. Use the elementwise conjunction to test each quote with its own quantity.

### 2.9  Empty vectors and seq_along()

Pages 58 and 59  ·  [Original program](studies/first/Study19.R)  ·  [Revised program](studies/change/Study19.R)

**1.** Generate positions from the vector itself.

```r
p <- numeric(0)
idx <- seq_along(p)
print(idx)
print(length(idx))
print(p[idx])
```

**Revised output**

```text
integer(0)
[1] 0
numeric(0)
```

The expression `1:0` yields one followed by zero. Position one then produces an unknown price and zero contributes no entry. The revised selection stays empty, as a session without observations should.

**2.** Why can `length(p[idx])` differ from `length(idx)` in the original empty example, even before you inspect the missing price?

The two indices are one and zero. One requests an unavailable position, while zero requests nothing, leaving one result from two indices.

**Repair to the original program, line 2**

```r
idx <- 1:length(p)
```

Check the spelling of the function that counts prices before investigating the behavior of an empty vector.

### 2.10  Membership with %in% and match()

Pages 60 and 61  ·  [Original program](studies/first/Study20.R)  ·  [Revised program](studies/change/Study20.R)

**1.** Retrieve positions rather than yes or no answers.

```r
held <- c("B", "A", "C")
feed <- c("A", "B", "A")
out <- match(held, feed)
print(out)
print(typeof(out))
```

**Revised output**

```text
[1]  2  1 NA
[1] "integer"
```

Both tests locate B and A. The position vector reveals that B is second and A first. Since the second A never appears in that lookup, check for duplicate keys before using the match to align records.

**2.** Reverse the membership test to `feed %in% held`. What length and sequence of logical values should it produce?

The result follows the three feed entries. Both instances of A and the single B occur among holdings, so all three positions are true.

**Repair to the original program, line 3**

```r
out <- held %in% feed
```

R distinguishes uppercase and lowercase operator names. Write the membership word in lowercase between the percent signs.

### Chapter 2 review, pages 62 and 63

**1.** Given `p <- c(30, 32, 29, 34)`, construct the adjacent changes using paired subsets rather than `diff`. What sign does the middle change have and which two entries determine it?

Compute `p[-1] - p[-length(p)]`. The first subset begins at 32 and the other ends at 29. Their differences are 2, minus 3 and 5. The middle subtraction compares the third observation of 29 with the second observation of 32.

**2.** Suppose `x <- c(NA, -1, 0, Inf, 2)`. Write a logical mask keeping finite nonnegative numbers. Which positions does `which` return and why would a sign comparison alone be insufficient?

Use `keep <- is.finite(x) & x >= 0`. The expression `which(keep)` gives positions three and five. On its own the sign test would retain positive infinity and leave the missing entry undecided. With the finite check, neither qualifies.

**3.** Weights arrive as `w <- c(Y = 0.8, X = 0.2)` while returns arrive as `r <- c(X = 0.05, Y = -0.01)`. Compare the correct weighted sum with a positional multiplication.

Align with `sum(w[names(r)] * r)` to obtain 0.002, or 0.2%. Multiplication in arrival order produces 0.038, or 3.8%, by assigning the larger weight to X. R multiplies entries by position even when both vectors carry labels.

## Chapter 3

**Lists, data frames and strings**

### 3.1  List indexing with x[i] and x[[i]]

Pages 65 and 66  ·  [Original program](studies/first/Study21.R)  ·  [Revised program](studies/change/Study21.R)

**1.** Remove the enclosing list by using double brackets.

```r
report <- list(
  id = "A",
  prices = c(99, 102, 101)
)
x <- report[["prices"]]
print(typeof(x))
print(length(x))
```

**Revised output**

```text
[1] "double"
[1] 3
```

The same key first gives a one-element list and then a vector of three numbers. Any function that expects the price vector must receive the inner object.

**2.** If a third named component contains the average price, will selecting the existing price field require a new position?

Name-based selection still finds the original vector. Even inserting the new component before prices leaves the field name intact and the lookup unchanged.

**Repair to the original program, line 5**

```r
x <- report["prices"]
```

The report has two components. Select the named price component with single brackets to keep its list wrapper.

### 3.2  Field names with $ and [[key]]

Pages 67 and 68  ·  [Original program](studies/first/Study22.R)  ·  [Revised program](studies/change/Study22.R)

**1.** Ask for the field named by the value of `side`.

```r
quote <- list(bid = 99, ask = 101)
side <- "ask"
chosen <- quote[[side]]
print(chosen)
print(is.null(chosen))
```

**Revised output**

```text
[1] 101
[1] FALSE
```

The list has no component called side, so the first lookup gives NULL. Inside double brackets, `side` evaluates to the string ask and retrieves the current offer of 101.

**2.** What would happen if the list gained a component literally named `side` containing the value 50? Trace both forms of lookup.

The dollar lookup would now retrieve 50. Within double brackets the variable still selects ask, which holds the price of 101.

**Repair to the original program, line 3**

```r
chosen <- quote$side
```

This quote is a one-dimensional list. Resolve the name in `side` as a single subscript.

### 3.3  Field removal with NULL

Pages 69 and 70  ·  [Original program](studies/first/Study23.R)  ·  [Revised program](studies/change/Study23.R)

**1.** Keep the price field and record a missing double.

```r
order <- list(id = 1L, qty = 20, price = 100)
order$price <- NA_real_
print(names(order))
print(length(order))
print(order$price)
```

**Revised output**

```text
[1] "id"    "qty"   "price"
[1] 3
[1] NA
```

Deletion leaves an order with two fields. If the third field stays in place with a missing value, a reader can distinguish an unavailable price from an absent field.

**2.** Would `length(order$price)` distinguish the two treatments of the price field? State the expected lengths and explain their source.

Deletion makes the lookup return NULL with length zero. The retained missing double occupies one position, giving the second lookup length one.

**Repair to the original program, line 2**

```r
order$price <- NULL
```

List positions start at one. Use the field name when removing the stored price from this order.

### 3.4  Data frame subsets and drop = FALSE

Pages 71 and 72  ·  [Original program](studies/first/Study24.R)  ·  [Revised program](studies/change/Study24.R)

**1.** Keep both dimensions when choosing the price column.

```r
d <- data.frame(id = c("A", "B"),
                px = c(99, 101))
x <- d[, "px", drop = FALSE]
print(class(x))
print(dim(x))
print(length(x))
```

**Revised output**

```text
[1] "data.frame"
[1] 2 1
[1] 1
```

By default the single column becomes a vector with two entries. With the table preserved, we get two rows and one column. Its length now counts columns.

**2.** Choose the second row's price from the original table without first storing its price column. What value should R return?

Write `d[2, "px"]`. Row two corresponds to B and the column selection yields its numeric price of 101 as a single value.

**Repair to the original program, line 3**

```r
x <- d[, "px"]
```

The requested price field has an abbreviated name. Check the names given in the table constructor.

### 3.5  Rows with rbind() and columns with cbind()

Pages 73 and 74  ·  [Original program](studies/first/Study25.R)  ·  [Revised program](studies/change/Study25.R)

**1.** Combine the same two tables by columns.

```r
a <- data.frame(id = "A", px = 100)
b <- data.frame(id = "B", px = 102)
z <- cbind(a, b)
print(dim(z))
print(names(z))
```

**Revised output**

```text
[1] 1 4
[1] "id" "px" "id" "px"
```

The tall table stores two observations of two fields. Side-by-side binding gives one row with four columns and repeats the field names, which can make later selections ambiguous.

**2.** After the original row binding, what does `z[2, "id"]` report and which input contributed that field?

The second row comes from the second data frame because the row bind follows argument order. Its identifier is B.

**Repair to the original program, line 3**

```r
z <- rbind(a, b)
```

The second observation needs both identifier and price. Keep the two columns when stacking the data frames.

### 3.6  Factor codes and level order

Pages 75 and 76  ·  [Original program](studies/first/Study26.R)  ·  [Revised program](studies/change/Study26.R)

**1.** Reverse the order of the two allowed labels.

```r
s <- c("sell", "buy", "sell")
f <- factor(s, levels = c("sell", "buy"))
print(as.integer(f))
print(as.character(f))
print(levels(f))
```

**Revised output**

```text
[1] 1 2 1
[1] "sell" "buy"  "sell"
[1] "sell" "buy"
```

The trade directions remain unchanged, but their integer codes switch. Those codes describe label positions, so they cannot stand in for signed quantities without a deliberate mapping.

**2.** What would the original factor constructor report for an extra label `"hold"` if the declared levels remained unchanged?

The new observation would receive a missing code because hold appears outside the allowed levels. Both declared labels remain available for the other observations.

**Repair to the original program, line 2**

```r
f <- factor(s, levels = c("buy", "sell"))
```

Each permitted level needs its own label. Declare both trade directions once, in the intended order.

### 3.7  Unused levels and droplevels()

Pages 77 and 78  ·  [Original program](studies/first/Study27.R)  ·  [Revised program](studies/change/Study27.R)

**1.** Remove unused categories from the subset.

```r
market <- factor(c("A", "B", "A", "C"))
day <- market[1:3]
shown <- droplevels(day)
print(levels(shown))
print(table(shown))
```

**Revised output**

```text
[1] "A" "B"
shown
A B 
2 1
```

Category C vanishes from the table while the counts for A and B stay fixed. Stable report layouts may need the unused level to keep a column visible through quiet sessions.

**2.** Suppose the final C observation also enters the daily subset. Does dropping unused levels still alter the frequency table?

Every declared category now has an observation, so both versions display A twice, B once and C once. No empty level remains.

**Repair to the original program, line 2**

```r
day <- market[1:3]
```

The colon sequence crosses zero and mixes selection with exclusion. End at positive three to keep the first three trades.

### 3.8  Missing data in read.csv()

Pages 79 and 80  ·  [Original program](studies/first/Study28.R)  ·  [Revised program](studies/change/Study28.R)

**1.** Declare the word missing as an absent reading during import.

```r
rows <- c("id,qty", "A,20", "B,missing")
d <- read.csv(text = rows, na.strings = "missing")
print(typeof(d$qty))
print(d$qty)
print(sum(is.na(d$qty)))
```

**Revised output**

```text
[1] "integer"
[1] 20 NA
[1] 1
```

The mixed column first arrives as text. Once R recognizes the marker, it stores the quantity 20 in an integer column with one missing value. That conversion belongs at the point where the file convention is known.

**2.** How many rows should the imported table have, and why does the first comma-separated string fail to contribute an observation?

Two records remain because the reader treats the first string as a header. Its fields supply the column names id and qty.

**Repair to the original program, line 2**

```r
d <- read.csv(text = rows)
```

One extra letter changes the reader's name. Restore the comma-separated file function before checking the vendor's missing token.

### 3.9  String positions in substr() and nchar()

Pages 81 and 82  ·  [Original program](studies/first/Study29.R)  ·  [Revised program](studies/change/Study29.R)

**1.** Take the character two positions before each end.

```r
id <- c("ESZ27", "MESH28")
end <- nchar(id)
month <- substr(id, end - 2, end - 2)
print(month)
print(substr(id, end - 1, end))
```

**Revised output**

```text
[1] "Z" "H"
[1] "27" "28"
```

Position three works for ESZ27 but lands inside the longer root of MESH28. Positions relative to the end give Z and H while keeping both year suffixes intact.

**2.** What does the expression `nchar(id) - 2` return, and why can it serve as a vector of positions?

The code lengths are five and six, producing positions three and four. Each input string receives its own corresponding character index.

**Repair to the original program, line 3**

```r
month <- substr(id, 3, 3)
```

Even one-character slices need an ending position. Use the same value for both ends.

### 3.10  Regex anchors with grepl()

Pages 83 and 84  ·  [Original program](studies/first/Study30.R)  ·  [Revised program](studies/change/Study30.R)

**1.** Require the letters AB at the beginning of each symbol.

```r
symbols <- c("AB", "ABC", "XAB", "BA")
pattern <- "^AB"
ok <- grepl(pattern, symbols)
print(ok)
print(symbols[ok])
```

**Revised output**

```text
[1]  TRUE  TRUE FALSE FALSE
[1] "AB"  "ABC"
```

XAB once matched because AB occurred inside it. The revised test keeps AB and ABC. With a dollar sign at the end the pattern would also exclude ABC by requiring a complete match.

**2.** Suppose `"ab"` joins the symbol vector. Which argument to `grepl` would allow the original uppercase pattern to match that entry?

Add `ignore.case = TRUE` to the call. Lowercase ab then qualifies with the existing matches because the search disregards case differences.

**Repair to the original program, line 3**

```r
ok <- grepl(pattern, symbols)
```

Give the pattern matcher a second argument containing the symbols against which the expression should run.

### Chapter 3 review, pages 85 and 86

**1.** Given `book <- list(name = "X", px = c(9, 12))`, compare `book["px"]` with `book[["px"]]`. Which can enter `mean` as the numeric vector and what does the other selection contain?

Double brackets return the two prices and give a mean of 10.5. Single brackets preserve a list of length one whose element is itself the two-price vector. The distinction comes from the container that survives the selection.

**2.** Each instrument suffix has two digits. Write one expression returning both suffixes from `id <- c("F27", "LONG28")`. Explain why a fixed positive start position fails on these inputs.

Calculate `n <- nchar(id)` and extract `substr(id, n - 1, n)`. The start positions are two and five, so the result contains 27 and 28 as strings. Each contract root has a different length despite sharing a common suffix width.

**3.** Given `f <- factor(c("sell", "buy", "sell"), levels = c("buy", "sell"))`, predict the integer codes. How would you create signed quantities of one unit with buys positive and sells negative?

The codes are 2, 1 and 2 because levels place buy first. Use `ifelse(f == "buy", 1, -1)` to obtain minus one, one and minus one for these two known categories. Its convention follows labels even if the order of the levels changes.

## Chapter 4

**Control flow and functions**

### 4.1  Scalar conditions in if and else

Pages 88 and 89  ·  [Original program](studies/first/Study31.R)  ·  [Revised program](studies/change/Study31.R)

**1.** Change the strict inequality to an inclusive comparison.

```r
q <- 0
if (q >= 0) {
  status <- "long"
} else {
  status <- "flat or short"
}
print(status)
```

**Revised output**

```text
[1] "long"
```

The revision puts a flat account in the long category. Equal-to-zero cases are a useful check on any rule that turns a signed quantity into a status.

**2.** If `q` were a single missing quantity, would the original code place it with short positions? Explain the control flow.

No branch receives a definite decision because comparison with the missing quantity returns NA. Test for absence before evaluating the sign.

**Repair to the original program, line 2**

```r
if (q > 0) {
```

The branch needs one logical decision. Use the comparison on the current holding to obtain that decision.

### 4.2  Vector conditions with ifelse()

Pages 90 and 91  ·  [Original program](studies/first/Study32.R)  ·  [Revised program](studies/change/Study32.R)

**1.** Require a known position as well as a positive quantity.

```r
q <- c(5, 0, NA, -4)
test <- !is.na(q) & q > 0
status <- ifelse(test, "long", "other")
print(test)
print(status)
```

**Revised output**

```text
[1]  TRUE FALSE FALSE FALSE
[1] "long"  "other" "other" "other"
```

The third label changes from missing to other. False combined with unknown by `&` gives false, so the new rule pools unreported positions with known nonpositive ones.

**2.** Why does `typeof(status)` differ from `typeof(test)` when the same four positions pass through both of these objects?

The comparison yields logical entries, whereas both possible labels are strings. Once labels are selected, the status vector has character storage.

**Repair to the original program, line 3**

```r
status <- ifelse(test, "long", "other")
```

The previous statement stored the position comparison in `test`. Pass that object into the vectorized choice.

### 4.3  Short-circuit evaluation with &&

Pages 92 and 93  ·  [Original program](studies/first/Study33.R)  ·  [Revised program](studies/change/Study33.R)

**1.** Supply a vector whose first quantity is positive.

```r
q <- c(12, 0)
enough <- length(q) > 0
ok <- enough && q[[1]] > 0
print(enough)
print(ok)
```

**Revised output**

```text
[1] TRUE
[1] TRUE
```

The empty input returns false without attempting to extract a nonexistent element. On the populated input the first test succeeds and R evaluates the next comparison.

**2.** Suppose the vector contains zero followed by 12. Which condition fails, and does the second quantity influence the result?

The length check passes, but the first value fails the positive comparison. Since the subscript selects position one, the later 12 never enters the test.

**Repair to the original program, line 3**

```r
ok <- enough && q[[1]] > 0
```

The right side would read an element of an empty vector. Choose the conjunction that can skip that lookup.

### 4.4  Accumulation in a for loop

Pages 94 and 95  ·  [Original program](studies/first/Study34.R)  ·  [Revised program](studies/change/Study34.R)

**1.** Count gross movement by adding the absolute size of each cash flow.

```r
cash <- 0
fills <- c(20, 15, -5)
for (x in fills) {
  cash <- cash + abs(x)
}
print(cash)
```

**Revised output**

```text
[1] 40
```

The signed flow of minus five lowers the balance to 30. Gross movement adds five instead and reaches 40. Both totals describe the same three observations.

**2.** If the initial cash balance were 100 rather than zero, which original update statements would change and what would remain?

All three additions keep their existing form. The starting balance passes through each step, leaving 130 after the signed cash flows.

**Repair to the original program, line 4**

```r
  cash <- cash + x
```

The loop variable contains a numeric flow. Quotes turn its name into text and prevent the addition.

### 4.5  Loop control with next and break

Pages 96 and 97  ·  [Original program](studies/first/Study35.R)  ·  [Revised program](studies/change/Study35.R)

**1.** End the scan at the first unacceptable price.

```r
p <- c(100, 0, 101, 102)
used <- 0
for (x in p) {
  if (x <= 0) break
  used <- used + 1
}
print(used)
```

**Revised output**

```text
[1] 1
```

After skipping zero, the first scan counts three prices. The revised scan stops at zero and ignores both later observations, as a reader might need to do after a corrupt record.

**2.** Replace the invalid zero by minus one. Would the original loop count that entry or treat it like the former zero?

The comparison rejects every value at or below zero. Minus one is skipped and the same three positive prices enter the count.

**Repair to the original program, line 4**

```r
  if (x <= 0) next
```

Give the branch a known logical answer by comparing the current price with zero before skipping a pass.

### 4.6  Boundary conditions in while

Pages 98 and 99  ·  [Original program](studies/first/Study36.R)  ·  [Revised program](studies/change/Study36.R)

**1.** Require the balance to exceed a full slice before entering.

```r
remaining <- 30
slice <- 10
count <- 0
while (remaining > slice) {
  remaining <- remaining - slice
  count <- count + 1
}
print(c(count, remaining))
```

**Revised output**

```text
[1]  2 10
```

The inclusive test permits the final ten-share slice. Strict comparison leaves ten shares outstanding after two passes because equality now ends the loop.

**2.** If you start with 32 shares and the original slice size, what quantities remain after each pass through the loop?

Three passes reduce the holding to 22, then 12 and finally two. The next comparison fails because two cannot fill a ten-share slice.

**Repair to the original program, line 4**

```r
while (remaining >= slice) {
```

Test the remaining quantity against the slice size. Comparison with a missing boundary cannot decide whether to continue.

### 4.7  Default and named arguments

Pages 100 and 101  ·  [Original program](studies/first/Study37.R)  ·  [Revised program](studies/change/Study37.R)

**1.** Raise the default charge to three while keeping both calls unchanged.

```r
bill <- function(px, q, fee = 3) {
  px * q + fee
}
a <- bill(10, 4)
b <- bill(q = 4, px = 10, fee = 0)
print(c(a, b))
```

**Revised output**

```text
[1] 43 40
```

The positional call takes the new default and rises to 43. With a zero fee specified by name, the other call still returns 40.

**2.** With the original function, how can the caller provide a zero charge with positional arguments alone and still get 40?

Call `bill(10, 4, 0)`. Positional matching binds ten to price, four to quantity and zero to the fee, overriding its default.

**Repair to the original program, line 5**

```r
b <- bill(q = 4, px = 10, fee = 0)
```

Named arguments must match the declared parameters. The quantity parameter in the billing function is abbreviated to one letter.

### 4.8  Early exits with return()

Pages 102 and 103  ·  [Original program](studies/first/Study38.R)  ·  [Revised program](studies/change/Study38.R)

**1.** Use zero as the result for an empty order.

```r
unit_cost <- function(cash, qty) {
  if (qty == 0) return(0)
  cash / qty
}
print(unit_cost(0, 0))
print(unit_cost(210, 2))
```

**Revised output**

```text
[1] 0
[1] 105
```

The positive quantity still gives 105 per unit. By contrast, the empty order now enters any later average at zero, lowering a mean that would have skipped an unknown price.

**2.** What does the original unit cost function return for a negative quantity of minus two against positive cash of 210?

The guard checks equality with zero alone. Minus two reaches the division and yields minus 105, so rejecting negative sizes needs another condition.

**Repair to the original program, line 3**

```r
  cash / qty
```

Divide by the quantity supplied to the function. Quotes around the parameter name would produce characters.

### 4.9  Argument forwarding through ...

Pages 104 and 105  ·  [Original program](studies/first/Study39.R)  ·  [Revised program](studies/change/Study39.R)

**1.** Tell the underlying mean to omit missing entries.

```r
summary_px <- function(x, ...) {
  mean(x, ...)
}
p <- c(100, NA, 102)
out <- summary_px(p, na.rm = TRUE)
print(out)
```

**Revised output**

```text
[1] 101
```

The first call inherits the usual missing result from `mean`. Once the wrapper forwards the extra argument, the mean of the two observed prices comes to 101.

**2.** With prices `c(2, 4, 100)`, how could the wrapper use the middle observation alone through an additional argument?

Call `summary_px(c(2, 4, 100), trim = 0.34)`. The mean removes one observation at each end, leaving the central price of four.

**Repair to the original program, line 2**

```r
  mean(x, ...)
```

The wrapper receives its price vector as `x`. Forward that parameter beside the optional arguments.

### 4.10  Errors from stop() and tryCatch()

Pages 106 and 107  ·  [Original program](studies/first/Study40.R)  ·  [Revised program](studies/change/Study40.R)

**1.** Pass a valid price and leave the handler intact.

```r
read_px <- function(p) {
  if (p <= 0) stop("invalid price")
  p
}
out <- tryCatch(
  read_px(102),
  error = function(e) conditionMessage(e)
)
print(out)
```

**Revised output**

```text
[1] 102
```

Invalid prices produce a text message while valid ones yield a number. If the results must form a numeric column, keep a separate error log and return a typed missing value.

**2.** If the handler returns `NA_real_` instead of the condition message for the original invalid price, what does the caller gain and lose?

Its output can fit a numeric price vector, but the returned value no longer explains the failure. Preserve the message in a separate log.

**Repair to the original program, line 7**

```r
  error = function(e) conditionMessage(e)
```

Match the handler name to the error condition class. Its plural spelling would leave the original failure unhandled.

### Chapter 4 review, pages 108 and 109

**1.** The loop reads prices `c(5, 0, 7, 9)`. It tests `if (p == 0) next` before adding each price into a total starting at zero. What changes if the statement ends in `break`?

The skip rule omits the zero and proceeds through seven and nine, giving 21. When the rule ends the loop instead, the running total stays at five because neither later entry has been visited. The zero itself contributes nothing in either case.

**2.** Write a function named `price_per_share` with arguments `cash` and `qty` that returns a numeric missing value for a known zero quantity. What should the expression produce for cash 255 and quantity five?

Use `price_per_share <- function(cash, qty) { if (qty == 0) return(NA_real_)` followed on the next line by `cash / qty }`. With five shares the call returns 51. Zero shares trigger the early return before any division occurs.

**3.** The object `z <- numeric(0)` contains no prices. Which test should precede `z[[1]] > 0`, and which operator lets the combined expression return false without attempting to extract a price?

Use `length(z) > 0 && z[[1]] > 0`. The length test gives a single false answer and the conjunction skips its right operand. By contrast, the elementwise operator would still attempt the lookup, which fails because no first price exists.

## Chapter 5

**Groups, joins and matrices**

### 5.1  Multiple sort keys in order()

Pages 111 and 112  ·  [Original program](studies/first/Study41.R)  ·  [Revised program](studies/change/Study41.R)

**1.** Rank the lower scores first while retaining alphabetical ties.

```r
d <- data.frame(id = c("C", "A", "B"),
                score = c(4, 4, 1))
i <- order(d$score, d$id)
print(i)
print(d$id[i])
```

**Revised output**

```text
[1] 3 2 1
[1] "B" "A" "C"
```

B moves to the top with a score of one. Instrument A stays ahead of C because the second sorting field still runs in the same direction.

**2.** What values does `d$score[i]` display in the original order, and would evaluating it rearrange the data frame itself?

The selection reads four, four and one. Since the result was never assigned back to the data frame, its row positions remain unchanged.

**Repair to the original program, line 3**

```r
i <- order(-d$score, d$id)
```

The secondary sorting field must exist in the table. Use the identifier column to break ties in score.

### 5.2  Tie resolution with rank()

Pages 113 and 114  ·  [Original program](studies/first/Study42.R)  ·  [Revised program](studies/change/Study42.R)

**1.** Give tied observations the smallest position they occupy.

```r
scores <- c(5, 2, 5, 1)
places <- rank(-scores, ties.method = "min")
print(scores)
print(places)
print(which(places == 1))
```

**Revised output**

```text
[1] 5 2 5 1
[1] 1 3 1 4
[1] 1 3
```

Both leaders initially receive 1.5, the average of places one and two. With the minimum rule each receives rank one, so the screen picks both.

**2.** Which ranks would the two tied leaders receive with `ties.method = "first"` if you kept the original score order?

The first occurrence of five gets rank one and the third observation receives rank two. Their arrival order now resolves the tie.

**Repair to the original program, line 2**

```r
places <- rank(-scores, ties.method = "average")
```

Choose an accepted tie convention. The mean of the occupied positions is requested with the word average.

### 5.3  Inner and left joins with merge()

Pages 115 and 116  ·  [Original program](studies/first/Study43.R)  ·  [Revised program](studies/change/Study43.R)

**1.** Keep every holding in the merged table.

```r
w <- data.frame(id = c("A", "B"), q = c(2, 3))
p <- data.frame(id = c("A", "C"), px = c(10, 5))
d <- merge(w, p, by = "id", all.x = TRUE)
print(d$id)
print(d$q * d$px)
print(nrow(d))
```

**Revised output**

```text
[1] "A" "B"
[1] 20 NA
[1] 2
```

B now appears with a missing valuation because it lacks a price. The unmatched quote for C still has no holding on the preserved side.

**2.** If the price source gains a second observation for A at 12, what is the original inner join's total valuation?

Two rows now match A's holding of two. Their amounts are 20 and 24, giving 44 because the holding was counted twice.

**Repair to the original program, line 3**

```r
d <- merge(w, p, by = "id", all.x = FALSE)
```

Check the key names in both data frames. They share the identifier field named `id`.

### 5.4  Group summaries with split() and vapply()

Pages 117 and 118  ·  [Original program](studies/first/Study44.R)  ·  [Revised program](studies/change/Study44.R)

**1.** Assign the third observation to B.

```r
r <- c(0.01, 0.02, -0.01, 0)
desk <- c("A", "B", "B", "B")
by_desk <- split(r, desk)
print(lengths(by_desk))
print(vapply(by_desk, sum, numeric(1)))
```

**Revised output**

```text
A B 
1 3 
   A    B 
0.01 0.01
```

The negative return moves from A to B. Both sums now equal one percent even though one group contains a single observation and the other holds three.

**2.** How could you recover the original observation positions for each desk without rearranging the source return vector?

Apply `split(seq_along(r), desk)`. Desk A receives positions one and three while B receives two and four, preserving the original row references.

**Repair to the original program, line 3**

```r
by_desk <- split(r, desk)
```

The grouping labels belong to the desk vector created just above the split operation.

### 5.5  Group transformations with ave()

Pages 119 and 120  ·  [Original program](studies/first/Study45.R)  ·  [Revised program](studies/change/Study45.R)

**1.** Measure each observation above its own group minimum.

```r
x <- c(1, 3, 5, 9)
g <- c("A", "B", "A", "B")
center <- ave(x, g, FUN = min)
print(center)
print(x - center)
```

**Revised output**

```text
[1] 1 3 1 3
[1] 0 0 4 6
```

The first residuals balance around zero within each group. Once the minimum is the benchmark, the lowest observations become zeros and the other two report their group ranges.

**2.** Compute the sum of residuals from the original within-group means. Would shifting every observation up by one change those residuals?

Both groups have residuals summing to zero. Each group mean rises by the same unit as every observation, so the residuals remain unchanged.

**Repair to the original program, line 3**

```r
center <- ave(x, g, FUN = mean)
```

Pass the existing mean function as an object. Leave off the call parentheses so the routine can supply each group.

### 5.6  Counts with table() and prop.table()

Pages 121 and 122  ·  [Original program](studies/first/Study46.R)  ·  [Revised program](studies/change/Study46.R)

**1.** Normalize each fill outcome across sides.

```r
side <- c("B", "B", "B", "S")
fill <- c("Y", "Y", "N", "Y")
n <- table(side, fill)
p <- prop.table(n, margin = 2)
print(round(p, 3))
```

**Revised output**

```text
    fill
side     N     Y
   B 1.000 0.667
   S 0.000 0.333
```

Two of the three buy orders fill. Among all failures the buy side accounts for every case. The counts stay fixed while the denominators change from side totals to outcome totals.

**2.** What share of all recorded orders corresponds to a successful buy, regardless of either row or column totals?

Two successful buys occur across four orders. Without a margin, `prop.table(n)` divides all counts by four, putting one half in that cell.

**Repair to the original program, line 4**

```r
p <- prop.table(n, margin = 1)
```

This cross-tabulation has two dimensions. Use the first margin when normalizing inside each side.

### 5.7  Matrix layout and the byrow argument

Pages 123 and 124  ·  [Original program](studies/first/Study47.R)  ·  [Revised program](studies/change/Study47.R)

**1.** Read the feed as one complete row followed by the next.

```r
raw <- c(10, 20, 30, 40, 50, 60)
m <- matrix(raw, nrow = 2, byrow = TRUE)
print(m)
print(rowSums(m))
```

**Revised output**

```text
     [,1] [,2] [,3]
[1,]   10   20   30
[2,]   40   50   60
[1]  60 150
```

The first row originally held 10, 30 and 50. It now receives 10, 20 and 30. Feed layout errors can therefore change row totals even while preserving the sum across the matrix.

**2.** If the original matrix instead had three rows, how many columns would result and which values would occupy the first column?

Six observations fill two columns of three rows. Column-first construction places 10, 20 and 30 in the first column before moving on.

**Repair to the original program, line 2**

```r
m <- matrix(raw, nrow = 2, byrow = FALSE)
```

Row counts describe dimensions and must be nonnegative. Negation here cannot reverse the order of the input.

### 5.8  Matrix indexing by coordinate pairs

Pages 125 and 126  ·  [Original program](studies/first/Study48.R)  ·  [Revised program](studies/change/Study48.R)

**1.** Select the requested rows and columns as separate sets.

```r
x <- matrix(11:19, nrow = 3)
ij <- rbind(c(1, 2), c(3, 1))
out <- x[ij[, 1], ij[, 2]]
print(out)
print(length(out))
```

**Revised output**

```text
     [,1] [,2]
[1,]   14   11
[2,]   16   13
[1] 4
```

Two coordinate pairs returned two numbers. The separate sets now describe a rectangle of four cells, including the two combinations never requested as pairs.

**2.** Interchange the two entries of each original coordinate pair. Which numbers does the new pair of cell lookups recover?

Coordinates two-one and one-three identify 12 and 17. R filled the source by columns, with three consecutive numbers in each column.

**Repair to the original program, line 2**

```r
ij <- rbind(c(1, 2), c(3, 1))
```

Read the first coordinate as a row and the second as a column. This matrix has three columns.

### 5.9  Margins in apply()

Pages 127 and 128  ·  [Original program](studies/first/Study49.R)  ·  [Revised program](studies/change/Study49.R)

**1.** Find each instrument's highest reading across dates.

```r
x <- cbind(A = c(3, 5, 1),
           B = c(8, 2, 7))
out <- apply(x, 2, max)
print(out)
print(length(out))
```

**Revised output**

```text
A B 
5 8 
[1] 2
```

Each of the three dates originally supplied a maximum. Across dates, the two instrument maxima are five for A and eight for B.

**2.** With the same original margin, how would substituting `min` for `max` alter the three reported numbers?

Each row now contributes its smaller price, giving three, two and one. This change of summary function leaves the date count intact.

**Repair to the original program, line 3**

```r
out <- apply(x, 1, max)
```

Dates occupy rows and instruments occupy columns. Choose a margin from those two available dimensions.

### 5.10  Matrix multiplication with %*%

Pages 129 and 130  ·  [Original program](studies/first/Study50.R)  ·  [Revised program](studies/change/Study50.R)

**1.** Multiply matching entries instead of forming a matrix product.

```r
x <- matrix(c(1, 2, 3, 4), nrow = 2)
w <- diag(c(2, 3))
out <- x * w
print(out)
print(sum(out))
```

**Revised output**

```text
     [,1] [,2]
[1,]    2    0
[2,]    0   12
[1] 14
```

Right multiplication by a diagonal matrix scales each whole column by its diagonal weight. Cellwise multiplication zeros both off-diagonal entries, losing exposure even though the dimensions still agree.

**2.** Replace both diagonal entries by one. What output matrix would the original multiplication return, and what is its sum?

Right multiplication by the identity preserves the input matrix. Its four elements remain one, two, three and four, with total ten.

**Repair to the original program, line 3**

```r
out <- x %*% w
```

Two-column inputs need a right operand with a matching first dimension. Use the specified diagonal weight matrix.

### Chapter 5 review, pages 131 and 132

**1.** Assets A and C both scored eight and B scored ten. The vectors are `id <- c("C","B","A")` and `s <- c(8,10,8)`. Write a descending ranking with alphabetical ties and predict the positions.

Use `order(-s, id)` to obtain positions 2, 3 and 1. The ten leads. Of the two tied eights, A precedes C. Use those positions to retrieve B, A and C while preserving the original input vectors.

**2.** The call `matrix(1:6, nrow = 2)` creates a small data panel. Predict its first row and the output of `apply` with margin two and `max`. How does row-first construction affect those maxima?

By default the first row holds 1, 3 and 5. The expression `apply(m, 2, max)` on that matrix returns 2, 4 and 6. With `byrow = TRUE` the second row holds 4, 5 and 6, which become the column maxima.

**3.** There are three holdings with unique keys A, B and C. Prices contain A twice and B once. How many records result from `merge` on the key with `all.x = TRUE` preserving holdings?

The result contains four rows. Both quotes for A have partners in the holdings table, B matches once and C remains with a missing price. Check for duplicate price identifiers before treating the output as one valuation per holding.

## Chapter 6

**Dates, time and summary statistics**

### 6.1  Date formats in as.Date()

Pages 134 and 135  ·  [Original program](studies/first/Study51.R)  ·  [Revised program](studies/change/Study51.R)

**1.** Read the month before the day.

```r
stamp <- c("03/04/2027", "05/04/2027")
day <- as.Date(stamp, format = "%m/%d/%Y")
print(day)
print(as.numeric(diff(day)))
```

**Revised output**

```text
[1] "2027-03-04" "2027-05-04"
[1] 61
```

Both strings pass either convention. The observations are two days apart in April with day first, but span March to May with month first. Successful conversion offers no guarantee that the vendor convention was right.

**2.** Could adding a date beginning with `"27/"` expose the wrong month-first reading in a way the original examples cannot?

Yes. Twenty-seven can identify a day but cannot identify a month. The month-first conversion would produce a missing date for that record.

**Repair to the original program, line 2**

```r
day <- as.Date(stamp, format = "%d/%m/%Y")
```

Check the case and spelling of the date conversion function before testing alternative interpretations of the day and month.

### 6.2  Calendar sequences with seq.Date()

Pages 136 and 137  ·  [Original program](studies/first/Study52.R)  ·  [Revised program](studies/change/Study52.R)

**1.** Advance thirty days at each step.

```r
start <- as.Date("2028-01-01")
dates <- seq(start, by = "30 days", length.out = 4)
print(dates)
print(as.integer(diff(dates)))
```

**Revised output**

```text
[1] "2028-01-01" "2028-01-31" "2028-03-01" "2028-03-31"
[1] 30 30 30
```

The first schedule preserves the start of each month, including the leap year's February. With thirty days between successive observations, the revised grid visits January twice.

**2.** Which date would `start + 60` produce in the supplied leap year, and why is the February length relevant?

January contributes 31 days and February contributes 29. Sixty days from January 1 therefore take us to March 1 in 2028.

**Repair to the original program, line 2**

```r
dates <- seq(start, by = "month", length.out = 4)
```

The sequence generator recognizes calendar units. Choose a monthly step for these reporting dates.

### 6.3  Time zones in as.POSIXct() and format()

Pages 138 and 139  ·  [Original program](studies/first/Study53.R)  ·  [Revised program](studies/change/Study53.R)

**1.** Display both instants in New York while retaining UTC at import.

```r
stamp <- c("2027-01-04 15:00:00",
           "2027-07-05 15:00:00")
t <- as.POSIXct(stamp, tz = "UTC")
view <- format(t, "%H:%M", tz = "America/New_York")
print(view)
print(as.numeric(t))
```

**Revised output**

```text
[1] "10:00" "11:00"
[1] 1799074800 1814799600
```

The local clock reads 10:00 in January and 11:00 in July because the offset changes. Both numeric timestamps stay fixed because the display changed while the instants remained intact.

**2.** If the two formatted UTC clock labels agree, does the full numeric timestamp comparison `t[1] == t[2]` also return true?

It returns false because the instants fall on different dates. The hours and minutes alone omit the calendar information from the display.

**Repair to the original program, line 3**

```r
t <- as.POSIXct(stamp, tz = "UTC")
```

Pass the vector holding the two UTC strings into the timestamp parser. Its declared name is `stamp`.

### 6.4  Time units in difftime()

Pages 140 and 141  ·  [Original program](studies/first/Study54.R)  ·  [Revised program](studies/change/Study54.R)

**1.** Report the interval in minutes.

```r
s <- "2027-01-04 09:30:00"
a <- as.POSIXct(s, tz = "UTC")
b <- a + 90
gap <- difftime(b, a, units = "mins")
print(as.numeric(gap))
print(units(gap))
```

**Revised output**

```text
[1] 1.5
[1] "mins"
```

With the elapsed time expressed in minutes, the same 90 seconds read as 1.5. Keep the unit beside the figure so the next calculation can interpret it.

**2.** What happens to the duration if you reverse the argument order in the original seconds calculation?

The difference becomes minus 90 seconds because the earlier instant now appears first. No timestamps or units need to change.

**Repair to the original program, line 4**

```r
gap <- difftime(b, a, units = "secs")
```

The time difference function expects an accepted unit name. Use seconds for the initial latency measurement.

### 6.5  Lagged differences with diff()

Pages 142 and 143  ·  [Original program](studies/first/Study55.R)  ·  [Revised program](studies/change/Study55.R)

**1.** Use a two-observation separation.

```r
p <- c(100, 103, 101, 105, 107)
move <- diff(p, lag = 2)
print(move)
print(length(move))
print(sum(move))
```

**Revised output**

```text
[1] 1 2 6
[1] 3
[1] 9
```

The revised differences overlap and sum to nine rather than the endpoint change of seven. Consecutive one-step moves telescope, while overlapping two-step moves count some changes twice.

**2.** With the same five prices, how does `diff(p, differences = 2)` differ from the change over a two-observation separation?

Second differences compare successive one-step moves. The original moves of three, minus two, four and two yield minus five, six and minus two.

**Repair to the original program, line 2**

```r
move <- diff(p, lag = 1)
```

Differences must reach back at least one observation. Set a positive separation before counting the resulting changes.

### 6.6  Log differences and expm1()

Pages 144 and 145  ·  [Original program](studies/first/Study56.R)  ·  [Revised program](studies/change/Study56.R)

**1.** Use the average log change as the input to the conversion.

```r
p <- c(100, 120, 90)
step <- diff(log(p))
total <- mean(step)
simple <- expm1(total)
print(round(total, 5))
print(round(simple, 5))
```

**Revised output**

```text
[1] -0.05268
[1] -0.05132
```

Summed log changes describe the full decline from 100 to 90. After conversion, their mean gives the constant growth rate per step that would reach the same ending price.

**2.** If the intermediate price rises from 120 to 150 while both endpoints stay fixed, which original calculated total changes?

Neither total changes. The additional log gain before the middle observation cancels the larger decline that follows, leaving the endpoint ratio unchanged.

**Repair to the original program, line 2**

```r
step <- diff(log(p))
```

Apply the logarithm to the numeric prices. The quoted name is a one-character string.

### 6.7  Cumulative paths in cumprod() and cummax()

Pages 146 and 147  ·  [Original program](studies/first/Study57.R)  ·  [Revised program](studies/change/Study57.R)

**1.** Start the series after the first return has already occurred.

```r
r <- c(-0.2, 0.1, 0.05)
wealth <- cumprod(1 + r)
peak <- cummax(wealth)
dd <- wealth / peak - 1
print(round(wealth, 3))
print(round(min(dd), 3))
```

**Revised output**

```text
[1] 0.800 0.880 0.924
[1] 0
```

The account originally lost 20% from its opening value. Its omission turns the first loss into the initial peak of a rising series, making the largest observed decline appear to be zero.

**2.** After the first loss of 20%, what gain on the remaining wealth restores the original peak in a single step?

The balance stands at 0.8. Full recovery requires a gain of 0.2 on that reduced base, which amounts to 25%.

**Repair to the original program, line 2**

```r
wealth <- cumprod(c(1, 1 + r))
```

Refer to the defined return vector when constructing gross changes. Preserve the leading one for starting wealth.

### 6.8  Variance with var() and mean()

Pages 148 and 149  ·  [Original program](studies/first/Study58.R)  ·  [Revised program](studies/change/Study58.R)

**1.** Use the mean of squared deviations for this finite population.

```r
x <- c(-2, 0, 2)
centered <- x - mean(x)
v <- mean(centered^2)
print(v)
print(sqrt(v))
```

**Revised output**

```text
[1] 2.666667
[1] 1.632993
```

The same sum of squares is divided by two in the first calculation and three in the second. Its square root returns to the units of the original observations. The choice of divisor reflects the quantity being estimated.

**2.** What happens to the original sample variance and standard deviation when you add 100 to all three inputs?

The mean also rises by 100. All deviations stay fixed, leaving the sample variance at four and the standard deviation at two.

**Repair to the original program, line 3**

```r
v <- var(x)
```

The observations were assigned to the shorter name `x`. Use that same sample in both variance calculations.

### 6.9  Missing data policies in cov()

Pages 150 and 151  ·  [Original program](studies/first/Study59.R)  ·  [Revised program](studies/change/Study59.R)

**1.** Allow each pair to use its own available overlap.

```r
x <- cbind(A = c(1, 2, 3, 4),
           B = c(2, NA, 6, 8),
           C = c(2, 6, NA, 4))
s <- cov(x, use = "pairwise.complete.obs")
print(round(s, 2))
```

**Revised output**

```text
     A    B C
A 1.67 4.67 1
B 4.67 9.33 6
C 1.00 6.00 4
```

The first matrix uses rows one and four throughout. Pairwise treatment admits different histories into different cells. Matrices assembled this way can fail to be positive semidefinite, which matters for portfolio risk.

**2.** Which row must be repaired to restore a third complete observation if you can fill the gap in B alone?

Row two lacks B but contains A and C. Once B arrives, row two becomes complete while row three still lacks C.

**Repair to the original program, line 4**

```r
s <- cov(x, use = "complete.obs")
```

Choose a recognized covariance policy. Complete observations across all columns give the initial common sample.

### 6.10  Quadratic forms with t() and drop()

Pages 152 and 153  ·  [Original program](studies/first/Study60.R)  ·  [Revised program](studies/change/Study60.R)

**1.** Reverse the second exposure without changing the absolute sizes.

```r
s <- matrix(c(4, 1, 1, 9), nrow = 2)
w <- c(0.5, -0.5)
v <- drop(t(w) %*% s %*% w)
print(v)
print(round(sqrt(v), 4))
```

**Revised output**

```text
[1] 2.75
[1] 1.6583
```

Squared exposures keep both individual variance terms fixed. Since the weights now have opposite signs, positive covariance brings portfolio variance down from 3.75 to 2.75.

**2.** How much of the original variance comes from cross terms, and which two matrix entries contribute that amount?

Both off-diagonal entries equal one. Each receives the product of two half weights, so together they contribute half a squared unit.

**Repair to the original program, line 3**

```r
v <- drop(t(w) %*% s %*% w)
```

The middle operand must fit both weight vectors. Supply the two-by-two covariance matrix to the quadratic form.

### Chapter 6 review, pages 154 and 155

**1.** Wealth starts at 100. Returns are minus 10% and then plus 10%. Calculate the final wealth and worst drawdown, and give the R expression that preserves the opening balance in the path.

Write `w <- 100 * cumprod(c(1, 0.9, 1.1))`. The path is 100, 90 and 99. Compute `min(w / cummax(w) - 1)` to obtain minus 10%. The recovery earns nine on the reduced balance, leaving one unit unrecovered.

**2.** The session opens at `09:30:00` and the next observation arrives at `09:32:15` on the same UTC date. Given timestamps `a` and `b` in that order, compute the gap in seconds and minutes.

Request `difftime(b, a, units = "secs")` for 135 seconds. The same call with `units = "mins"` gives 2.25 minutes. Put the later instant first to obtain positive elapsed time. Keep that unit with the result throughout the report.

**3.** Suppose returns have sample covariance matrix `matrix(c(4,0,0,9), 2)` in squared percentage points. Weights are `c(0.5, 0.5)`. Compute portfolio variance and decide what changes when the second weight becomes negative.

The two diagonal contributions give one plus 2.25, so variance is 3.25 squared percentage points. Both signs of the second weight give the same square. Since the covariance terms are zero, neither off-diagonal entry carries the sign change into the result.

## Chapter 7

**Simulation and model formulas**

### 7.1  Normal tail probabilities with pnorm()

Pages 157 and 158  ·  [Original program](studies/first/Study61.R)  ·  [Revised program](studies/change/Study61.R)

**1.** Ask for the mass above the threshold.

```r
cut <- -0.02
p <- pnorm(cut, mean = 0, sd = 0.01,
           lower.tail = FALSE)
print(round(p, 6))
print(round(1 - p, 6))
```

**Revised output**

```text
[1] 0.97725
[1] 0.02275
```

The two probabilities exchange places. Given this normal model, the chance of losing more than two percent is about 2.275%, leaving most outcomes above the cutoff.

**2.** If the threshold moves to zero while the model mean remains zero, what pair of probabilities should the original program print?

Both tails carry one half because the normal distribution is symmetric around its mean. Zero marks that center in both calculations.

**Repair to the original program, line 3**

```r
           lower.tail = TRUE)
```

Specify which tail with the full parameter name. The normal distribution function expects the lower-tail flag.

### 7.2  Inverse probabilities with qnorm()

Pages 159 and 160  ·  [Original program](studies/first/Study62.R)  ·  [Revised program](studies/change/Study62.R)

**1.** Double the model standard deviation while keeping the probability fixed.

```r
prob <- 0.05
sigma <- 0.04
cut <- qnorm(prob, sd = sigma)
check <- pnorm(cut, sd = sigma)
print(round(cut, 5))
print(check)
```

**Revised output**

```text
[1] -0.06579
[1] 0.05
```

The lower threshold moves twice as far below zero. Its cumulative probability stays at five percent because the increase in scale affects the calculation and its inverse together.

**2.** Keep the original scale and choose a cumulative probability of one half. Which cutoff would the inverse call return?

The normal model defaults to a mean of zero. Its median coincides with that point, so the returned cutoff is zero.

**Repair to the original program, line 3**

```r
cut <- qnorm(prob, sd = sigma)
```

The probability has a shorter name in this program. Use that binding as the quantile function's first input.

### 7.3  Random draws with set.seed() and rnorm()

Pages 161 and 162  ·  [Original program](studies/first/Study63.R)  ·  [Revised program](studies/change/Study63.R)

**1.** Reset the seed immediately before the second draw.

```r
set.seed(12)
x <- rnorm(4)
set.seed(12)
y <- rnorm(4)
print(round(x, 3))
print(round(y, 3))
print(identical(x, y))
```

**Revised output**

```text
[1] -1.481  1.577 -0.957 -0.920
[1] -1.481  1.577 -0.957 -0.920
[1] TRUE
```

The generator replays the first four values. Set the seed at the start to reproduce a study. Reset it before each iteration and the simulations become copies.

**2.** Without another seed reset, could one eight-value normal draw reproduce the two successive original blocks of four?

Yes, with the same initial generator state and parameters. The first four values fill the first block and the remaining four continue its sequence.

**Repair to the original program, line 2**

```r
x <- rnorm(4)
```

Sample sizes count draws. Negative arguments cannot request four normal observations.

### 7.4  Replacement in sample.int()

Pages 163 and 164  ·  [Original program](studies/first/Study64.R)  ·  [Revised program](studies/change/Study64.R)

**1.** Leave every observation available after each draw.

```r
set.seed(3)
r <- c(-2, 1, 3, 5, 7, 9)
i <- sample.int(length(r), replace = TRUE)
print(i)
print(length(unique(i)))
print(mean(r[i]))
```

**Revised output**

```text
[1] 5 2 4 4 2 3
[1] 4
[1] 3.666667
```

Without replacement the sample uses every position and preserves the original mean. Repeated positions give some observations more weight and leave others absent in the replacement draw shown here.

**2.** If the population had two different positions carrying the same return, would unique sampled positions guarantee distinct return values?

No. Each position can appear once while its value occurs elsewhere too. The index count checks the sampling rule rather than numerical diversity.

**Repair to the original program, line 3**

```r
i <- sample.int(length(r), replace = FALSE)
```

Six available positions cannot fill nine distinct slots. Omit the enlarged size to draw one permutation.

### 7.5  Quantile definitions in quantile()

Pages 165 and 166  ·  [Original program](studies/first/Study65.R)  ·  [Revised program](studies/change/Study65.R)

**1.** Use the inverse of the empirical distribution by selecting type one.

```r
loss <- c(1, 2, 4, 10)
p <- c(0.5, 0.75)
q <- quantile(loss, probs = p, type = 1)
print(q)
print(q[2] - q[1])
```

**Revised output**

```text
50% 75% 
  2   4 
75% 
  2
```

The interpolated median of three becomes the second observation, two. Meanwhile the upper quartile shifts from 5.5 to four. Even a short loss report should specify which sample quantile rule it uses.

**2.** How would including probabilities zero and one extend the original quantile output for this four-observation loss sample?

The added endpoints recover the sample minimum of one and maximum of ten. Both lie at observed extremes without any interpolation.

**Repair to the original program, line 3**

```r
q <- quantile(loss, probs = p, type = 7)
```

The sample quantile function supports nine conventions. Restore the selected interpolation rule before comparing the two quartiles.

### 7.6  Bootstrap samples with replicate()

Pages 167 and 168  ·  [Original program](studies/first/Study66.R)  ·  [Revised program](studies/change/Study66.R)

**1.** Compute each resample's median with the same random draws.

```r
set.seed(11)
x <- c(1, 2, 3, 4, 22)
b <- replicate(1000, {
  y <- sample(x, replace = TRUE)
  median(y)
})
print(round(mean(b), 2))
print(round(sd(b), 2))
```

**Revised output**

```text
[1] 3.98
[1] 4.6
```

The extreme value has an immediate effect on each mean that includes it. Each resample's median reaches 22 when that observation occupies at least three positions, so its distribution responds to a different count.

**2.** What would a bootstrap draw containing five copies of the extreme observation contribute to the original vector of simulated means?

That draw produces a mean of 22. Replacement permits repeated selection of the same original position even when the source includes one extreme.

**Repair to the original program, line 5**

```r
  mean(y)
```

The bootstrap block names its current sample `y`. Calculate the statistic on that local draw.

### 7.7  Intercepts in lm() formulas

Pages 169 and 170  ·  [Original program](studies/first/Study67.R)  ·  [Revised program](studies/change/Study67.R)

**1.** Force the fitted value at zero to be zero.

```r
x <- c(0, 1, 2, 3)
y <- c(2, 4, 5, 7)
fit <- lm(y ~ x - 1)
print(round(coef(fit), 3))
print(round(sum(residuals(fit)), 3))
```

**Revised output**

```text
  x 
2.5 
[1] 3
```

With an intercept the residuals sum to zero up to rounding. Once the line passes through the origin, the slope must absorb part of the positive baseline and that residual identity need no longer hold.

**2.** Given the intercept and slope in the original fit, what response does the line imply when the predictor equals two?

Substitute two into the fitted line. The intercept of 2.1 plus twice the slope of 1.6 gives a fitted response of 5.3.

**Repair to the original program, line 3**

```r
fit <- lm(y ~ x)
```

The predictor supplied for this regression is `x`. Change the formula to refer to the observed series.

### 7.8  Interaction terms in model.matrix()

Pages 171 and 172  ·  [Original program](studies/first/Study68.R)  ·  [Revised program](studies/change/Study68.R)

**1.** Replace the plus between the terms with a star.

```r
d <- data.frame(
  x = c(1, 2, 3, 4),
  stress = c(0, 1, 0, 1)
)
m <- model.matrix(~ x * stress, data = d)
print(colnames(m), quote = FALSE)
print(ncol(m))
```

**Revised output**

```text
[1] (Intercept) x           stress      x:stress   
[1] 4
```

The new column `x:stress` contains the product of the two variables. Its coefficient can let the slope on x differ on stress dates, subject to adequate data in both groups.

**2.** Write the four entries in the product column for these particular values of `x` and the stress indicator.

Multiply each predictor by its indicator. The first and third entries vanish, leaving the product column equal to zero, two, zero and four.

**Repair to the original program, line 5**

```r
m <- model.matrix(~ x + stress, data = d)
```

Construct the interaction study from columns present in the data frame. The existing indicator is named `stress`.

### 7.9  New observations in predict()

Pages 173 and 174  ·  [Original program](studies/first/Study69.R)  ·  [Revised program](studies/change/Study69.R)

**1.** Move both scenarios outside the range used for fitting.

```r
d <- data.frame(m = c(-1, 0, 1, 2),
                y = c(-1, 1, 2, 5))
fit <- lm(y ~ m, data = d)
new <- data.frame(m = c(3, 4))
print(round(coef(fit), 2))
print(round(predict(fit, newdata = new), 2))
```

**Revised output**

```text
(Intercept)           m 
        0.8         1.9 
  1   2 
6.5 8.4
```

The two fitted coefficients stay fixed. New conditional values follow the same straight line beyond the largest observed input of two. Nothing in that extrapolation tests whether the relationship still holds.

**2.** Which scenario in the original prediction table has a fitted value equal to the intercept, and what explains the equality?

When the predictor equals zero, its contribution disappears. The first fitted scenario therefore equals 0.8, the intercept alone for this model.

**Repair to the original program, line 3**

```r
fit <- lm(y ~ m, data = d)
```

Look up the market factor's abbreviated column name before fitting the model that will receive the scenarios.

### 7.10  Intervals in predict.lm()

Pages 175 and 176  ·  [Original program](studies/first/Study70.R)  ·  [Revised program](studies/change/Study70.R)

**1.** Request the interval for a new observation.

```r
x <- 1:6
y <- c(3, 2, 5, 7, 6, 9)
fit <- lm(y ~ x)
new <- data.frame(x = 3)
band <- predict(fit, newdata = new,
                interval = "prediction")
print(round(band, 3))
```

**Revised output**

```text
    fit   lwr   upr
1 4.705 1.111 8.299
```

The second interval widens because future observations also vary around their conditional mean. Coverage relies on the linear model assumptions and can be unreliable with dependent errors.

**2.** If the confidence level in the original call rises to 99%, which part of the interval should remain unchanged?

The fitted center stays fixed because no data or coefficients have changed. Instead, the larger critical value moves both bounds farther from the same center.

**Repair to the original program, line 6**

```r
                interval = "confidence")
```

The interval type identifies the quantity covered. Ask for confidence limits around the fitted conditional mean.

### Chapter 7 review, pages 177 and 178

**1.** The daily standard deviation in a zero-mean normal model is 0.015. Write the expression for a daily loss beyond 3% and identify the inverse function that would recover the threshold.

Use `pnorm(-0.03, sd = 0.015)` for a lower-tail probability near 0.02275. Feed that probability into `qnorm` with the same standard deviation to recover minus 0.03. Both computations reflect the chosen distribution and say nothing about whether the observed sample follows it.

**2.** Our resampling routine draws five positions from five observed returns. Explain why the sample mean barely varies when replacement is disabled. Change the sampling expression to permit the same position twice.

Without replacement, each draw contains all five entries in a different order. The arithmetic mean is invariant to permutation up to floating point effects. Use `sample.int(5, size = 5, replace = TRUE)` to admit repeated and omitted positions within each resample.

**3.** Compare `lm(y ~ x + flag)` with `lm(y ~ x * flag)` when `flag` is a numeric zero or one. What coefficient allows the slope on `x` to change between groups?

The additive formula allows separate intercepts and a common slope. By including the product `x:flag` alongside the main effects, the star lets the slope change. Its coefficient adds to the baseline slope when the flag equals one and drops out at zero.

## Chapter 8

**Evaluation, closures and methods**

### 8.1  Anonymous functions with lapply()

Pages 180 and 181  ·  [Original program](studies/first/Study71.R)  ·  [Revised program](studies/change/Study71.R)

**1.** Keep a single final observation from each component.

```r
x <- list(A = c(1, 2, 3), B = c(2, 7))
out <- lapply(x, function(p) tail(p, 1))
print(lengths(out))
print(unlist(out, use.names = FALSE))
```

**Revised output**

```text
A B 
1 1 
[1] 3 7
```

Instrument A supplies two differences and B supplies one. Once each vector contributes its last price alone, the flattened result holds two values in input order.

**2.** Suppose another series contains just the starting price 75. How many entries would its component contribute after the original difference calculation?

One price supplies no pair for subtraction. The new list component has length zero and adds no numeric entries when flattened.

**Repair to the original program, line 2**

```r
out <- lapply(x, function(p) diff(p))
```

Each list component arrives as the anonymous function's argument. Use that local name when computing differences.

### 8.2  Result types in vapply()

Pages 182 and 183  ·  [Original program](studies/first/Study72.R)  ·  [Revised program](studies/change/Study72.R)

**1.** Request the maximum of each series and keep the result contract.

```r
x <- list(A = c(2, 7), B = c(8, 3, 4))
out <- vapply(x, max, numeric(1))
print(out)
print(typeof(out))
print(names(out))
```

**Revised output**

```text
A B 
7 8 
[1] "double"
[1] "A" "B"
```

The names and numeric type survive while the estimates change. If a replacement function returned two quantiles per instrument, the current prototype would reject it until the expected length changed.

**2.** If you inserted an empty numeric series into the original collection, would the single-number prototype reject its mean?

No. The mean of an empty numeric vector is NaN, still one double. Shape and type satisfy the prototype even though this value fails a finiteness test.

**Repair to the original program, line 2**

```r
out <- vapply(x, mean, numeric(1))
```

Add a prototype after the mean function. One numeric slot describes the required result for each series.

### 8.3  Native pipe evaluation with |>

Pages 184 and 185  ·  [Original program](studies/first/Study73.R)  ·  [Revised program](studies/change/Study73.R)

**1.** Take the first two arrivals before sorting them.

```r
x <- c(1, 4, 2, 8)
out <- x |>
  head(2) |>
  sort(decreasing = TRUE) |>
  sum()
print(out)
```

**Revised output**

```text
[1] 5
```

The original pipeline totals the two largest entries and reaches twelve. Once the other two arrivals have been dropped, sorting cannot recover them. The revised calculation adds one and four.

**2.** Retain the original sorting direction but request three observations. Which entry drops out, and what final sum reaches the console?

The descending series begins with eight, four and two. Without the smallest entry of one, the three selected values sum to fourteen.

**Repair to the original program, line 4**

```r
  head(2) |>
```

The pipe needs a valid call that selects the first two entries. Remove the extra letter from the function name.

### 8.4  Initial state and accumulation in Reduce()

Pages 186 and 187  ·  [Original program](studies/first/Study74.R)  ·  [Revised program](studies/change/Study74.R)

**1.** Keep the path as well as the final balance.

```r
flows <- c(5, -2, 8)
add <- function(balance, cash) balance + cash
out <- Reduce(add, flows, init = 100,
              accumulate = TRUE)
print(out)
print(length(out))
```

**Revised output**

```text
[1] 100 105 103 111
[1] 4
```

Both runs end at 111. The second keeps the initial 100 and the intermediate balances, allowing a check of the dip after the withdrawal.

**2.** If the flow vector is empty but the original initialization remains, which value should the nonaccumulating reduction return?

No flow enters the combining function. The explicit starting balance of 100 passes through unchanged, providing a defined result for a quiet day.

**Repair to the original program, line 3**

```r
out <- Reduce(add, flows, init = 100,
```

Pass the full sequence of cash flows to the reduction. Its variable name ends in an s.

### 8.5  Closures and lexical scope

Pages 188 and 189  ·  [Original program](studies/first/Study75.R)  ·  [Revised program](studies/change/Study75.R)

**1.** Change the factory input to eight basis points. Leave the outside rate unchanged.

```r
make_fee <- function(bps) {
  rate <- bps / 10000
  function(cash) cash * rate
}
fee <- make_fee(8)
rate <- 1
print(fee(20000))
```

**Revised output**

```text
[1] 16
```

The local rate belongs to the function that the factory returned. Neither fee changes when the outside rate becomes one. Eight basis points on 20,000 produce 16 instead of ten.

**2.** What happens if the same five-basis-point calculator receives a vector of cash amounts instead of a single number?

Its captured rate multiplies each entry. The call `fee(c(10000, 30000))` returns charges of five and fifteen from a single closure.

**Repair to the original program, line 2**

```r
  rate <- bps / 10000
```

Use the factory's declared basis point parameter to compute the decimal charge before the inner function is created.

### 8.6  Lazy arguments and force()

Pages 190 and 191  ·  [Original program](studies/first/Study76.R)  ·  [Revised program](studies/change/Study76.R)

**1.** Call `force(x)` inside the factory before returning the inner function.

```r
make <- function(x) {
  force(x)
  function() x
}
size <- 10
read_size <- make(size)
size <- 25
print(read_size())
```

**Revised output**

```text
[1] 10
```

Without the added call, the first lookup occurs after the size changes to 25. The extra evaluation at construction stores ten as its value, keeping the original decision size.

**2.** Suppose the first call to the original reader occurs while size still equals ten. What will a later call return after reassignment?

That first call evaluates and caches the pending argument. Later reads retain ten even after the caller assigns 25 to the outside name.

**Repair to the original program, line 2**

```r
  function() x
```

The inner function must refer to the argument of its enclosing call. Check the extra digit on that name.

### 8.7  Shared state in new.env()

Pages 192 and 193  ·  [Original program](studies/first/Study77.R)  ·  [Revised program](studies/change/Study77.R)

**1.** Start with an empty list in place of the environment.

```r
book <- list()
book$q <- 12
other <- book
other$q <- 5
print(book$q)
print(other$q)
```

**Revised output**

```text
[1] 12
[1] 5
```

Both environment references observe five after the write. With a list the modified binding sees five while the original still carries twelve. Shared state makes the difference visible to another part of a program.

**2.** What would `identical(book, other)` report before and after the original environment update? Explain what that comparison measures.

Both comparisons return true. The two names refer to the same environment throughout, so a change to its contents preserves their shared identity.

**Repair to the original program, line 4**

```r
other$q <- 5
```

Environment bindings are addressed by name. Select the quantity binding to update it through the shared reference.

### 8.8  S3 method dispatch for print()

Pages 194 and 195  ·  [Original program](studies/first/Study78.R)  ·  [Revised program](studies/change/Study78.R)

**1.** Remove the class before printing.

```r
print.lots <- function(x, ...) {
  cat(unclass(x) * 100, "shares\n")
  invisible(x)
}
x <- 3
print(x)
print(as.numeric(x))
```

**Revised output**

```text
[1] 3
[1] 3
```

The class-specific display expresses three lots as 300 shares. Without the class, the usual numeric display prints three. The numeric conversion gives the same stored lot count in both cases.

**2.** Why does the print method call `invisible(x)` after it has already displayed the share count through `cat`?

The method can return the lot object for further calculations without asking the console to display that same result a second time.

**Repair to the original program, line 2**

```r
  cat(unclass(x) * 100, "shares\n")
```

Use a numeric multiplier for shares per lot. Keep quotes around the unit label alone.

### 8.9  Expressions with quote() and eval()

Pages 196 and 197  ·  [Original program](studies/first/Study79.R)  ·  [Revised program](studies/change/Study79.R)

**1.** Change just the execution quantity inside the valuation data.

```r
rule <- quote(q * px - fee)
desk <- list(q = 20, px = 25, fee = 2)
out <- eval(rule, envir = desk)
print(rule)
print(out)
```

**Revised output**

```text
q * px - fee
[1] 498
```

The expression stays unchanged while its result rises by 300. Keep quoted expressions within trusted program code. External data should supply values rather than instructions for the interpreter.

**2.** Suppose you change the fee in the list to five after creating the quoted expression. Which part needs to run again?

Reevaluate the expression with the updated list. The captured syntax stays fixed and the revised calculation yields 195 from eight units at 25.

**Repair to the original program, line 1**

```r
rule <- quote(q * px - fee)
```

The quoted expression resolves names when evaluated. Match the singular fee field in the valuation list.

### 8.10  Option restoration with on.exit()

Pages 198 and 199  ·  [Original program](studies/first/Study80.R)  ·  [Revised program](studies/change/Study80.R)

**1.** Remove the registered restoration and run in a fresh R session.

```r
options(digits = 6)
inspect <- function() {
  old <- options(digits = 3)
  print(getOption("digits"))
  stop("end")
}
invisible(tryCatch(inspect(), error = identity))
print(getOption("digits"))
```

**Revised output**

```text
[1] 3
[1] 3
```

Both calls enter the function with the local display precision set to three. After the handled failure, restoration returns the session to six. Without it, later output still uses the changed setting.

**2.** Would the registered cleanup still restore the precision if the function finished through a normal return instead of signaling an error?

Yes. Exit handlers also run when the function finishes without an error, restoring six digits after the temporary switch to three.

**Repair to the original program, line 1**

```r
options(digits = 6)
```

The display option requires a positive precision. Start with six digits before testing restoration after an error.

### Chapter 8 review, pages 200 and 201

**1.** The list `x` contains price vectors of lengths three and five. Compare `lapply(x, diff)` with `vapply(x, diff, numeric(1))`. Which form can preserve all changes and why does the other stop?

The list result preserves a vector of two changes and another of four. By specifying a single numeric slot, the second call demands one number from every component. Even the first series returns too many changes, so the type and length contract fails.

**2.** Trace `maker <- function(x) function() x` followed by `q <- 4`, `f <- maker(q)` and `q <- 9`. What does the first call to `f()` return and how can the factory preserve four?

The first call returns nine because the argument was still waiting for evaluation when the outer function returned. Place `force(x)` inside a braced factory body before creating the inner function. The stored value then reflects the original quantity of four.

**3.** One function changes session precision to three digits and then raises an error. Specify how to restore the previous display setting on exit and explain why a final line of ordinary code can fail.

Capture the earlier value with `old <- options(digits = 3)` and register `on.exit(options(old))` before the risky operation. Error propagation can bypass later ordinary statements in the function body. The registered cleanup runs as the function exits, including when a caller handles the error.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  R expressions and assignment

Exercise on page 17  ·  Solution on page 228

Change the share count to `5L` and inspect `gain` before and after recalculating it. Why are the answers different?

The first assignment stored a gain of 40 from twenty shares. Assign five shares and the old result remains until R evaluates the multiplication again. With a gain of two per share, the new result is 10.

```r
shares <- 5L
print(gain)
gain <- (exit_price - entry) * shares
print(gain)
```

### Exercise 2  9.2 Offset subscripts and prod()

Exercise on page 204  ·  Solution on page 228

Replace the second close by 110. Recompute the first two returns and compound them. What changes across all three intervals?

The first gain reaches 10% and the second return falls to about −4.545%. Their factors multiply to `105 / 100` because 110 cancels. One last fall of 5% still leaves 99.75 from a start of 100, a loss of 0.25%.

```r
p[2] <- 110
r <- p[-1] / p[-length(p)] - 1
print(100 * r)
print(100 * (prod(1 + r[1:2]) - 1))
print(100 * (prod(1 + r) - 1))
```

### Exercise 3  9.5 Factors, lists and aggregate()

Exercise on page 208  ·  Solution on page 229

Inspect `str(out)`, then move stock A from bank to tech. Recalculate both group means and the mean across all four stocks.

The list holds a data frame with four rows and three columns, a two-by-two summary and a character label. Stock C now accounts for the bank mean of −3%. Tech averages 5% divided by three, about 1.667%. The four stocks still average 0.5%.

```r
str(out)
d$group[d$symbol == "A"] <- "tech"
print(aggregate(ret ~ group, d, mean))
print(mean(d$ret))
```

### Exercise 4  9.9 List iteration with vapply() and lapply()

Exercise on page 213  ·  Solution on page 229

Add a series C with two closes of 70. Which symbols satisfy the positive return test? Can we compare their returns over a common period?

The changes from first to last are −1% for A, 2% for B and zero for C. B alone passes the strict test. Series A has three observations and the others have two. We would need matching dates to establish a common span.

```r
series$C <- c(70, 70)
ans <- vapply(series, total, numeric(1))
print(round(100 * ans, 2))
print(names(series)[ans > 0])
```

### Exercise 5  9.12 Normal distributions and simulation

Exercise on page 217  ·  Solution on page 230

Increase the simulation to 40,000 draws. How does the theoretical standard error change? Does `quantile` use the probability of falling below −2%?

Four times as many draws halve the standard error from about 0.001491 to 0.000746. Here the normal model assigns a probability of about 2.275% to a return below −2%. Our sample quantile estimates the return at a different probability, 2.5%. Greater simulation precision leaves the choice of model open.

```r
set.seed(31)
x <- rnorm(40000, mean = mu, sd = sigma)
print(mean(x < cut))
print(sqrt(p * (1 - p) / length(x)))
print(quantile(x, 0.025))
```

### Exercise 6  9.14 Bootstrap estimates with sample.int()

Exercise on page 220  ·  Solution on page 230

Draw six observations without replacement on every pass. What happens to the variation in the simulated means?

Each draw uses all six entries in a different possible order. Their sum is 0.015, so every mean is 0.0025 and the standard deviation is zero apart from rounding. Replacement had allowed a return to enter more than once while another dropped out.

```r
b <- replicate(4000, {
  i <- sample.int(n, n, replace = FALSE)
  mean(r[i])
})
print(range(b))
print(sd(b))
```

### Exercise 7  9.16 PDF graphics with plot() and par()

Exercise on page 222  ·  Solution on page 231

Find wealth on January 7 and compare it with the starting value and the highest balance so far. Where does drawdown finish on January 8?

The fourth entry is 99. Relative to 100 it implies a loss of 1%, while the comparison with the peak of 110 gives a drawdown of 10%. The next gain of 15% takes wealth to 113.85, a new peak with zero drawdown.

```r
i <- match(as.Date("2027-01-07"), day)
print(w[i])
print(100 * (w[i] / w[1] - 1))
print(100 * dd[i])
print(c(w[i + 1], dd[i + 1]))
```

### Exercise 8  9.18 Tests with stopifnot() and all.equal()

Exercise on page 225  ·  Solution on page 231

Lower the last close from 102 to 98. Compare the last signal, the five realized strategy returns and the final balance.

What had been a rise of two becomes an equal fall. Its signal applies to day six, beyond the sample. Day five had no position, so the five returns are unchanged and wealth still ends near 96.93.

```r
alt <- p
alt[5] <- 98
print(tail(diff(p), 1))
print(tail(diff(alt), 1))
revised <- run(o, alt)
stopifnot(identical(net, revised))
print(100 * prod(1 + revised))
```

### Exercise 9  9.19 Vectorized functions over data frames

Exercise on page 226  ·  Solution on page 232

How many shares must move from the second fill to the first to bring shortfall to zero? Check both quantities and the resulting cost.

Every share moved from 2,505 to 2,500 cents saves five cents. The original shortfall of 120 cents takes 24 such transfers to erase. Now 64 shares save 128 cents, while 36 cost an extra 108. Fees absorb the remaining 20 cents.

```r
moved <- cost(40L) / (2505 - 2500)
first <- 40L + moved
print(c(first, 100L - first, cost(first)))
stopifnot(cost(first) == 0)
```
