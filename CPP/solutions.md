# C++ | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 194 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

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

**Types, expressions and output**

### 1.1  Brace initialization and std::cout

Pages 19 and 20  ·  [Original program](studies/first/Study01.cpp)  ·  [Revised program](studies/change/Study01.cpp)

**1.** Raise the bid by one cent inside the braces.

```cpp
#include <iostream>
int main() {
    int bid{999};
    std::cout << "Bid " << bid << " cents\n";
}
```

**Revised output**

```text
Bid 999 cents
```

The text on either side of the price stays fixed. Since the stream reads the current value of `bid`, the printed quote follows the one-cent revision.

**2.** What visible difference would removing the space after `Bid` make if the integer stayed at 998?

Output streams insert no spaces between successive values. Without that character in the label, the first two pieces would appear together as `Bid998`.

**Repair to the original program, line 4**

```cpp
    std::cout << "Bid " << bid << " cents\n";
```

Each insertion needs a value on its right. Remove the empty insertion before the bid label.

### 1.2  Operator precedence and parentheses

Pages 21 and 22  ·  [Original program](studies/first/Study02.cpp)  ·  [Revised program](studies/change/Study02.cpp)

**1.** Remove the parentheses around the price difference.

```cpp
#include <iostream>
int main() {
    int fill{103}, reference{100}, shares{4};
    int cost = fill - reference * shares;
    std::cout << cost << '\n';
}
```

**Revised output**

```text
-297
```

Multiplication takes precedence over subtraction. The second program subtracts a four-share amount from a one-share price, which explains the negative sign even though the fill was dearer.

**2.** Suppose the buyer paid 98 cents against a reference of 100. How should the four-share difference be interpreted?

Each share cost two cents less than the reference. The expression yields minus eight cents, a saving for the buyer given this sign convention.

**Repair to the original program, line 3**

```cpp
    int fill{103}, reference{100}, shares{4};
```

The three integers share one declaration. Close it after the last initializer before computing the cost.

### 1.3  Division and type deduction with auto

Pages 23 and 24  ·  [Original program](studies/first/Study03.cpp)  ·  [Revised program](studies/change/Study03.cpp)

**1.** Give `shares` the initial value `4.0`.

```cpp
#include <iostream>
int main() {
    int fee{11};
    auto shares = 4.0;
    auto each = fee / shares;
    std::cout << each << '\n';
}
```

**Revised output**

```text
2.75
```

Integer division discards the fractional part before `each` receives its value. Once the denominator has type `double`, the quotient retains the three quarters of a cent.

**2.** If the broker waived the fee but still recorded four shares, what type and value would `each` acquire?

Both operands remain integers and zero divided by four gives integer zero. Deduction depends on their types, even when the answer has no fraction.

**Repair to the original program, line 6**

```cpp
    std::cout << each << '\n';
```

End the printed line with the newline character, then finish the statement with a semicolon.

### 1.4  Integer division and remainder

Pages 25 and 26  ·  [Original program](studies/first/Study04.cpp)  ·  [Revised program](studies/change/Study04.cpp)

**1.** Change the order to 400 shares.

```cpp
#include <iostream>
int main() {
    int order{400};
    const int lot{100};
    std::cout << order / lot << " lots\n";
    std::cout << order % lot << " shares left\n";
}
```

**Revised output**

```text
4 lots
0 shares left
```

Those extra 60 shares complete the fourth lot. No shares remain outside a lot even though the order has grown.

**2.** Which values can the remainder take for a nonnegative order and a lot of 100 shares?

Every remainder from zero through 99 is possible. Another hundred shares would form a complete lot and belong in the quotient.

**Repair to the original program, line 3**

```cpp
    int order{340};
```

The remainder operator expects integral operands. Keep both the order and the lot size in whole shares.

### 1.5  static_cast before and after division

Pages 27 and 28  ·  [Original program](studies/first/Study05.cpp)  ·  [Revised program](studies/change/Study05.cpp)

**1.** Move the conversion inside the division so it acts on `paid`.

```cpp
#include <iostream>
int main() {
    int paid{1001}, size{4};
    double average = static_cast<double>(paid) / size;
    std::cout << average << '\n';
}
```

**Revised output**

```text
250.25
```

The first conversion receives 250 because the division has already discarded a quarter cent. If the numerator changes type first, all four shares bear an equal fraction of the bill.

**2.** Can a four-share order ever hide the loss of precision in the original average calculation?

Yes. Whenever the amount paid is divisible by four, the integer quotient already represents the full average, so both versions agree.

**Repair to the original program, line 4**

```cpp
    double average = static_cast<double>(paid / size);
```

Put the target type between angle brackets and the value to convert between parentheses.

### 1.6  Compound assignment with += and -=

Pages 29 and 30  ·  [Original program](studies/first/Study06.cpp)  ·  [Revised program](studies/change/Study06.cpp)

**1.** Treat the five shares as a purchase by changing `-=` to `+=` and renaming `sold` to `bought`.

```cpp
#include <iostream>
int main() {
    int held{12};
    int bought{5};
    held += bought;
    std::cout << held << '\n';
}
```

**Revised output**

```text
17
```

This change of side moves the ending position ten shares. Five shares stay in inventory that would have left on the sale, and five more arrive.

**2.** If twelve shares are available and fifteen are sold, does the integer balance enforce a position limit?

No. The statement stores minus three because signed integers can represent a short position. Account rules must enforce any prohibition on selling short.

**Repair to the original program, line 3**

```cpp
    int held{12};
```

The sale updates inventory, so the object receiving the subtraction must permit assignment.

### 1.7  std::fixed and std::setprecision

Pages 31 and 32  ·  [Original program](studies/first/Study07.cpp)  ·  [Revised program](studies/change/Study07.cpp)

**1.** Show three decimal places on both lines.

```cpp
#include <iostream>
#include <iomanip>
int main() {
    double price = 101.0 / 8;
    std::cout << std::fixed << std::setprecision(3);
    std::cout << price << '\n';
    std::cout << price * 8 << '\n';
}
```

**Revised output**

```text
12.625
101.000
```

Additional digits reveal the third decimal in the average. Both calculations still recover the full bill because the formatting took place on the output stream.

**2.** Which header supplies the stream formatting operation that accepts a numerical argument, and where should it appear?

Include `<iomanip>` alongside `<iostream>` before the function. Its declarations make the precision manipulator available before the compiler reaches the output statement.

**Repair to the original program, line 5**

```cpp
    std::cout << std::fixed << std::setprecision(2);
```

Check the spelling of `setprecision`. This stream manipulator accepts the requested number of decimal places.

### 1.8  Boolean comparisons and std::boolalpha

Pages 33 and 34  ·  [Original program](studies/first/Study08.cpp)  ·  [Revised program](studies/change/Study08.cpp)

**1.** Allow a quote at the limit by replacing `<` with `<=`.

```cpp
#include <iostream>
int main() {
    int spread{3};
    bool pass = spread <= 3;
    std::cout << std::boolalpha << pass << '\n';
}
```

**Revised output**

```text
true
```

Both programs read a three-cent spread. Equality changes the answer because the revised boundary includes the last acceptable cent.

**2.** How can a negative spread pass this check even when the researcher regards crossed quotes as invalid?

Any negative value is below three. Add a lower bound such as `spread >= 0` alongside the threshold to exclude crossed quotes.

**Repair to the original program, line 4**

```cpp
    bool pass = spread < 3;
```

The spread comparison returns a logical result. Use the built-in type that holds true or false.

### 1.9  char literals and digit conversion

Pages 35 and 36  ·  [Original program](studies/first/Study09.cpp)  ·  [Revised program](studies/change/Study09.cpp)

**1.** Replace the venue digit with `'9'`.

```cpp
#include <iostream>
int main() {
    char venue{'9'};
    int code = venue - '0';
    std::cout << venue << ' ' << code + 1 << '\n';
}
```

**Revised output**

```text
9 10
```

The displayed venue still takes one character. Its numerical successor now needs two decimal digits, which a single digit field cannot store.

**2.** Why should the venue field be checked for membership in the digit range before subtracting `'0'`?

Subtraction also accepts letters as character values. Check `venue >= '0' && venue <= '9'` before interpreting the result as a decimal digit.

**Repair to the original program, line 3**

```cpp
    char venue{'7'};
```

Double quotes create a string literal. Store a single venue character with single quotes instead.

### 1.10  std::string concatenation and size

Pages 37 and 38  ·  [Original program](studies/first/Study10.cpp)  ·  [Revised program](studies/change/Study10.cpp)

**1.** Replace the two-letter venue with `"XNAS"`.

```cpp
#include <iostream>
#include <string>
int main() {
    std::string symbol{"XYZ"};
    std::string venue{"XNAS"};
    auto key = symbol + "." + venue;
    std::cout << key << ' ' << key.size() << '\n';
}
```

**Revised output**

```text
XYZ.XNAS 8
```

The new key uses two more bytes. If the writer kept the old six-byte limit, the exchange name would be cut short.

**2.** Suppose the venue string is empty. Which characters remain in the constructed key and how many bytes are there?

The fixed separator still follows the ticker. With an empty suffix, the key is `XYZ.` and its size is four bytes.

**Repair to the original program, line 4**

```cpp
    std::string symbol{"XYZ"};
```

Check the type name inside `std`. The symbol owns a sequence of characters.

### Chapter 1 review, pages 39 and 40

**1.** The desk paid 875 cents for six shares. With both inputs declared as `int`, what does `double avg = paid / shares;` store? Rewrite the calculation to preserve fractional cents.

Integer division produces 145 before the destination receives its value. Use `double avg = static_cast<double>(paid) / shares;` to obtain about 145.8333 cents. The remaining five cents of the bill now contribute to the average across all six shares.

**2.** One block contains 40 shares. Write two expressions that recover the number of complete blocks and the remaining shares in an order of 237, then reconcile the outputs with the original quantity.

With `int n{237};` the expressions `n / 40` and `n % 40` give five complete blocks and 37 shares. Those five blocks account for 200 shares. Add the remainder to recover 237, which is three shares short of another block.

**3.** Suppose `double p{10.375};` is printed with `std::fixed` and `std::setprecision(2)`. Predict the displayed price and the next output if the program sends `p * 8` to the same stream.

The first line reads `10.38` and the next reads `83.00` with the usual rounding mode. While the stream keeps the two-place format, the variable retains 10.375. Multiplication therefore uses the extra fraction that was absent from the first display.

## Chapter 2

**Control flow and scope**

### 2.1  if and else blocks

Pages 42 and 43  ·  [Original program](studies/first/Study11.cpp)  ·  [Revised program](studies/change/Study11.cpp)

**1.** Set the quantity change to zero.

```cpp
#include <iostream>
int main() {
    int change{0};
    if (change > 0) {
        std::cout << "Inflow\n";
    } else {
        std::cout << "No inflow\n";
    }
}
```

**Revised output**

```text
No inflow
```

Zero fails the positive test. The second message includes unchanged positions, so a report calling every such record a sale would misclassify this one.

**2.** Would the program distinguish a withdrawal of seven shares from a withdrawal of two by inspecting its printed message?

Both changes fail the positive test. Print the numerical change alongside the classification if the report must preserve the size of each withdrawal.

**Repair to the original program, line 4**

```cpp
    if (change > 0) {
```

C++ requires parentheses around the condition even when the branch body already has braces.

### 2.2  Branch order in else if chains

Pages 44 and 45  ·  [Original program](studies/first/Study12.cpp)  ·  [Revised program](studies/change/Study12.cpp)

**1.** Close the short by setting inventory to zero.

```cpp
#include <iostream>
int main() {
    int inventory{0};
    if (inventory > 0) std::cout << "Long\n";
    else if (inventory < 0) std::cout << "Short\n";
    else std::cout << "Flat\n";
}
```

**Revised output**

```text
Flat
```

Both inequalities fail once the trader covers the last two shares. The final branch now distinguishes a completed exit from a position in either direction.

**2.** Can two inventory labels appear during the same pass when the starting quantity is a positive integer?

No. Once the first comparison succeeds, execution skips both later branches. Positive inventory therefore produces a single line carrying the long label.

**Repair to the original program, line 5**

```cpp
    else if (inventory < 0) std::cout << "Short\n";
```

The second branch has its own test. Introduce it with `else if` before the inventory comparison.

### 2.3  Short-circuit evaluation of &&

Pages 46 and 47  ·  [Original program](studies/first/Study13.cpp)  ·  [Revised program](studies/change/Study13.cpp)

**1.** Set both the amount paid and the filled quantity to zero.

```cpp
#include <iostream>
int main() {
    int paid{0}, filled{0};
    bool low = filled > 0 && paid / filled < 15;
    std::cout << std::boolalpha << low << '\n';
}
```

**Revised output**

```text
false
```

The first average meets the limit. With no fills, the first test fails and evaluation stops before division. Here false means that no qualifying observation was established.

**2.** With four fills and a total cost of 59 cents, how do division and the final comparison proceed?

Integer division gives fourteen, which passes the strict limit of fifteen. The actual average of 14.75 also lies below this particular integer threshold.

**Repair to the original program, line 4**

```cpp
    bool low = filled > 0 && paid / filled < 15;
```

Declare the Boolean with one initializer sign. The comparisons and logical conjunction belong on its right.

### 2.4  Logical disjunction with ||

Pages 48 and 49  ·  [Original program](studies/first/Study14.cpp)  ·  [Revised program](studies/change/Study14.cpp)

**1.** Raise the ask to the bid.

```cpp
#include <iostream>
int main() {
    int bid{100}, ask{100};
    bool reject = bid <= 0 || ask < bid;
    std::cout << std::boolalpha << reject << '\n';
}
```

**Revised output**

```text
false
```

Equality makes the second comparison false. The bid remains positive, leaving neither of the stated reasons to discard the quote.

**2.** Could an ask of zero survive this filter if the bid happened to be negative as well?

Negative bids already satisfy the first rejection condition. Since the operator short-circuits, the program rejects the record without comparing its ask.

**Repair to the original program, line 5**

```cpp
    std::cout << std::boolalpha << reject << '\n';
```

Complete the rejection report with a semicolon after the newline character, before the closing brace.

### 2.5  Conditional expressions with ?:

Pages 50 and 51  ·  [Original program](studies/first/Study15.cpp)  ·  [Revised program](studies/change/Study15.cpp)

**1.** Switch to the sell side by setting `buy` to `false`.

```cpp
#include <iostream>
int main() {
    int bid{100}, ask{103};
    bool buy{false};
    int price = buy ? ask : bid;
    std::cout << price << '\n';
}
```

**Revised output**

```text
100
```

Both prices stay fixed. What changes is the side the trader accepts, which accounts for the three-cent difference.

**2.** Suppose both sides quote 101 cents. Can the printed price alone tell an auditor which side was selected?

Both branches yield 101 at a locked quote. Record the side flag separately if an auditor needs to distinguish purchases from sales.

**Repair to the original program, line 5**

```cpp
    int price = buy ? ask : bid;
```

Look between the two possible prices. The conditional operator separates its alternatives with a colon.

### 2.6  switch, case, break and default

Pages 52 and 53  ·  [Original program](studies/first/Study16.cpp)  ·  [Revised program](studies/change/Study16.cpp)

**1.** Try the unrecognized code `'X'`.

```cpp
#include <iostream>
int main() {
    char type{'X'};
    switch (type) {
    case 'T': std::cout << "Trade\n"; break;
    case 'Q': std::cout << "Quote\n"; break;
    default: std::cout << "Unknown\n";
    }
}
```

**Revised output**

```text
Unknown
```

Neither named case accepts the new code. The fallback keeps an unfamiliar record visible without counting it as a quote or a trade.

**2.** If the trade branch lost its `break`, which lines would appear for the original trade code?

Execution would print `Trade` and then continue to `Quote`. The next break exits the switch before the fallback message can appear.

**Repair to the original program, line 5**

```cpp
    case 'T': std::cout << "Trade\n"; break;
```

Each case label ends in a colon before the first instruction associated with that message type.

### 2.7  Counter loops with for

Pages 54 and 55  ·  [Original program](studies/first/Study17.cpp)  ·  [Revised program](studies/change/Study17.cpp)

**1.** Stop before the final session by changing `<=` to `<`.

```cpp
#include <iostream>
int main() {
    int last{6};
    for (int day = 2; day < last; day += 2) {
        std::cout << day << '\n';
    }
}
```

**Revised output**

```text
2
4
```

Sessions two and four survive either test. Session six coincides with the boundary, so an excluded endpoint removes one review.

**2.** Where does the variable `day` cease to be available, and why is that relevant to a later summary?

Its scope ends with the loop. Declare a separate counter outside the loop if the summary needs to retain the number of reviews.

**Repair to the original program, line 4**

```cpp
    for (int day = 2; day <= last; day += 2) {
```

The first loop clause initializes the review day. One equals sign connects the counter with its starting value.

### 2.8  while and do-while loops

Pages 56 and 57  ·  [Original program](studies/first/Study18.cpp)  ·  [Revised program](studies/change/Study18.cpp)

**1.** Move the loop condition to the end using `do` and `while`.

```cpp
#include <iostream>
int main() {
    int pending{0}, checks{0};
    do {
        ++checks;
        if (pending > 0) --pending;
    } while (pending > 0);
    std::cout << checks << '\n';
}
```

**Revised output**

```text
1
```

The original check prevents a visit to the empty queue. After the revision, the body records one inspection and the inner condition keeps the count from turning negative.

**2.** Suppose three items are waiting at the start. How many inspections occur before the original loop finishes?

Each visit increments the count and removes one item. After the third visit nothing remains, and the next condition check ends the loop.

**Repair to the original program, line 8**

```cpp
    std::cout << checks << '\n';
```

Check which standard stream receives the inspection count. The middle letters of `cout` are reversed here.

### 2.9  Range-based for, continue and break

Pages 58 and 59  ·  [Original program](studies/first/Study19.cpp)  ·  [Revised program](studies/change/Study19.cpp)

**1.** Replace `continue` with `break` to stop at the first rejection.

```cpp
#include <iostream>
int main() {
    int total{};
    for (int size : {3, -1, 4}) {
        if (size < 0) break;
        total += size;
    }
    std::cout << total << '\n';
}
```

**Revised output**

```text
3
```

The bad row contributes nothing in either version. Since `break` leaves the loop, it also removes the four valid shares reported after that row.

**2.** What initial value does `int total{};` supply if every quantity in the input list is negative?

Empty braces initialize the integer to zero. Since each negative quantity skips the addition, the report preserves that initial balance of zero.

**Repair to the original program, line 5**

```cpp
        if (size < 0) continue;
```

Open the test with a left parenthesis and close it after the comparison with zero.

### 2.10  if initializers and local scope

Pages 60 and 61  ·  [Original program](studies/first/Study20.cpp)  ·  [Revised program](studies/change/Study20.cpp)

**1.** Remove the period and venue from the key.

```cpp
#include <iostream>
#include <string>
int main() {
    std::string key{"XYZ"};
    if (auto i = key.find('.'); i != std::string::npos) {
        std::cout << key.substr(i + 1) << '\n';
    } else {
        std::cout << "No venue\n";
    }
}
```

**Revised output**

```text
No venue
```

Without a period, the search returns the special value `npos`. The comparison keeps this failed search out of the substring calculation.

**2.** How does the original search handle a ticker ending in a period, such as `"XYZ."`?

Since the period occupies the final position, the substring starts just beyond it. The program finds an empty suffix and prints a blank line.

**Repair to the original program, line 5**

```cpp
    if (auto i = key.find('.'); i != std::string::npos) {
```

The suffix search needs the string method `find`. Its result supplies the position tested against `npos`.

### Chapter 2 review, pages 62 and 63

**1.** The desk accepts a quote when both prices are positive and the ask is at least the bid. Write one Boolean expression and trace it for `(0, 0)` and `(97, 97)`.

Use `bid > 0 && ask >= bid`. Once the bid is positive, an ask at least that high must also be positive. The zero quote fails the first test, while the equal positive prices pass both checks.

**2.** Review sessions 3, 6 and 9 with a classic `for` loop. State its three control clauses and explain which session disappears if a colleague replaces the inclusive boundary with a strict one.

Write `for (int d = 3; d <= 9; d += 3)`. The initializer fixes the first review and the update advances three sessions. With `d < 9` the loop stops when the counter reaches nine, leaving two reviews.

**3.** The sequence of reported sizes is `{6, 2, -1, 5}`. Suppose the program adds positive values and treats minus one as an error. Compare the totals if the error branch executes `continue` or `break`.

Both versions accumulate eight shares before the error. The `continue` version skips the rejected value and reaches five more shares, ending at thirteen. With `break`, execution leaves the loop at the error and reports the eight shares already accumulated.

## Chapter 3

**Functions, references and pointers**

### 3.1  Function parameters and return values

Pages 65 and 66  ·  [Original program](studies/first/Study21.cpp)  ·  [Revised program](studies/change/Study21.cpp)

**1.** Reverse the arguments at the call site.

```cpp
#include <iostream>
int gap(int fill, int mark) {
    return fill - mark;
}
int main() {
    int trade{104}, benchmark{101};
    std::cout << gap(benchmark, trade) << '\n';
}
```

**Revised output**

```text
-3
```

The compiler accepts either order because both parameters have the same type. Reverse the subtraction and the sign changes, making an unfavorable purchase price appear favorable.

**2.** Two executions return differences of three and minus three cents. Does their sum establish a zero overall cost difference?

Quantities matter. Two shares at the first difference and five at the second give six minus fifteen, a net difference of minus nine cents.

**Repair to the original program, line 6**

```cpp
    int trade{104}, benchmark{101};
```

Declare both whole-cent inputs with the integer keyword before calling the difference function.

### 3.2  Value and reference parameters

Pages 67 and 68  ·  [Original program](studies/first/Study22.cpp)  ·  [Revised program](studies/change/Study22.cpp)

**1.** Change the first parameter from `int left` to `int& left`.

```cpp
#include <iostream>
void apply(int& left, int q) {
    left -= q;
    std::cout << left << '\n';
}
int main() {
    int pending{10};
    apply(pending, 4);
    std::cout << pending << '\n';
}
```

**Revised output**

```text
6
6
```

Both calls subtract four within the function. Once the parameter refers to the caller's integer, the change persists when control returns to `main`.

**2.** Suppose the same four-share deduction runs twice with the original value parameter. What will each call print?

Each call starts from a fresh copy of ten and prints six. The caller retains ten throughout, so the second call repeats the first deduction.

**Repair to the original program, line 2**

```cpp
void apply(int left, int q) {
```

The function subtracts from its first parameter. Keep the reference writable so the caller sees the revised balance.

### 3.3  Default function arguments

Pages 69 and 70  ·  [Original program](studies/first/Study23.cpp)  ·  [Revised program](studies/change/Study23.cpp)

**1.** Pass an explicit rate of three cents for this order.

```cpp
#include <iostream>
int fee(int q, int rate = 2) {
    return q * rate;
}
int main() {
    int shares{12};
    std::cout << fee(shares, 3) << '\n';
}
```

**Revised output**

```text
36
```

The extra argument replaces the default for this call. One more cent on each of twelve shares raises the bill by twelve cents without changing the pricing function.

**2.** How would a waiver be represented at the call site while retaining the default fee for other trades?

Write `fee(shares, 0)` for the waived trade. The explicit zero makes its charge zero and leaves the function's default unchanged elsewhere.

**Repair to the original program, line 2**

```cpp
int fee(int q, int rate = 2) {
```

The caller supplies one argument. Restore the default rate on the last parameter to make that call valid.

### 3.4  Overload resolution for int and double

Pages 71 and 72  ·  [Original program](studies/first/Study24.cpp)  ·  [Revised program](studies/change/Study24.cpp)

**1.** Pass `12.0` instead of `12`.

```cpp
#include <iostream>
void record(int cents) {
    std::cout << cents << " cents\n";
}
void record(double dollars) {
    std::cout << dollars << " dollars\n";
}
int main() {
    record(12.0);
}
```

**Revised output**

```text
12 dollars
```

The decimal point selects the other overload even though both literals represent twelve. If the units really differ, distinct names or types would prevent this hundredfold change in the recorded amount.

**2.** Would the compiler accept another integer overload if its return type were the one difference between the two declarations?

No. Return types alone cannot distinguish these overloads. Choose a different parameter type or a separate function name for another unit convention.

**Repair to the original program, line 9**

```cpp
    record(12);
```

Neither overload accepts an empty argument list. Supply the numeric amount whose type should select the price unit.

### 3.5  Recursion and base cases

Pages 73 and 74  ·  [Original program](studies/first/Study25.cpp)  ·  [Revised program](studies/change/Study25.cpp)

**1.** Extend the schedule through day four.

```cpp
#include <iostream>
int total(int day) {
    if (day <= 0) return 0;
    return day + total(day - 1);
}
int main() {
    std::cout << total(4) << '\n';
}
```

**Revised output**

```text
10
```

The fourth call asks for the same three-day total as before and adds four shares. Every nested call moves one step toward zero, which bounds the depth for this short schedule.

**2.** What would `total(-2)` return, and how many additional calls would the function make for that input?

Negative two satisfies the stopping condition on entry. The function returns zero immediately and makes no further call to itself.

**Repair to the original program, line 4**

```cpp
    return day + total(day - 1);
```

Every recursive call must pass a day number. Each decrease moves execution toward the stopping case.

### 3.6  Pointer addresses and dereferencing

Pages 75 and 76  ·  [Original program](studies/first/Study26.cpp)  ·  [Revised program](studies/change/Study26.cpp)

**1.** Point `chosen` at `ask` instead.

```cpp
#include <iostream>
int main() {
    int bid{8}, ask{12};
    int* chosen = &ask;
    *chosen += 2;
    std::cout << bid << ' ' << ask << '\n';
}
```

**Revised output**

```text
8 14
```

The addition still changes one integer by two. Its destination follows the address, leaving the other scenario untouched.

**2.** Does the pointer itself advance when two is added through `*chosen`, and which observation confirms the answer?

The pointer keeps its address. Here the bid rises from eight to ten because the dereference makes the stored integer the target of addition.

**Repair to the original program, line 4**

```cpp
    int* chosen = &bid;
```

The pointer needs an address. Apply the address operator to the bid before assigning it.

### 3.7  Null pointer checks with nullptr

Pages 77 and 78  ·  [Original program](studies/first/Study27.cpp)  ·  [Revised program](studies/change/Study27.cpp)

**1.** Set `available` to false.

```cpp
#include <iostream>
int main() {
    int bid{99};
    bool available{false};
    const int* p = available ? &bid : nullptr;
    if (p) std::cout << *p << '\n';
    else std::cout << "Missing\n";
}
```

**Revised output**

```text
Missing
```

The stored price remains 99, yet there is no usable address for this request. Here the fallback prevents a stale quote from entering the report as a current price.

**2.** Could the program assign `nullptr` to `p` later while preserving the original value held in `bid`?

Yes. The qualifier protects the pointed-to integer through this access path. Meanwhile the pointer itself can receive a new address or a null value.

**Repair to the original program, line 5**

```cpp
    const int* p = available ? &bid : nullptr;
```

Both alternatives yield pointer values, including the absent case. Declare a pointer that permits reading the integer.

### 3.8  Subranges with std::span<const int>

Pages 79 and 80  ·  [Original program](studies/first/Study28.cpp)  ·  [Revised program](studies/change/Study28.cpp)

**1.** Take the last three prices instead of the first three.

```cpp
#include <iostream>
#include <span>
#include <array>
int move_by(std::span<const int> x) {
    return x.back() - x.front();
}
int main() {
    std::array<int, 4> p{100, 105, 99, 102};
    std::span<const int> view{p};
    std::cout << move_by(view.last(3)) << '\n';
}
```

**Revised output**

```text
-3
```

From 100 to 99 the decline is one cent. From 105 to 102 it grows to three, despite a higher final price. Both calls require a nonempty window.

**2.** What difference would the endpoint function compute if the caller supplied a window containing one price?

Both accessors refer to the same observation. The difference between those identical values is zero, though the window contains no interval between distinct observations.

**Repair to the original program, line 10**

```cpp
    std::cout << move_by(view.first(3)) << '\n';
```

Specify how many leading observations the view should expose before passing that shorter view to the function.

### 3.9  std::pair and structured bindings

Pages 81 and 82  ·  [Original program](studies/first/Study29.cpp)  ·  [Revised program](studies/change/Study29.cpp)

**1.** Use a lot size of 20 shares.

```cpp
#include <iostream>
#include <utility>
std::pair<int, int> split(int q, int lot) {
    return {q / lot, q % lot};
}
int main() {
    auto [full, left] = split(125, 20);
    std::cout << full << ' ' << left << '\n';
}
```

**Revised output**

```text
6 5
```

Six smaller lots now use 120 shares and leave five. Multiply the first field by its lot size and add the second to recover the original order in either case.

**2.** What precaution belongs before the pair construction if the lot size could arrive from an unchecked configuration file?

Require a positive lot size before evaluating either expression. Zero would invalidate the division and remainder operations before the function could return its pair.

**Repair to the original program, line 7**

```cpp
    auto [full, left] = split(125, 50);
```

The function returns two components. Give the binding a name for each position in the pair.

### 3.10  Lambda captures by value and reference

Pages 83 and 84  ·  [Original program](studies/first/Study30.cpp)  ·  [Revised program](studies/change/Study30.cpp)

**1.** Capture the limit by reference using `[&limit]`.

```cpp
#include <iostream>
int main() {
    int limit{10};
    auto passes = [&limit](int q) {
        return q <= limit;
    };
    limit = 8;
    std::cout << std::boolalpha << passes(9) << '\n';
}
```

**Revised output**

```text
false
```

The copy keeps the ten-share threshold from the time of construction. By the time the test runs, the reference sees the revised limit of eight. Any reference captured this way must remain valid through the call.

**2.** When the request equals eight shares, do both threshold versions agree even after the caller revises its limit?

Eight satisfies both the old threshold of ten and the new threshold of eight. This particular request cannot reveal how the closure captured its limit.

**Repair to the original program, line 4**

```cpp
    auto passes = [limit](int q) {
```

The threshold comes from outside the lambda. List it between the brackets so the predicate can read its copy.

### Chapter 3 review, pages 85 and 86

**1.** The function receives `int balance`, subtracts seven and returns nothing. Suppose the caller passes a variable holding 19. Predict the caller's balance and change the parameter so the deduction survives the call.

The caller still holds 19 because the parameter is a separate integer. Write `int& balance` in the function declaration and definition. The parameter then denotes the caller's object, whose value falls to twelve when the subtraction runs.

**2.** Suppose `int quote{104};` and `int* selected = &quote;` appear before `*selected -= 3;`. Find the new price and explain what the star contributes in each of its two positions.

The price falls to 101. Within the declaration, the star states that `selected` holds the address of an integer. Before the variable in the subtraction, the star accesses that integer, making the original quote the destination of the update.

**3.** The desk sets `int cap{15};` and creates `auto ok = [cap](int n){ return n <= cap; };`. Later it assigns `cap = 10;`. What does `ok(12)` return, and how can the rule follow revisions?

The call returns true because the closure retained a copy of fifteen. Capture `[&cap]` to read the revised threshold of ten and obtain false. With that change the original variable must remain alive while the rule can still be called.

## Chapter 4

**Containers and string views**

### 4.1  Vector size with reserve and resize

Pages 88 and 89  ·  [Original program](studies/first/Study31.cpp)  ·  [Revised program](studies/change/Study31.cpp)

**1.** Replace `reserve` with `resize`.

```cpp
#include <iostream>
#include <vector>
int main() {
    std::vector<int> prices{99, 101};
    prices.resize(5);
    std::cout << prices.size() << '\n';
    std::cout << prices.back() << '\n';
}
```

**Revised output**

```text
5
0
```

The larger size creates three more integers initialized to zero. Now the last-price query retrieves a constructed zero in place of the last market observation.

**2.** Would `prices[4]` become a valid read after reserving capacity for five observations in the original two-element vector?

No. The vector still contains elements at indices zero and one. Reserved storage contributes no additional price that the program can read.

**Repair to the original program, line 5**

```cpp
    prices.reserve(5);
```

Reserve room for a stated number of observations. The capacity request must supply that number as an argument.

### 4.2  Vector size and list constructors

Pages 90 and 91  ·  [Original program](studies/first/Study32.cpp)  ·  [Revised program](studies/change/Study32.cpp)

**1.** Initialize the vector with braces around `3, 100`.

```cpp
#include <iostream>
#include <vector>
int main() {
    std::vector<int> q{3, 100};
    int total{};
    for (int x : q) total += x;
    std::cout << q.size() << ' ' << total << '\n';
}
```

**Revised output**

```text
2 103
```

Both numbers now represent quantities. Since three has become a fill size instead of a repetition count, the sample loses one observation and 197 shares.

**2.** How would a vector of zero repeated quantities differ from the list containing zero followed by 100?

The count form `q(0, 100)` creates an empty vector. With `q{0, 100}` the vector contains two elements whose sum is one hundred.

**Repair to the original program, line 7**

```cpp
    std::cout << q.size() << ' ' << total << '\n';
```

The vector exposes its length through a method. Call it with empty parentheses to obtain the count.

### 4.3  Iterator arithmetic and vector erasure

Pages 92 and 93  ·  [Original program](studies/first/Study33.cpp)  ·  [Revised program](studies/change/Study33.cpp)

**1.** Remove the first position instead.

```cpp
#include <iostream>
#include <vector>
int main() {
    std::vector<int> q{10, 4, 6};
    q.erase(q.begin());
    for (int n : q) std::cout << n << '\n';
}
```

**Revised output**

```text
4
6
```

The four-share fill survives once the ten-share fill is canceled. Later elements shift left after either deletion, so an old index can begin to identify a different execution.

**2.** After the original erasure, which quantity occupies index one and what happened to the remaining indices?

Six moves from index two into index one. Ten stays at zero, and index two lies outside the shortened vector.

**Repair to the original program, line 5**

```cpp
    q.erase(q.begin() + 1);
```

Vector erasure expects a position iterator. Advance the beginning by one to select the second execution.

### 4.4  std::deque front and back operations

Pages 94 and 95  ·  [Original program](studies/first/Study34.cpp)  ·  [Revised program](studies/change/Study34.cpp)

**1.** Discard the back element instead of the front.

```cpp
#include <iostream>
#include <deque>
int main() {
    std::deque<int> p{100, 103, 101};
    p.push_back(106);
    p.pop_back();
    std::cout << p.front() << ' ' << p.back() << '\n';
}
```

**Revised output**

```text
100 101
```

Now the incoming 106 disappears. Both endpoints still describe the old window, even though its length continues to pass a three-observation check.

**2.** Which spread of endpoint prices would the original report show if the new quote were 98 instead of 106?

The surviving first price is still 103. With 98 as the new last price, the endpoint change becomes minus five.

**Repair to the original program, line 6**

```cpp
    p.pop_front();
```

Front removal already selects the first element of the deque and requires neither an index nor a count.

### 4.5  std::map subscripts and contains

Pages 96 and 97  ·  [Original program](studies/first/Study35.cpp)  ·  [Revised program](studies/change/Study35.cpp)

**1.** Use `book.contains("XYZ")` for the first output.

```cpp
#include <iostream>
#include <map>
#include <string>
int main() {
    std::map<std::string, int> book{{"ABC", 5}};
    std::cout << book.contains("XYZ") << '\n';
    std::cout << book.size() << '\n';
}
```

**Revised output**

```text
0
1
```

Both versions print zero first, once as a new position and once as false. The second line exposes the difference because a membership check leaves the original set of keys intact.

**2.** How many keys would remain if the original bracket lookup ran twice for the same missing symbol?

The first lookup adds XYZ beside ABC. On the second lookup that entry already exists with a zero balance, keeping the key count at two.

**Repair to the original program, line 6**

```cpp
    std::cout << book["XYZ"] << '\n';
```

This map indexes positions by text. Use a quoted ticker as the key when inspecting a missing symbol.

### 4.6  Key counts in std::set and std::multiset

Pages 98 and 99  ·  [Original program](studies/first/Study36.cpp)  ·  [Revised program](studies/change/Study36.cpp)

**1.** Use a `multiset` to retain repeated keys.

```cpp
#include <iostream>
#include <set>
int main() {
    std::multiset<int> ids{7, 8, 7, 9};
    std::cout << ids.size() << '\n';
    std::cout << ids.count(7) << '\n';
}
```

**Revised output**

```text
4
2
```

The second appearance of seven now contributes to both size and frequency. Whether the repeated identifier represents a retransmission requires evidence beyond the count.

**2.** Would two executions with different prices but the same identifier receive distinct entries in the original container?

The set stores identifiers alone. It treats equal identifiers as one key regardless of any differences in prices held elsewhere.

**Repair to the original program, line 6**

```cpp
    std::cout << ids.count(7) << '\n';
```

Pass the identifier whose occurrences should be counted. Container size alone would answer a different question.

### 4.7  Heap order in std::priority_queue

Pages 100 and 101  ·  [Original program](studies/first/Study37.cpp)  ·  [Revised program](studies/change/Study37.cpp)

**1.** Select a min-heap with `std::greater<int>` after the vector type.

```cpp
#include <iostream>
#include <queue>
#include <vector>
#include <functional>
int main() {
    std::priority_queue<int, std::vector<int>,
                        std::greater<int>> levels;
    for (int p : {102, 99, 100}) levels.push(p);
    std::cout << levels.top() << '\n';
    levels.pop();
    std::cout << levels.top() << '\n';
}
```

**Revised output**

```text
99
100
```

The first removal now takes the lowest price. Either way, 100 comes next because it lies between the other two prices.

**2.** If another 102 enters the default heap before the first removal, which two prices get printed?

Both reads return 102. The first removal discards one instance while the other instance still outranks the two lower prices.

**Repair to the original program, line 7**

```cpp
    for (int p : {102, 99, 100}) levels.push(p);
```

Each iteration sends a price into the heap. Check the spelling of the priority queue's `push` operation.

### 4.8  std::string_view and remove_prefix

Pages 102 and 103  ·  [Original program](studies/first/Study38.cpp)  ·  [Revised program](studies/change/Study38.cpp)

**1.** Remove four characters to skip the separator as well.

```cpp
#include <iostream>
#include <string_view>
int main() {
    std::string_view key{"LSE:ABC"};
    key.remove_prefix(4);
    std::cout << key << '\n';
    std::cout << key.size() << '\n';
}
```

**Revised output**

```text
ABC
3
```

The first view begins at the colon and the next begins at A. Both refer to storage owned elsewhere, so the text must outlive the view.

**2.** What size check would make removal of a four-character prefix safe on a short symbol supplied at runtime?

Require `key.size() >= 4` before removing four characters. The view operation assumes the requested count lies within the available character sequence.

**Repair to the original program, line 4**

```cpp
    std::string_view key{"LSE:ABC"};
```

The qualifier before `string_view` is a namespace. Separate it from the type name with two colons.

### 4.9  Delimited input with std::getline

Pages 104 and 105  ·  [Original program](studies/first/Study39.cpp)  ·  [Revised program](studies/change/Study39.cpp)

**1.** Look for a vertical bar instead of a comma.

```cpp
#include <iostream>
#include <sstream>
#include <string>
int main() {
    std::istringstream row{"ABC,17,101"};
    std::string symbol;
    std::getline(row, symbol, '|');
    std::cout << symbol << '\n';
    std::cout << symbol.size() << '\n';
}
```

**Revised output**

```text
ABC,17,101
10
```

There is no vertical bar in the line. The extraction reaches the end of the stream with every field inside the supposed symbol, which a length check would reveal.

**2.** If the first character in the record were a comma, would the next field become the symbol?

The delimiter is consumed immediately and the first field is empty. Another extraction would then start after that comma and read the next field.

**Repair to the original program, line 7**

```cpp
    std::getline(row, symbol, ',');
```

The separator is a single character. Double quotes would supply a text array to the input function.

### 4.10  std::optional and value_or

Pages 106 and 107  ·  [Original program](studies/first/Study40.cpp)  ·  [Revised program](studies/change/Study40.cpp)

**1.** Give `last` an explicit initial value of zero.

```cpp
#include <iostream>
#include <optional>
int main() {
    std::optional<int> last{0};
    int reference{103};
    std::cout << last.value_or(reference) << '\n';
    std::cout << last.has_value() << '\n';
}
```

**Revised output**

```text
0
1
```

The stored zero takes priority over the reference. On the next line, the presence flag confirms that a recorded zero exists even though it fails a positive-price filter.

**2.** Does the call returning the fallback also store the reference price inside the empty optional for the next query?

No. The fallback supplies a value for that expression. Any later presence check still reports an empty optional until the program assigns a price.

**Repair to the original program, line 6**

```cpp
    std::cout << last.value_or(reference) << '\n';
```

Supply the reference price as the fallback argument, so an absent quote still has a display value.

### Chapter 4 review, pages 108 and 109

**1.** Compare the quantities stored by `std::vector<int> a(4, 25);` and `std::vector<int> b{4, 25};`. Which one describes four equal fills and what would an inventory report sum for each vector?

The parentheses select a count and a repeated value. Four entries of 25 therefore sum to 100. The braces select two distinct entries, four and 25, which sum to 29. Both constructors are valid even though the accounting differs.

**2.** The map `balances` contains one key for ABC. Another component prints `balances["XYZ"]` and then the number of keys. What changed, and how could the component check for XYZ without changing that number?

Bracket lookup creates the missing key and value-initializes its integer balance to zero. The number of keys rises to two. Use `balances.contains("XYZ")` before any inserting lookup if the report needs to distinguish absence from a known zero position.

**3.** Our rolling buffer starts as `{100, 103, 99}`. The next price is 105. Give the two deque calls that retain the latest three prices and calculate the change between the retained endpoints.

Use `p.push_back(105);` followed by `p.pop_front();`. The retained sequence is 103, 99, 105, so the change is two. Removal at the back would discard the fresh observation and leave a change of minus one between the original endpoints.

## Chapter 5

**Classes and resource ownership**

### 5.1  Designated initializers for structs

Pages 111 and 112  ·  [Original program](studies/first/Study41.cpp)  ·  [Revised program](studies/change/Study41.cpp)

**1.** Add `.size = 4` after the ask in the initializer.

```cpp
#include <iostream>
struct Quote {
    int bid, ask;
    int size{1};
};
int main() {
    Quote q{.bid = 99, .ask = 102, .size = 4};
    std::cout << q.ask * q.size << '\n';
}
```

**Revised output**

```text
408
```

The ask remains 102 cents per share. Four displayed shares raise the displayed amount fourfold, revealing the impact of the one-share default.

**2.** Why does changing the bid alone leave the printed amount in cents unchanged for the displayed quote?

The expression multiplies the ask by the displayed size. Neither operand changes with the bid, and the product here is measured in cents.

**Repair to the original program, line 7**

```cpp
    Quote q{.bid = 99, .ask = 102};
```

Designated fields must follow declaration order. Put the bid before the ask even though both fields are named.

### 5.2  Scoped enumerations with enum class

Pages 113 and 114  ·  [Original program](studies/first/Study42.cpp)  ·  [Revised program](studies/change/Study42.cpp)

**1.** Initialize `s` to `State::Filled`.

```cpp
#include <iostream>
enum class State { Working, Filled, Canceled };
int main() {
    auto s = State::Filled;
    bool cancel = s == State::Working;
    std::cout << std::boolalpha << cancel << '\n';
}
```

**Revised output**

```text
false
```

The comparison is false after the fill. Since the comparison uses a scoped enumeration, unrelated codes cannot enter it as plain integers.

**2.** If canceled and filled orders both fail the cancellation test, can the Boolean result identify which state occurred?

Both completed states produce false. Preserve the enumeration alongside the decision whenever the report needs to distinguish cancellation from execution.

**Repair to the original program, line 5**

```cpp
    bool cancel = s == State::Working;
```

The working state belongs to an enumeration type. Qualify its name with the scope operator.

### 5.3  Explicit constructors and const methods

Pages 115 and 116  ·  [Original program](studies/first/Study43.cpp)  ·  [Revised program](studies/change/Study43.cpp)

**1.** Reduce the account limit to 15 shares.

```cpp
#include <iostream>
class Account {
    int cap;
public:
    explicit Account(int n) : cap{n} {}
    bool allows(int q) const { return q <= cap; }
};
int main() {
    const Account a{15};
    std::cout << std::boolalpha << a.allows(18) << '\n';
}
```

**Revised output**

```text
false
```

The same request for eighteen shares now exceeds the stored limit. Because `allows` ends in `const`, the program may query a constant account without changing its limit.

**2.** Does the account method currently reject a negative order size, and which condition would exclude such requests?

Negative quantities fall below a positive cap and therefore pass. Add `q > 0 &&` before the existing comparison to require positive requests.

**Repair to the original program, line 9**

```cpp
    const Account a{20};
```

The constructor is explicit. Initialize the account with braces to pass its position limit without an implicit conversion.

### 5.4  Inline static data members

Pages 117 and 118  ·  [Original program](studies/first/Study44.cpp)  ·  [Revised program](studies/change/Study44.cpp)

**1.** Remove `inline static` to give each session a counter.

```cpp
#include <iostream>
struct Session {
    int count{0};
    void receive() { ++count; }
};
int main() {
    Session a, b;
    a.receive();
    b.receive();
    std::cout << a.count << ' ' << b.count << '\n';
}
```

**Revised output**

```text
1 1
```

The two reads first observe the same shared total. Once the counter belongs to each object, one message reaches each and the two counts add up to the original total.

**2.** What would the shared counter show through each instance after one extra call to `a.receive()`?

Both reads would display three. The two objects refer to one counter, so a call through either instance contributes to the same total.

**Repair to the original program, line 3**

```cpp
    inline static int count{0};
```

Restore the inline declaration so the mutable shared counter can receive its initializer inside the class definition.

### 5.5  Member overloads of operator+

Pages 119 and 120  ·  [Original program](studies/first/Study45.cpp)  ·  [Revised program](studies/change/Study45.cpp)

**1.** Record a rebate by giving the adjustment a value of −2 cents.

```cpp
#include <iostream>
struct Money {
    int cents;
    Money operator+(Money b) const {
        return {cents + b.cents};
    }
};
int main() {
    Money fee{5}, adjustment{-2};
    auto net = fee + adjustment;
    std::cout << net.cents << ' ' << fee.cents << '\n';
}
```

**Revised output**

```text
3 5
```

The net charge falls from seven cents to three. Yet the second output keeps the original fee because addition returned a new amount and left both operands intact.

**2.** Can the original program calculate a second adjusted amount from the result of the first addition?

Yes. The operator returns another money object, so `net + adjustment` is valid and produces nine cents with the original positive adjustment.

**Repair to the original program, line 10**

```cpp
    auto net = fee + adjustment;
```

The addition method accepts another money object. Use the named adjustment that already carries the correct unit.

### 5.6  Virtual dispatch and object slicing

Pages 121 and 122  ·  [Original program](studies/first/Study46.cpp)  ·  [Revised program](studies/change/Study46.cpp)

**1.** Store a base object by value by deleting the reference marker.

```cpp
#include <iostream>
struct Venue {
    virtual int fee() const { return 3; }
    virtual ~Venue() = default;
};
struct Discount : Venue {
    int fee() const override { return 1; }
};
int main() {
    Discount venue;
    const Venue selected = venue;
    std::cout << selected.fee() << '\n';
}
```

**Revised output**

```text
3
```

The reference preserves the identity of the discounted venue. By value, the base copy loses the derived portion of the object, a behavior known as object slicing.

**2.** Why does the base class declare a virtual destructor even though this example never explicitly deletes an object?

If a later owner destroys a derived object through a base pointer, virtual destruction invokes the derived destructor before the base destructor.

**Repair to the original program, line 7**

```cpp
    int fee() const override { return 1; }
```

Match the base method's trailing `const` qualifier. Otherwise the derived method has a different signature.

### 5.7  std::unique_ptr and std::move

Pages 123 and 124  ·  [Original program](studies/first/Study47.cpp)  ·  [Revised program](studies/change/Study47.cpp)

**1.** Give `saved` a new allocation initialized from `*live` instead of moving.

```cpp
#include <iostream>
#include <memory>
#include <utility>
int main() {
    auto live = std::make_unique<int>(102);
    auto saved = std::make_unique<int>(*live);
    *saved = 105;
    std::cout << (live ? *live : -1) << '\n';
    std::cout << *saved << '\n';
}
```

**Revised output**

```text
102
105
```

After the move the original pointer is empty, represented in this display by −1. With an independent allocation the first price stays available while the archived copy changes.

**2.** What would happen to the allocated integer if the destination owner left scope before the report needed its price?

When the sole owner leaves scope it releases the integer. Save a separate value first if the report must outlive that owner.

**Repair to the original program, line 6**

```cpp
    auto saved = std::move(live);
```

Unique ownership rules out copying. Transfer the existing pointer with a move when the archive should take responsibility.

### 5.8  Shared ownership and weak_ptr::lock

Pages 125 and 126  ·  [Original program](studies/first/Study48.cpp)  ·  [Revised program](studies/change/Study48.cpp)

**1.** Move `quote.reset();` just after the call to `watch.lock()`.

```cpp
#include <iostream>
#include <memory>
int main() {
    auto quote = std::make_shared<int>(103);
    std::weak_ptr<int> watch = quote;
    auto view = watch.lock();
    quote.reset();
    if (view) std::cout << *view << '\n';
    else std::cout << "Expired\n";
}
```

**Revised output**

```text
103
```

The first reset releases the last owner before the report can acquire one. With the operations reversed, the successful lock keeps the price alive through the return of the report.

**2.** Suppose another component holds a shared owner throughout the original reset. What would the observer see afterward?

Ownership from the other component keeps the allocation alive. The observer's lock succeeds and the report can still read 103.

**Repair to the original program, line 7**

```cpp
    auto view = watch.lock();
```

The observer cannot be read as an owning pointer. Acquire a temporary owner by locking it before inspection.

### 5.9  std::variant and std::get_if

Pages 127 and 128  ·  [Original program](studies/first/Study49.cpp)  ·  [Revised program](studies/change/Study49.cpp)

**1.** Replace the integer with `std::string{"Halt"}`.

```cpp
#include <iostream>
#include <variant>
#include <string>
using Feed = std::variant<int, std::string>;
int main() {
    Feed evt{std::string{"Halt"}};
    if (auto p = std::get_if<int>(&evt))
        std::cout << *p << " cents\n";
    else
        std::cout << std::get<std::string>(evt) << '\n';
}
```

**Revised output**

```text
Halt
```

The integer lookup now returns a null pointer. Since the variant contains the text alternative, the other branch reports the halt without assigning a price to it.

**2.** If the event contains an integer of zero, will the conditional select the numeric branch or the status branch?

Selection depends on the active type. The lookup yields a valid address even when the integer stored at that address is zero.

**Repair to the original program, line 7**

```cpp
    if (auto p = std::get_if<int>(&evt))
```

The variant lookup expects an address. Pass a pointer to the event so the lookup can return a nullable result.

### 5.10  Exception handling with try and catch

Pages 129 and 130  ·  [Original program](studies/first/Study50.cpp)  ·  [Revised program](studies/change/Study50.cpp)

**1.** Pass an empty report by changing both arguments to zero.

```cpp
#include <iostream>
#include <stdexcept>
double avg(int amount, int q) {
    if (q <= 0) throw std::domain_error{"No fills"};
    return double(amount) / q;
}
int main() {
    try {
        std::cout << avg(0, 0) << '\n';
    } catch (const std::domain_error& e) {
        std::cout << e.what() << '\n';
    }
}
```

**Revised output**

```text
No fills
```

The exception interrupts the call before division. Control resumes in the handler, whose message keeps the missing observation distinguishable from a zero price.

**2.** Would the original handler see any failure if the total cost were negative while the filled quantity stayed at four?

The guard tests quantity alone. With a negative cost and four shares the function returns a negative average unless another rule rejects that cost.

**Repair to the original program, line 5**

```cpp
    return double(amount) / q;
```

Check the conversion type before division. The numerator needs floating-point representation to retain a fractional average.

### Chapter 5 review, pages 131 and 132

**1.** Suppose the declaration is `struct Fill { int price, size; };`. Diagnose `Fill f{.size = 8, .price = 101};` and repair it without changing either of the intended field values.

C++20 designated initializers must follow member declaration order. Write `Fill f{.price = 101, .size = 8};`. Both names make the units visible, yet the order still matters. The repaired execution has a total cost of 808 cents.

**2.** Suppose `p` owns a quote through `std::unique_ptr<int>`. What happens to `p` after `auto q = std::move(p);`, and how would you give a report an independent copy of the value instead?

The move transfers ownership to `q` and leaves `p` empty. If both components need independent integers, start with a nonempty `p` and write `auto q = std::make_unique<int>(*p);` instead. Later changes through one pointer will then leave the other integer unchanged.

**3.** The base class declares `virtual int fee() const;`. Its derived class declares `int fee() override;`. Identify the mismatch and explain why it matters when the caller holds a constant reference to the base.

The derived member lacks the trailing `const` qualifier. Declare `int fee() const override;` so its signature matches. The compiler can then verify the override, and a call through the constant base reference can reach the derived implementation at runtime.

## Chapter 6

**Algorithms and ranges**

### 6.1  Member projections in std::ranges::sort

Pages 134 and 135  ·  [Original program](studies/first/Study51.cpp)  ·  [Revised program](studies/change/Study51.cpp)

**1.** Sort by the quantity member `&Fill::q`.

```cpp
#include <iostream>
#include <algorithm>
#include <vector>
struct Fill { int p, q; };
int main() {
    std::vector<Fill> x{{102, 3}, {99, 7}, {101, 2}};
    std::ranges::sort(x, {}, &Fill::q);
    for (auto f : x) std::cout << f.p << '\n';
}
```

**Revised output**

```text
101
102
99
```

The first reported price now belongs to the smallest fill. All three prices survive in a new order because the key changed while each pair of fields stayed together.

**2.** Which quantity belongs to the first record after sorting the original sample by price, and how can it be printed?

The lowest price is 99 and its quantity is seven. Read `x.front().q` after sorting because the whole record moves with its price.

**Repair to the original program, line 7**

```cpp
    std::ranges::sort(x, {}, &Fill::p);
```

The projection must identify a member across many objects. Take the address of the price member within its type.

### 6.2  Stable ordering with std::stable_sort

Pages 136 and 137  ·  [Original program](studies/first/Study52.cpp)  ·  [Revised program](studies/change/Study52.cpp)

**1.** Reverse the minute comparison while keeping the sort stable.

```cpp
#include <iostream>
#include <algorithm>
#include <vector>
struct Tick { int minute, id; };
int main() {
    std::vector<Tick> x{{2, 8}, {1, 4}, {2, 7}};
    std::stable_sort(x.begin(), x.end(),
        [](Tick a, Tick b) {
            return a.minute > b.minute;
        });
    for (auto t : x) std::cout << t.id << '\n';
}
```

**Revised output**

```text
8
7
4
```

Minute two moves ahead of minute one. The two executions in minute two retain the arrival order eight then seven, which would disappear if the desk also sorted on identifier.

**2.** Why would using `<=` in place of `<` make the minute comparator unsuitable for this sorting algorithm?

Equal minutes would compare as preceding one another. The required strict ordering excludes that behavior, including a record comparing before itself.

**Repair to the original program, line 7**

```cpp
    std::stable_sort(x.begin(), x.end(),
```

Supply the iterator to the first record. The range begins with a call to the vector's `begin` method.

### 6.3  Search with lower_bound and upper_bound

Pages 138 and 139  ·  [Original program](studies/first/Study53.cpp)  ·  [Revised program](studies/change/Study53.cpp)

**1.** Use `upper_bound` for the first price strictly above the threshold.

```cpp
#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> p{99, 100, 100, 102};
    auto it = std::ranges::upper_bound(p, 100);
    if (it != p.end()) {
        std::cout << it - p.begin() << '\n';
        std::cout << *it << '\n';
    }
}
```

**Revised output**

```text
3
102
```

Both copies of 100 fall outside the revised condition. The position advances by two and the price moves to 102, exposing the distinction between skipping a value and skipping one row.

**2.** If the minimum eligible price rises to 110, what should appear on the screen with this ladder?

No level qualifies. The search returns the end iterator and the surrounding condition skips both output statements, leaving the screen blank.

**Repair to the original program, line 6**

```cpp
    auto it = std::ranges::lower_bound(p, 100);
```

The search has a range but no threshold. Supply the price whose first eligible position the algorithm must find.

### 6.4  Accumulator types in std::accumulate

Pages 140 and 141  ·  [Original program](studies/first/Study54.cpp)  ·  [Revised program](studies/change/Study54.cpp)

**1.** Replace the starting value with `0.0`.

```cpp
#include <iostream>
#include <numeric>
#include <vector>
int main() {
    std::vector<double> fees{0.75, 0.75, 0.50};
    auto total = std::accumulate(
        fees.begin(), fees.end(), 0.0);
    std::cout << total << '\n';
}
```

**Revised output**

```text
2
```

Each of the three additions to the integer accumulator loses its fraction before the next step begins. With a floating-point accumulator these quarter-cent multiples survive and sum to two cents.

**2.** Which amount would be reported for an empty fee vector with an opening balance of `1.25`?

No elements remain to add to the opening balance. The reduction therefore returns its initial value, preserving all 1.25 cents.

**Repair to the original program, line 7**

```cpp
        fees.begin(), fees.end(), 0);
```

The third argument starts the running sum and determines its type. Restore the intended initial balance.

### 6.5  Inclusive and exclusive prefix scans

Pages 142 and 143  ·  [Original program](studies/first/Study55.cpp)  ·  [Revised program](studies/change/Study55.cpp)

**1.** Use `exclusive_scan` with an initial balance of zero.

```cpp
#include <iostream>
#include <numeric>
#include <vector>
int main() {
    std::vector<int> fills{3, -1, 4};
    std::vector<int> inventory(fills.size());
    std::exclusive_scan(fills.begin(), fills.end(),
                        inventory.begin(), 0);
    for (int x : inventory) std::cout << x << '\n';
}
```

**Revised output**

```text
0
3
2
```

The first output now shows the inventory before any fills. Each later position belongs to the moment just before its own execution, so the final purchase affects none of the displayed rows.

**2.** How would a second purchase of two shares appended to the original sample alter the final inclusive inventory?

The existing path ends at six. Another two-share purchase preserves the earlier positions and adds a fourth observation of eight.

**Repair to the original program, line 6**

```cpp
    std::vector<int> inventory(fills.size());
```

Call the fill vector's length method when allocating the destination, so every running balance has a position.

### 6.6  Differences with std::adjacent_difference

Pages 144 and 145  ·  [Original program](studies/first/Study56.cpp)  ·  [Revised program](studies/change/Study56.cpp)

**1.** Raise the middle price from 103 to 105.

```cpp
#include <iostream>
#include <numeric>
#include <vector>
int main() {
    std::vector<int> p{100, 105, 101};
    std::vector<int> d(p.size());
    std::adjacent_difference(p.begin(), p.end(),
                             d.begin());
    for (int x : d) std::cout << x << '\n';
}
```

**Revised output**

```text
100
5
-4
```

One observation participates in both changes. The increase grows by two and the subsequent decline deepens by two, leaving the net move between the endpoints untouched.

**2.** What does the difference algorithm write when the input contains just one price of 104 cents?

It copies 104 into the first destination position. With no successor to compare, the result contains no actual price change.

**Repair to the original program, line 6**

```cpp
    std::vector<int> d(p.size());
```

The difference series needs one entry per price. Check the spelling of the input vector's size query.

### 6.7  Duplicate removal with unique and erase

Pages 146 and 147  ·  [Original program](studies/first/Study57.cpp)  ·  [Revised program](studies/change/Study57.cpp)

**1.** Insert `std::ranges::sort(p);` before calling `unique`.

```cpp
#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> p{99, 99, 101, 99};
    std::ranges::sort(p);
    auto end = std::unique(p.begin(), p.end());
    p.erase(end, p.end());
    for (int x : p) std::cout << x << '\n';
}
```

**Revised output**

```text
99
101
```

The final return to 99 survives the original procedure because 101 separated the visits. Once sorted, all occurrences of 99 are adjacent and the return disappears from the sequence.

**2.** Why should the program still erase the tail when the logical sequence already ends at the returned iterator?

The vector keeps its old size until erasure. If the code reports every position, it may expose unspecified values beyond the compacted sequence.

**Repair to the original program, line 7**

```cpp
    p.erase(end, p.end());
```

Both boundaries for a range erase must be iterators. Use the past-the-end position for the upper boundary.

### 6.8  Range views with filter and transform

Pages 148 and 149  ·  [Original program](studies/first/Study58.cpp)  ·  [Revised program](studies/change/Study58.cpp)

**1.** Raise the limit to 103 before building the view.

```cpp
#include <iostream>
#include <ranges>
#include <vector>
int main() {
    std::vector<int> p{98, 102, 105};
    int limit{103};
    auto xs = p
        | std::views::filter([limit](int x) {
            return x > limit;
        })
        | std::views::transform([limit](int x) {
            return x - limit;
        });
    for (int x : xs) std::cout << x << '\n';
}
```

**Revised output**

```text
2
```

The middle price drops out and the last contributes two cents. Since the threshold affects both membership and measurement, subtracting three from the old total would give a different answer.

**2.** If every price falls below the threshold, does the transformation produce one zero or an empty output?

The filter admits no element, so the transformation receives no input. With no transformed prices to visit, the output loop runs zero times and prints nothing.

**Repair to the original program, line 8**

```cpp
        | std::views::filter([limit](int x) {
```

The predicate reads the outer price limit. Capture it before constructing the filtered view.

### 6.9  Predicates and std::stable_partition

Pages 150 and 151  ·  [Original program](studies/first/Study59.cpp)  ·  [Revised program](studies/change/Study59.cpp)

**1.** Include flat outcomes with the profitable ones.

```cpp
#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> pnl{-1, 0, 4, -3, 2};
    auto cut = std::stable_partition(
        pnl.begin(), pnl.end(),
        [](int x) { return x >= 0; });
    std::cout << cut - pnl.begin() << '\n';
    for (auto i = pnl.begin(); i != cut; ++i)
        std::cout << *i << '\n';
}
```

**Revised output**

```text
3
0
4
2
```

The group gains one observation while its aggregate profit stays at six. Its first member is now the flat observation, which arrived before either profitable trade.

**2.** Where would the boundary iterator point if each observation represented a loss and the predicate still required positive profit?

No record satisfies the predicate. The boundary coincides with the beginning, so its distance from the beginning is zero and no winners print.

**Repair to the original program, line 6**

```cpp
    auto cut = std::stable_partition(
```

Look for `stable_partition` in the algorithm header. Its returned iterator separates accepted outcomes from the rest.

### 6.10  Rank selection with std::nth_element

Pages 152 and 153  ·  [Original program](studies/first/Study60.cpp)  ·  [Revised program](studies/change/Study60.cpp)

**1.** Move from index two to index three.

```cpp
#include <iostream>
#include <algorithm>
#include <vector>
int main() {
    std::vector<int> loss{8, 2, 11, 3, 6};
    auto rank = loss.begin() + 3;
    std::nth_element(loss.begin(), rank, loss.end());
    std::cout << *rank << '\n';
}
```

**Revised output**

```text
8
```

The third-smallest loss is the median of these five observations. One step to the right selects eight, the fourth-smallest loss, without asserting any particular order for its neighbors.

**2.** Could an analyst use the element immediately before the selected median as a guaranteed second-smallest loss?

No. The earlier partition contains the smaller observations, but their relative order is unspecified. Select the second rank separately if its value matters.

**Repair to the original program, line 6**

```cpp
    auto rank = loss.begin() + 2;
```

Start the rank calculation with the iterator returned by `begin`, then advance by the zero-based rank.

### Chapter 6 review, pages 154 and 155

**1.** The ascending ladder contains `{97, 99, 99, 101, 105}`. Find the zero-based positions supplied by lower and upper bounds for 99 and compute how many levels carry that price.

The lower bound points to index one and the upper bound points to index three. Subtract the first iterator from the second to get two occurrences. That interval contains both equal prices and excludes the first strictly greater price.

**2.** The charges are `{0.25, 0.75, 1.50}` in cents. Compare `std::accumulate` with initial values `0` and `0.0`. Explain which steps lose value before the program prints anything.

The integer accumulator returns to zero after each of the first two additions, then retains one from the last charge. By comparison, the floating-point accumulator progresses through 0.25, 1.00 and 2.50. Its final total includes every fraction in this example.

**3.** Three signed fills arrive as `{5, -2, 4}` with opening inventory zero. Write the two inventory sequences produced by inclusive and exclusive scans and identify which sequence belongs to the instant before each fill.

The inclusive path is five, three, seven. By comparison, the exclusive path starts with zero and continues with five and three. Each exclusive value omits the current fill, so it represents the balance available just before that execution changes inventory.

## Chapter 7

**Templates and numeric operations**

### 7.1  Function template argument deduction

Pages 157 and 158  ·  [Original program](studies/first/Study61.cpp)  ·  [Revised program](studies/change/Study61.cpp)

**1.** Pass both prices as decimal literals.

```cpp
#include <iostream>
template<class T>
T half_spread(T bid, T ask) {
    return (ask - bid) / 2;
}
int main() {
    std::cout << half_spread(100.0, 103.0) << '\n';
}
```

**Revised output**

```text
1.5
```

With integer arguments the division loses the half cent before returning. Decimal arguments give the compiler a type that can represent 1.5 cents.

**2.** What happens to the integer half-spread when a crossed quote produces a difference of minus three cents?

Integer division truncates toward zero. Minus three divided by two produces minus one, while a fractional representation would retain minus one and a half.

**Repair to the original program, line 7**

```cpp
    std::cout << half_spread(100, 103) << '\n';
```

Both parameters use the same type variable. Supply two whole prices or two floating-point prices so deduction agrees.

### 7.2  Non-type parameters and static_assert

Pages 159 and 160  ·  [Original program](studies/first/Study62.cpp)  ·  [Revised program](studies/change/Study62.cpp)

**1.** Instantiate the function with four observations.

```cpp
#include <iostream>
#include <array>
#include <cstddef>
template<std::size_t N>
double mean(const std::array<int, 4>& p) {
    static_assert(N > 0 && N <= 4);
    double total{};
    for (auto i = 4 - N; i < 4; ++i)
        total += p[i];
    return total / N;
}
int main() {
    std::array<int, 4> p{94, 98, 102, 106};
    std::cout << mean<4>(p) << '\n';
}
```

**Revised output**

```text
100
```

The two most recent observations average 104. Extend the window to include the earlier part of the rise and the estimate falls to 100.

**2.** Which observations enter `mean<3>(p)` with the original four prices, and what average should the report show?

The first included index is one. Prices 98, 102 and 106 total 306, yielding an average of 102 across the three observations.

**Repair to the original program, line 14**

```cpp
    std::cout << mean<2>(p) << '\n';
```

The fixed buffer has four elements. Select a positive window that satisfies the compile-time bound.

### 7.3  Concepts and constrained overloads

Pages 161 and 162  ·  [Original program](studies/first/Study63.cpp)  ·  [Revised program](studies/change/Study63.cpp)

**1.** Make the argument a floating-point literal by adding `.0`.

```cpp
#include <iostream>
#include <concepts>
template<std::integral T>
double dollars(T cents) { return cents / 100.0; }
template<std::floating_point T>
double dollars(T value) { return value; }
int main() {
    std::cout << dollars(350.0) << '\n';
}
```

**Revised output**

```text
350
```

Integer inputs undergo division by 100. Decimal inputs keep their supplied amount, exposing a unit mismatch that a type constraint alone cannot prevent.

**2.** Would the integral overload also accept a Boolean expression, and what price would a true value produce?

The integral concept includes Boolean types. Here true converts to one in this calculation, so the resulting price is one cent.

**Repair to the original program, line 8**

```cpp
    std::cout << dollars(350) << '\n';
```

Neither numeric constraint accepts a quoted string. Supply an integer for cents or a decimal literal for dollars.

### 7.4  if constexpr and signedness traits

Pages 163 and 164  ·  [Original program](studies/first/Study64.cpp)  ·  [Revised program](studies/change/Study64.cpp)

**1.** Append the suffix `u` to the argument.

```cpp
#include <iostream>
#include <type_traits>
template<class T>
void describe(T x) {
    if constexpr (std::is_signed_v<T>)
        std::cout << "signed ";
    else
        std::cout << "unsigned ";
    std::cout << x << '\n';
}
int main() {
    describe(12u);
}
```

**Revised output**

```text
unsigned 12
```

Both values print as twelve. The type changes from signed to unsigned, which matters if a later subtraction should describe a negative position.

**2.** What label would the function print for a signed integer whose current value happens to be zero?

Signedness belongs to the type and does not change with the value. The integer zero therefore appears with the signed label.

**Repair to the original program, line 12**

```cpp
    describe(12);
```

Type deduction needs an argument. Pass the count whose signedness the reporting function should inspect.

### 7.5  Parameter packs and fold expressions

Pages 165 and 166  ·  [Original program](studies/first/Study65.cpp)  ·  [Revised program](studies/change/Study65.cpp)

**1.** Add a four-cent rebate as a negative final argument.

```cpp
#include <iostream>
template<class... T>
auto bill(T... amounts) {
    return (0 + ... + amounts);
}
int main() {
    std::cout << bill(12, 3, 2, -4) << '\n';
}
```

**Revised output**

```text
13
```

The initial zero gives the fold a starting balance even when there are no arguments. With four arguments the last addition reduces the original seventeen-cent bill to thirteen.

**2.** What number should the bill function produce if a caller supplies no fees and no rebates?

With an empty argument pack, the fold retains its explicit initial value. The function therefore returns integer zero without performing an addition.

**Repair to the original program, line 3**

```cpp
auto bill(T... amounts) {
```

Mark the function parameters as a pack as well as the template types. The fold needs multiple amounts.

### 7.6  User-defined integer literals

Pages 167 and 168  ·  [Original program](studies/first/Study66.cpp)  ·  [Revised program](studies/change/Study66.cpp)

**1.** Change the literal to five lots.

```cpp
#include <iostream>
constexpr unsigned long long operator""_lots(
    unsigned long long n) {
    return 100 * n;
}
int main() {
    constexpr auto size = 5_lots;
    std::cout << size << " shares\n";
}
```

**Revised output**

```text
500 shares
```

The compiler can evaluate the conversion while initializing `size`. Two more lots add two hundred shares because the conversion factor belongs to the suffix definition.

**2.** Which value would `2_lots + 3_lots` produce, and what unit does the addition operate on here?

Each suffix converts its own literal to shares. The addition then combines 200 and 300 shares, producing the integer 500.

**Repair to the original program, line 7**

```cpp
    constexpr auto size = 3_lots;
```

The suffix on the literal must match the declared operator name, including the final plural letter.

### 7.7  Signedness and std::cmp_less

Pages 169 and 170  ·  [Original program](studies/first/Study67.cpp)  ·  [Revised program](studies/change/Study67.cpp)

**1.** Convert the correction to unsigned before passing it to the helper.

```cpp
#include <iostream>
#include <utility>
int main() {
    int correction{-1};
    unsigned capacity{10};
    bool less = std::cmp_less(
            static_cast<unsigned>(correction), capacity);
    std::cout << std::boolalpha << less << '\n';
}
```

**Revised output**

```text
false
```

The helper first sees minus one and compares it with ten as intended. After the explicit conversion it receives the largest unsigned value of that type, too late to recover the original sign.

**2.** Suppose the signed correction equals positive ten. Does the comparison return true when capacity is also ten?

Equal amounts fail a strict less-than comparison. The helper resolves the different integer types without changing the boundary from exclusive to inclusive.

**Repair to the original program, line 6**

```cpp
    bool less = std::cmp_less(correction, capacity);
```

The comparison helper belongs to the standard namespace. Use its scope separator before the helper name.

### 7.8  std::round and std::floor

Pages 171 and 172  ·  [Original program](studies/first/Study68.cpp)  ·  [Revised program](studies/change/Study68.cpp)

**1.** Use `floor` to choose the tick at or below the quote.

```cpp
#include <iostream>
#include <cmath>
int main() {
    double price{103}, tick{5};
    auto n = std::floor(price / tick);
    std::cout << n * tick << '\n';
}
```

**Revised output**

```text
100
```

The nearest tick is 105 because it sits two cents away. If the desk cannot round upward, the eligible tick falls to 100.

**2.** How does the nearest-tick function handle a positive value halfway between two ticks, such as 102.5 cents?

The ratio is 20.5 ticks. Halfway cases round away from zero, so the function chooses 21 ticks or 105 cents.

**Repair to the original program, line 5**

```cpp
    auto n = std::round(price / tick);
```

Choose namespace qualification for the rounding function. Member access would require a numeric object with that method.

### 7.9  NaN and std::isfinite

Pages 173 and 174  ·  [Original program](studies/first/Study69.cpp)  ·  [Revised program](studies/change/Study69.cpp)

**1.** Replace the missing marker with a genuine zero.

```cpp
#include <iostream>
#include <cmath>
#include <limits>
int main() {
    double p = 0.0;
    if (std::isfinite(p))
        std::cout << p << '\n';
    else
        std::cout << "No observation\n";
}
```

**Revised output**

```text
0
```

Zero is finite and reaches the numeric branch. Instruments that require positive prices need a separate check.

**2.** Which output would a positive infinity produce, and can the report distinguish it from the original missing marker?

Positive infinity fails the same finite-value test as NaN. Both take the fallback branch, so the printed message cannot identify the cause.

**Repair to the original program, line 5**

```cpp
    double p = std::numeric_limits<double>::quiet_NaN();
```

The missing-value factory is a function. Call it before assigning the resulting floating-point marker.

### 7.10  Absolute tolerances with std::abs

Pages 175 and 176  ·  [Original program](studies/first/Study70.cpp)  ·  [Revised program](studies/change/Study70.cpp)

**1.** Tighten the tolerance to one sixteenth of a cent, `0.0625`.

```cpp
#include <iostream>
#include <cmath>
int main() {
    double recorded{101.125}, expected{101};
    double tolerance{0.0625};
    bool close = std::abs(recorded - expected)
                 <= tolerance;
    std::cout << std::boolalpha << close << '\n';
}
```

**Revised output**

```text
false
```

The discrepancy stays at one eighth of a cent. Once the tolerance falls below that difference, the record fails even though neither amount changed.

**2.** Would the original tolerance test accept a recorded value one quarter cent below the expected price?

Yes. The absolute difference removes the sign, and equality at the quarter-cent boundary passes the inclusive comparison in the original version.

**Repair to the original program, line 6**

```cpp
    bool close = std::abs(recorded - expected)
```

This tolerance check yields a logical outcome. Restore the correct Boolean type at the start of the declaration.

### Chapter 7 review, pages 177 and 178

**1.** Suppose `template<class T> T delta(T x, T y)` returns `y - x`. Explain why `delta(100, 101.5)` fails deduction and give two ways to obtain the intended fractional change.

The first argument suggests `int` and the second suggests `double` for the same parameter. Use `delta(100.0, 101.5)` so both suggest the same type, or select `delta<double>(100, 101.5)` and allow conversion of the integer. Both calculations produce 1.5.

**2.** The compile-time window length `N` selects observations from a fixed five-element buffer. Write a constant assertion excluding an empty or oversized window. Which of the lengths zero, three and six can compile?

Place `static_assert(N > 0 && N <= 5);` inside the template. Three satisfies both requirements. Zero fails the positive-length condition and six exceeds the buffer. Each invalid instantiation fails before execution, keeping the later indexing within the declared window.

**3.** The tick size is five cents and a model reports 112.9 cents. Compare `std::floor(price / tick) * tick` with the same expression using `std::round`. Which rule respects a hard maximum equal to the model price?

Expressed in ticks, the estimate is 22.58. Its floor gives 22 ticks or 110 cents, while nearest rounding gives 23 ticks or 115 cents. Of these prices, 110 respects the maximum because it stays below 112.9 cents.

## Chapter 8

**Time, I/O and concurrency**

### 8.1  Time units and duration_cast

Pages 180 and 181  ·  [Original program](studies/first/Study71.cpp)  ·  [Revised program](studies/change/Study71.cpp)

**1.** Convert to microseconds instead of whole seconds.

```cpp
#include <iostream>
#include <chrono>
using namespace std::chrono;
int main() {
    milliseconds delay{1650};
    auto interval = duration_cast<microseconds>(delay);
    std::cout << interval.count() << '\n';
}
```

**Revised output**

```text
1650000
```

The integral seconds count drops the final 650 milliseconds. Microseconds preserve the whole interval at a finer scale, so the two displayed counts cannot be compared without their units.

**2.** Can the original duration still supply 1,650 milliseconds after the program creates a coarser interval for display?

The conversion constructs a separate result and leaves `delay` unchanged. Its own count remains 1,650 in the original millisecond unit.

**Repair to the original program, line 7**

```cpp
    std::cout << interval.count() << '\n';
```

Obtain the duration's numerical count by invoking its method before sending the value to the output stream.

### 8.2  Date validation with year_month_day

Pages 182 and 183  ·  [Original program](studies/first/Study72.cpp)  ·  [Revised program](studies/change/Study72.cpp)

**1.** Move the same month and day to 2025.

```cpp
#include <iostream>
#include <chrono>
using namespace std::chrono;
int main() {
    auto date = year{2025} / February / day{29};
    std::cout << std::boolalpha << date.ok() << '\n';
}
```

**Revised output**

```text
false
```

February has a twenty-ninth day in 2024 and ends one day earlier in 2025. Even a valid calendar date still needs an exchange calendar to determine whether trading occurred.

**2.** Does a successful date check establish that the exchange held a regular session on that particular day?

Calendar validity confirms the day exists. The example contains no venue schedule, so it cannot identify closures, holidays or shortened sessions.

**Repair to the original program, line 3**

```cpp
using namespace std::chrono;
```

The calendar namespace sits inside the standard namespace. Two colons separate those levels of the path.

### 8.3  Binary literals and std::bitset

Pages 184 and 185  ·  [Original program](studies/first/Study73.cpp)  ·  [Revised program](studies/change/Study73.cpp)

**1.** Clear the halt bit by setting the literal to `0b001`.

```cpp
#include <iostream>
#include <bitset>
int main() {
    std::bitset<3> flags{0b001};
    std::cout << flags << '\n';
    std::cout << flags.test(2) << '\n';
}
```

**Revised output**

```text
001
0
```

The quote bit remains set. What changes is the high bit inspected by the test. Its value is independent of the number of other flags present.

**2.** Which three-digit pattern results if the trade flag is also set in the original message?

The middle bit changes from zero to one. That gives the pattern `111`, and the halt test still succeeds because bit two remains set.

**Repair to the original program, line 6**

```cpp
    std::cout << flags.test(2) << '\n';
```

The flag test needs a position. Supply index two for the third bit counted from the right.

### 8.4  Bitwise operations and std::popcount

Pages 186 and 187  ·  [Original program](studies/first/Study74.cpp)  ·  [Revised program](studies/change/Study74.cpp)

**1.** Replace the intersection `&` with the union `|`.

```cpp
#include <iostream>
#include <bit>
int main() {
    unsigned bids{0b1101}, asks{0b0111};
    auto venues = bids | asks;
    std::cout << std::popcount(venues) << '\n';
}
```

**Revised output**

```text
4
```

Two venues report both sides, while four supply at least one side. The larger count measures coverage across either side and cannot stand in for the number of two-sided quotes.

**2.** If every ask disappears, how many venues still qualify for the original count of two-sided quotes?

Without asks the mask has no set bits. Its intersection with any bid mask is zero, so the population count is zero.

**Repair to the original program, line 6**

```cpp
    std::cout << std::popcount(venues) << '\n';
```

Population counting requires an unsigned integer. Preserve the mask's existing unsigned type instead of converting it to signed.

### 8.5  Path composition with std::filesystem

Pages 188 and 189  ·  [Original program](studies/first/Study75.cpp)  ·  [Revised program](studies/change/Study75.cpp)

**1.** Append a compression extension to the filename.

```cpp
#include <iostream>
#include <filesystem>
namespace fs = std::filesystem;
int main() {
    fs::path folder{"quotes"};
    auto file = folder / "XYZ.csv.gz";
    std::cout << file.stem().string() << '\n';
    std::cout << file.extension().string() << '\n';
}
```

**Revised output**

```text
XYZ.csv
.gz
```

The final extension becomes `.gz` while `.csv` stays inside the stem. Software that chooses a reader by extension will encounter compression before it sees the table format.

**2.** Must the quotes directory already exist before the program can print the stem and extension of this path?

No. These operations manipulate the path's components in memory. They do not attempt to open the directory or inspect the named file.

**Repair to the original program, line 7**

```cpp
    std::cout << file.stem().string() << '\n';
```

Call the path's stem method before requesting a string representation of its returned path component.

### 8.6  Integer parsing with std::from_chars

Pages 190 and 191  ·  [Original program](studies/first/Study76.cpp)  ·  [Revised program](studies/change/Study76.cpp)

**1.** Remove the unit suffix from the input.

```cpp
#include <iostream>
#include <charconv>
#include <string>
int main() {
    std::string raw{"120"};
    auto begin = raw.data();
    auto end = begin + raw.size();
    int q{};
    auto [ptr, ec] = std::from_chars(begin, end, q);
    if (ec == std::errc{})
        std::cout << q << ' ' << (ptr == end) << '\n';
}
```

**Revised output**

```text
120 1
```

Both reads recover 120. The end check turns true once there are no trailing characters, which matters when a field must contain a complete numeric token.

**2.** Which output would the original program produce if the input began with letters and ended with digits?

No leading integer can be parsed. The conversion reports an error, and the condition guarding both printed fields prevents any output.

**Repair to the original program, line 9**

```cpp
    auto [ptr, ec] = std::from_chars(begin, end, q);
```

The destination argument receives the parsed integer through a reference. Supply the integer variable itself rather than its address.

### 8.7  std::async and future results

Pages 192 and 193  ·  [Original program](studies/first/Study77.cpp)  ·  [Revised program](studies/change/Study77.cpp)

**1.** Pass eleven shares to the task.

```cpp
#include <iostream>
#include <future>
int charge(int q) { return q * 2; }
int main() {
    auto job = std::async(
        std::launch::async, charge, 11);
    int fixed{5};
    std::cout << fixed + job.get() << '\n';
    std::cout << job.valid() << '\n';
}
```

**Revised output**

```text
27
0
```

The total increases by six cents while the fixed charge stays at five. Meanwhile the validity check still shows zero because a future consumed by `get` has no further result to supply.

**2.** If the worker throws an exception while computing the variable charge, where would the caller encounter it?

The shared state stores the failure. When the caller requests the result, `job.get()` rethrows the exception. Place a handler around that operation.

**Repair to the original program, line 6**

```cpp
        std::launch::async, charge, 8);
```

The worker function expects a quantity. Place that argument after the callable in the asynchronous launch.

### 8.8  Lambda captures and thread joining

Pages 194 and 195  ·  [Original program](studies/first/Study78.cpp)  ·  [Revised program](studies/change/Study78.cpp)

**1.** Change the initial size to five while keeping the later assignment at seven.

```cpp
#include <iostream>
#include <thread>
int main() {
    int amount{};
    int size{5};
    std::thread worker([&amount, size] {
        amount = size * 100;
    });
    size = 7;
    worker.join();
    std::cout << amount << ' ' << size << '\n';
}
```

**Revised output**

```text
500 7
```

The worker captured a copy of the initial size when its callable was built. Since the later assignment changes the main thread's own value, either thread can run first without affecting the output.

**2.** Would the amount be safe to read before the join just because the worker performs a single assignment?

No. The ordinary read could conflict with the worker's write. With the join in place, the worker finishes before the caller accesses the amount.

**Repair to the original program, line 6**

```cpp
    std::thread worker([&amount, size] {
```

The worker must write the caller's amount. Capture that variable by reference while keeping the input size by value.

### 8.9  Atomic updates with fetch_add

Pages 196 and 197  ·  [Original program](studies/first/Study79.cpp)  ·  [Revised program](studies/change/Study79.cpp)

**1.** Give the second reader nine messages.

```cpp
#include <iostream>
#include <atomic>
#include <thread>
int main() {
    std::atomic<int> count{0};
    auto add = [&count](int n) {
        count.fetch_add(n);
    };
    std::jthread a(add, 4), b(add, 9);
    a.join();
    b.join();
    std::cout << count.load() << '\n';
}
```

**Revised output**

```text
13
```

Both increments survive whichever worker runs first. The two additional messages show up in the final count because neither worker can overwrite the other's increment with a stale total.

**2.** Could a reader know which worker contributed first by looking at the final count of eleven?

Both possible orders produce eleven. Atomic addition protects the increments, but the final total contains no record of their order.

**Repair to the original program, line 7**

```cpp
        count.fetch_add(n);
```

Each worker contributes a batch. Pass its size to the atomic addition so the counter knows the increment.

### 8.10  Mutex protection with std::scoped_lock

Pages 198 and 199  ·  [Original program](studies/first/Study80.cpp)  ·  [Revised program](studies/change/Study80.cpp)

**1.** Reduce the second quantity to one share.

```cpp
#include <iostream>
#include <mutex>
#include <thread>
int main() {
    std::mutex guard;
    int cost{}, volume{};
    auto add = [&](int p, int q) {
        std::scoped_lock hold{guard};
        cost += p * q;
        volume += q;
    };
    std::jthread a(add, 100, 2), b(add, 106, 1);
    a.join();
    b.join();
    std::cout << double(cost) / volume << '\n';
}
```

**Revised output**

```text
102
```

The dearer fill now contributes one third of the volume instead of two thirds. Both versions use the same synchronization, so the lower average reflects the changed weights.

**2.** How would the original calculation fail if both workers contributed zero shares, despite the mutex protecting every update?

No positive volume would be available for the average. Check the combined quantity before division because locking preserves consistency without guaranteeing a valid denominator.

**Repair to the original program, line 8**

```cpp
        std::scoped_lock hold{guard};
```

Mutexes cannot be copied. Construct a scoped guard that locks the existing shared mutex for both updates.

### Chapter 8 review, pages 200 and 201

**1.** The feed reports a delay of 2,750 milliseconds. Predict the integer counts after conversion to whole seconds and microseconds. Which one can be converted back without losing a fraction of the delay?

Whole seconds give two, omitting 750 milliseconds. Microseconds give 2,750,000, which converts back to 2,750 milliseconds if the destination can represent the count. The coarser conversion loses the remainder before any later change of display units.

**2.** One worker captures `[&amount, size]` when `size` is six. It writes `amount = size * 50;` while the caller later sets its own size to eight. What must precede the read, and which amount should appear?

Join the worker before reading the shared amount. Its closure owns a copy of the initial six, so the result is 300. The caller's later assignment affects a separate size variable and cannot change the multiplication inside this worker.

**3.** Two threads add price times quantity and share count to the same two totals. Explain where to place a scoped lock so a concurrent report cannot see the cost of a fill without its shares.

Acquire the same mutex before either update and keep its guard alive through both additions. Every reader needing a consistent pair must acquire that mutex while copying both totals. Separate locking around each assignment would let a report observe the intermediate state.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  9.2 Typed input and stream failure

Exercise on page 204  ·  Solution on page 226

Run `input.cpp` with `XYZ -4 100`. Will the program reject the record? Explain how the desk should interpret the result.

The input operator accepts a signed integer. With four shares at 100 cents and a negative sign, the program prints `XYZ costs -400 cents`. Check whether a negative quantity denotes a sale. If the file records the side separately and requires positive sizes, reject this row before calculating its cost.

```cpp
1LL * quantity * price
```

### Exercise 2  9.3 Boolean and conditional expressions

Exercise on page 206  ·  Solution on page 226

Try a sale of 500 shares and another of 501 in `side.cpp`. Predict the output and exit status of each run, then express the permitted quantity range as one condition.

With a valid side and price, 500 passes and prints `-500` with status 0. The next share takes the quantity above the limit, so 501 prints `Review size` and exits with status 2. Join the two comparisons as shown. If we chained those inequalities, the second comparison would take a Boolean result on its left.

```cpp
quantity >= 1 && quantity <= 500
```

### Exercise 3  9.4 Loop bounds and counter updates

Exercise on page 207  ·  Solution on page 227

Raise the limit in `batches.cpp` to 20 shares. List the message sizes for all 41 shares and explain what a zero limit would do.

Replace the declaration of `sent` inside the loop. The successive balances are 41, 21, 1 and 0, so the messages carry 20, 20 and 1 shares. With a zero limit, every subtraction leaves 41 and the loop makes no progress. Reject that limit before starting.

```cpp
int sent = std::min(left, 20);
```

### Exercise 4  9.5 Functions and reference parameters

Exercise on page 208  ·  Solution on page 227

Replace the second call in `function.cpp` with a request for zero shares. Predict all three numbers printed by the program.

The first call takes ten of the 41 shares. On the second call, `limit <= 0` causes an immediate return before the subtraction through the reference. The program prints `10 0 31`.

```cpp
int second = take(balance, 0);
```

### Exercise 5  9.6 Vectors, arrays and indexed access

Exercise on page 210  ·  Solution on page 227

Use a range loop to add one share to each element of `sizes` in `series.cpp` before the sum. Which printed fields change?

Insert the loop before `int sum{};`. Each reference denotes a stored element. Five increments raise the total from 41 to 46, and the last element rises from one to two. The count and the second limit stay fixed. Expect `5 46 2 20`.

```cpp
for (int& q : sizes) ++q;
```

### Exercise 6  9.10 Optional results and exceptions

Exercise on page 215  ·  Solution on page 228

Revise `average` in `absence.cpp` to distinguish zero cost on zero shares from nonzero cost on zero shares. Try `average(100, 0)` inside the existing handler.

The guard belongs before the return of `std::nullopt`. With `(0, 0)` we still have an absent price. If the cost reaches 100 on zero shares, the handler prints `Cost without shares`. Neither case reaches the division.

```cpp
if (q == 0 && cost != 0)
    throw std::invalid_argument{
        "Cost without shares"};
```

### Exercise 7  9.12 Constrained templates and lambdas

Exercise on page 217  ·  Solution on page 228

Find the smallest and largest quantities in `filter.cpp` while retaining arrival order in `q`. Check that the original first element survives.

Replace the sort and final print statement with these lines. Once sorted, the copy begins with 4 and ends with 12. The original still begins with 10, so the final line reads `4 12 10`. Two quantities still meet the threshold.

```cpp
auto copy = q;
std::ranges::sort(copy);
std::cout << copy.front() << ' '
          << copy.back() << ' ' << q.front();
```

### Exercise 8  9.13 Abstract classes and virtual functions

Exercise on page 219  ·  Solution on page 228

Use `fee.cpp` to compare the cost of one purchase of 15 shares with three separate purchases of five shares. Apply each fee to each purchase.

Append these lines in `main` after the two calls to `show`. One purchase costs 20 cents on the flat schedule and 30 on the variable schedule. Three purchases cost 60 and 30 cents. The variable fee follows total volume while the flat fee counts purchases.

```cpp
std::cout << 3 * f.cost(5) << '\n';
std::cout << 3 * v.cost(5) << '\n';
```

### Exercise 9  9.15 Structured bindings and set insertion

Exercise on page 221  ·  Solution on page 229

Reconstruct the amount and volume in `vwap.cpp` from the three fills. Predict the display and explain which trades the average represents.

The fills cost 400, 515 and 103 cents. Divide their sum of 1,018 cents by ten shares. The conversion before division preserves the fraction, and fixed notation with two decimal places gives `101.80`. This average covers the buyer's own executions. The market average would include other participants' trades.

```cpp
static_cast<double>(1018) / 10
```

### Exercise 10  9.17 constexpr functions and static_assert

Exercise on page 224  ·  Solution on page 229

Set the second price in `shortfall.cpp` to 2502. Explain why the old assertion fails, then repair it and check the printed result.

Replace the declaration and assertion in `main`. The first forty shares save two cents each while the next sixty trade at the reference price. Add two charges of ten cents to minus eighty and the cost comes to minus sixty cents. Once the assertion reflects that saving, the program compiles and prints `-60`.

```cpp
constexpr std::array fills{
    Trade{40, 2500}, Trade{60, 2502}};
static_assert(cost(fills) == -60);
```
