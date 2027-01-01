# Java | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 195 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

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

**Variables, literals and operators**

### 1.1  String literals and System.out.println

Pages 19 and 20  ·  [Original program](studies/first/Study01.java)  ·  [Revised program](studies/change/Study01.java)

**1.** Remove both quotation marks and leave the arithmetic intact.

```java
public class Study01 {
  public static void main(String[] args) {
    System.out.println(40 * 25);
  }
}
```

**Revised output**

```text
1000
```

The first line labels a calculation. Once the quotes disappear, Java evaluates the expression before it hands the result to `println`.

**2.** If you write two consecutive calls to `println` with the same quoted calculation, how many lines will appear?

Each call writes its argument and then a line separator. Two executions of the statement give two lines containing the same text.

**Repair to the original program, line 3**

```java
    System.out.println("40 * 25");
```

Place the opening quote right after the parenthesis. The comma suggests an empty argument before the calculation label.

### 1.2  int declarations and value assignment

Pages 21 and 22  ·  [Original program](studies/first/Study02.java)  ·  [Revised program](studies/change/Study02.java)

**1.** Keep the saved quote where it is. Print `bid` at the end instead.

```java
public class Study02 {
  public static void main(String[] args) {
    int bid = 2500;
    int saved = bid;
    bid = 2501;
    System.out.println(bid);
  }
}
```

**Revised output**

```text
2501
```

Before the update the saved bid stood at 2,500 cents. Here `bid` at the end reveals the next quote, one cent higher.

**2.** Suppose another instruction sets `saved = bid;` after the bid rises. Which earlier price can the program still recover?

Neither variable now retains the original 2,500 cents. Both contain 2,501 because the second assignment overwrote the last saved copy.

**Repair to the original program, line 6**

```java
    System.out.println(saved);
```

Restore the left parenthesis before `saved` so the print method receives the archived bid.

### 1.3  Line comments with //

Pages 23 and 24  ·  [Original program](studies/first/Study03.java)  ·  [Revised program](studies/change/Study03.java)

**1.** Remove the two slashes before the fee deduction.

```java
public class Study03 {
  public static void main(String[] args) {
    int cash = 1000;
    cash = cash - 5;
    System.out.println(cash);
  }
}
```

**Revised output**

```text
995
```

The account starts with 1,000 cents either way. Once the deduction becomes executable, the assignment stores five cents less before the balance is printed.

**2.** What happens if the text `// fee` follows the cash declaration on the same line, after its semicolon?

Java treats the declaration as complete before it reaches the comment. The balance remains initialized to one thousand and the label adds no deduction.

**Repair to the original program, line 3**

```java
    int cash = 1000;
```

Finish the cash declaration with a semicolon. The comment on the following line cannot terminate executable code.

### 1.4  Operator precedence and parentheses

Pages 25 and 26  ·  [Original program](studies/first/Study04.java)  ·  [Revised program](studies/change/Study04.java)

**1.** Put parentheses around `price - 2` to charge two cents per share.

```java
public class Study04 {
  public static void main(String[] args) {
    int shares = 10;
    int price = 25;
    System.out.println(shares * (price - 2));
  }
}
```

**Revised output**

```text
230
```

The first calculation subtracts two cents from the whole sale. Ten deductions cost twenty cents, which accounts for the eighteen-cent difference.

**2.** Where would you place a fixed three-cent credit if it should apply once after deducting the original fee?

Write `shares * price - 2 + 3`. Multiplication finishes first, then subtraction and addition apply once each to the whole amount.

**Repair to the original program, line 3**

```java
    int shares = 10;
```

Use an equals sign to initialize the share count. The colon has no assignment role in this declaration.

### 1.5  Integer division and remainder

Pages 27 and 28  ·  [Original program](studies/first/Study05.java)  ·  [Revised program](studies/change/Study05.java)

**1.** Replace division by the remainder operator.

```java
public class Study05 {
  public static void main(String[] args) {
    int shares = 243;
    int lot = 50;
    System.out.println(shares % lot);
  }
}
```

**Revised output**

```text
43
```

Four lots absorb 200 shares. The remaining 43 are a quantity of shares, so labeling the second result as a lot count would misstate the position.

**2.** How can the desk reconstruct the original 243 shares if it has kept both the quotient and the remainder?

Multiply the four complete lots by fifty and add the remaining forty-three. This reconstruction also checks that the remainder is below one lot.

**Repair to the original program, line 4**

```java
    int lot = 50;
```

Put the lot size after the assignment sign. Remove the comma before fifty.

### 1.6  Casts to double before division

Pages 29 and 30  ·  [Original program](studies/first/Study06.java)  ·  [Revised program](studies/change/Study06.java)

**1.** Convert `fills` to a double before dividing.

```java
public class Study06 {
  public static void main(String[] args) {
    int fills = 3, orders = 8;
    double rate = (double) fills / orders;
    System.out.println(rate);
  }
}
```

**Revised output**

```text
0.375
```

Since three is smaller than eight, integer division gives zero. Once the numerator has a floating-point type, the quotient retains the fractional fill rate.

**2.** Would `(double) (fills / orders)` preserve the original three-eighths fill rate when both variables are integers?

No. Parentheses force integer division before the conversion, leaving zero for the cast. Convert an operand before asking Java to divide.

**Repair to the original program, line 5**

```java
    System.out.println(rate);
```

Close the call around `rate` before the statement ends. The division used to calculate it needs no change.

### 1.7  Integer overflow and long literals

Pages 31 and 32  ·  [Original program](studies/first/Study07.java)  ·  [Revised program](studies/change/Study07.java)

**1.** Append `L` to the first factor without changing the destination type.

```java
public class Study07 {
  public static void main(String[] args) {
    long cash = 100_000L * 30_000;
    System.out.println(cash);
  }
}
```

**Revised output**

```text
3000000000
```

Three billion exceeds the positive range of a signed 32-bit integer. The original expression overflows before assignment, whereas the widened product fits.

**2.** If the factors are swapped, does `30_000L * 100_000` preserve the same width as the revised expression?

Yes. Either operand can supply the wider integer type. Java promotes the other operand before computing the same three-billion product.

**Repair to the original program, line 3**

```java
    long cash = 100_000 * 30_000;
```

Numeric underscores improve readability but have no effect on statement boundaries. Terminate the product with a semicolon.

### 1.8  String concatenation with +

Pages 33 and 34  ·  [Original program](studies/first/Study08.java)  ·  [Revised program](studies/change/Study08.java)

**1.** Group the two quantities in parentheses before joining them to the label.

```java
public class Study08 {
  public static void main(String[] args) {
    int a = 40, b = 60;
    System.out.println("Shares " + (a + b));
  }
}
```

**Revised output**

```text
Shares 100
```

After the label, 40 and 60 were appended as successive digits. Parentheses complete the sum first, so the text now ends in the actual position.

**2.** Consider `a + b + " shares"` with the original quantities. Will both numbers join the text as separate digits?

Both operands of the first addition are integers. Their sum becomes one hundred before the suffix joins it, producing `100 shares`.

**Repair to the original program, line 4**

```java
    System.out.println("Shares " + a + b);
```

Drop the comma ahead of the label. The concatenation forms one argument for the output method.

### 1.9  Numeric promotion of char values

Pages 35 and 36  ·  [Original program](studies/first/Study09.java)  ·  [Revised program](studies/change/Study09.java)

**1.** Replace the final integer with a string containing the digit one.

```java
public class Study09 {
  public static void main(String[] args) {
    char level = '1';
    System.out.println(level + "1");
  }
}
```

**Revised output**

```text
11
```

The character representing one has numeric code 49. Arithmetic adds one to that code, while concatenation places two visible digits together.

**2.** What would `level - '0'` return for the given character, and why is this useful when reading a digit?

Both characters promote to integers. Their codes differ by one, so subtraction recovers the digit's numeric value after the input has been checked.

**Repair to the original program, line 4**

```java
    System.out.println(level + 1);
```

Wrap the sum of character code and integer inside the print call's parentheses.

### 1.10  Prefix and postfix increment

Pages 37 and 38  ·  [Original program](studies/first/Study10.java)  ·  [Revised program](studies/change/Study10.java)

**1.** Move the increment operator in front of `seq` and keep both print calls.

```java
public class Study10 {
  public static void main(String[] args) {
    int seq = 20;
    System.out.println(++seq);
    System.out.println(seq);
  }
}
```

**Revised output**

```text
21
21
```

Postfix hands the old message number to the first print call. Prefix supplies the incremented number, though the next statement sees the same final state either way.

**2.** Suppose a third print call reads `seq` without another increment. Which value remains after the original two calls?

The first call advances the counter once. Neither plain read changes it, so both later calls display twenty-one for the same sequence variable.

**Repair to the original program, line 3**

```java
    int seq = 20;
```

End the sequence declaration before the next statement increments its value. Put the semicolon after twenty.

### Chapter 1 review, pages 39 and 40

**1.** Three fills cover five equal lots. Write a Java expression that preserves the fractional completion rate. Why would `double share = 3 / 5;` give the desk a different answer?

Use `double share = 3.0 / 5;`. The decimal numerator makes the division use floating point and yields 0.6. With integer operands the quotient is truncated to zero before the assignment converts that zero into a double.

**2.** Suppose `int q = 12;` and `int p = 25;`. What does `"cost " + q + p` produce, and how should the desk print a label followed by the purchase cost in cents?

Java joins the first number to the string and appends the second, producing `cost 1225`. Write `"cost " + (q * p)` to calculate the product before combining it with the label. The message now reads `cost 300`.

**3.** The code `int id = 7;` is followed by `int a = id++;` and `int b = ++id;`. Determine the values stored in both variables and the sequence number left for inspection.

Postfix supplies seven to `a` and then raises the counter to eight. Prefix raises it again before supplying nine to `b`. The counter ends at nine, so the two recorded identifiers have skipped eight even though both increments ran.

## Chapter 2

**Conditions, branches and loops**

### 2.1  Strict and inclusive comparisons

Pages 42 and 43  ·  [Original program](studies/first/Study11.java)  ·  [Revised program](studies/change/Study11.java)

**1.** Allow a position equal to the cap by adding an equals sign.

```java
public class Study11 {
  public static void main(String[] args) {
    int proposed = 500;
    final int cap = 500;
    System.out.println(proposed <= cap);
  }
}
```

**Revised output**

```text
true
```

Both rules reject 501 and admit 499. Here an order for 500 exposes whether the cap itself belongs to the permitted range.

**2.** Would declaring `cap` as `final` also prevent the program from assigning a different value to the proposed position?

No. Each variable has its own declaration. The restriction applies to the cap, leaving the proposed quantity available for later reassignment.

**Repair to the original program, line 3**

```java
    int proposed = 500;
```

Bind five hundred to `proposed` with the assignment operator before comparing it with the cap.

### 2.2  Short-circuit evaluation with &&

Pages 44 and 45  ·  [Original program](studies/first/Study12.java)  ·  [Revised program](studies/change/Study12.java)

**1.** Supply 20 shares while keeping the cost fixed at 500 cents.

```java
public class Study12 {
  public static void main(String[] args) {
    int shares = 20;
    boolean ok = shares > 0 && 500 / shares <= 25;
    System.out.println(ok);
  }
}
```

**Revised output**

```text
true
```

Zero shares settle the whole condition at the first comparison. Twenty shares let Java evaluate the unit cost and reach the permitted boundary.

**2.** Why could twenty shares costing 501 cents pass the original unit-cost test even though the true average exceeds 25?

Integer division truncates 501 divided by 20 to 25. Convert the numerator to a double to expose the extra five hundredths of a cent.

**Repair to the original program, line 4**

```java
    boolean ok = shares > 0 && 500 / shares <= 25;
```

Let the first comparison follow the equals sign without a comma. Keep the short-circuit guard intact.

### 2.3  Boolean operators || and &&

Pages 46 and 47  ·  [Original program](studies/first/Study13.java)  ·  [Revised program](studies/change/Study13.java)

**1.** Require both flags to be set before the warning appears.

```java
public class Study13 {
  public static void main(String[] args) {
    boolean large = true;
    boolean stale = false;
    System.out.println(large && stale);
  }
}
```

**Revised output**

```text
false
```

This order is large, but the quote is recent. If both warnings are required, the rule lets that size concern pass unnoticed.

**2.** Which pair of flags would make the original warning false regardless of the order in which the operands are evaluated?

Both `large` and `stale` must be false. Either true operand would suffice to raise the warning, whichever side Java checks first.

**Repair to the original program, line 5**

```java
    System.out.println(large || stale);
```

The disjunction belongs inside one method call. Close the parenthesis after the stale-quote flag.

### 2.4  Conditional blocks with if and else

Pages 48 and 49  ·  [Original program](studies/first/Study14.java)  ·  [Revised program](studies/change/Study14.java)

**1.** Move the quote back to the five-second threshold.

```java
public class Study14 {
  public static void main(String[] args) {
    int age = 5;
    if (age > 5) {
      System.out.println("stale");
    } else {
      System.out.println("current");
    }
  }
}
```

**Revised output**

```text
current
```

Six seconds sends control into the first block. The test uses a strict inequality, so five seconds reaches the alternative branch.

**2.** How would a quote age of minus one be classified, and what input check is missing before that decision?

Negative one reaches the current branch because it does not exceed five. Reject negative ages before interpreting the quote's freshness.

**Repair to the original program, line 3**

```java
    int age = 6;
```

Insert the terminator after the quote age so the subsequent conditional begins a separate statement.

### 2.5  The ternary conditional operator

Pages 50 and 51  ·  [Original program](studies/first/Study15.java)  ·  [Revised program](studies/change/Study15.java)

**1.** Record the same 40 shares as a purchase.

```java
public class Study15 {
  public static void main(String[] args) {
    boolean buy = true;
    int size = 40;
    int delta = buy ? size : -size;
    System.out.println(delta);
  }
}
```

**Revised output**

```text
40
```

Both reports carry a positive trade size. The conditional changes the signed contribution to the position, from a reduction to an increase.

**2.** What signed change would the conditional produce for a zero quantity, and could that result reveal the order side?

Both zero and its integer negation equal zero. The change alone therefore loses side information, so retain the original flag for any audit.

**Repair to the original program, line 6**

```java
    System.out.println(delta);
```

The signed change is the first argument. Remove the separator that leaves a blank position before it.

### 2.6  switch expressions and case labels

Pages 52 and 53  ·  [Original program](studies/first/Study16.java)  ·  [Revised program](studies/change/Study16.java)

**1.** Pass an unfamiliar status code to the same switch.

```java
public class Study16 {
  public static void main(String[] args) {
    String state = "X";
    String action = switch (state) {
      case "C", "F" -> "closed";
      case "P" -> "pending";
      default -> "inspect";
    };
    System.out.println(action);
  }
}
```

**Revised output**

```text
inspect
```

The local codes C and F both describe terminal states. X matches neither branch, so the desk receives an explicit request to inspect the report.

**2.** If code F follows the same arrow as C, must Java evaluate the pending branch before it finishes the switch?

No. Each arrow selects its own result without falling through. Either C or F yields the closed label and finishes this expression.

**Repair to the original program, line 9**

```java
    System.out.println(action);
```

Add the opening parenthesis around the chosen action. The switch expression has already produced a string.

### 2.7  for loop bounds and index updates

Pages 54 and 55  ·  [Original program](studies/first/Study17.java)  ·  [Revised program](studies/change/Study17.java)

**1.** Include index three in the loop.

```java
public class Study17 {
  public static void main(String[] args) {
    int observations = 0;
    for (int i = 0; i <= 3; i++) {
      observations++;
    }
    System.out.println(observations);
  }
}
```

**Revised output**

```text
4
```

Zero as a starting point gives three visits for indices zero through two. The extra endpoint adds a fourth visit, which would exceed the last valid index of a three-element array.

**2.** Can a statement after the loop print `i` as well as `observations` with their present declarations?

Scope matters here. While `i` belongs to the loop, the observation counter was declared outside it and remains available afterward.

**Repair to the original program, line 3**

```java
    int observations = 0;
```

Initialize the observation counter in a complete statement before entering the loop. Its semicolon belongs after zero.

### 2.8  while loops and compound assignment

Pages 56 and 57  ·  [Original program](studies/first/Study18.java)  ·  [Revised program](studies/change/Study18.java)

**1.** Start with ninety cents and leave the lot cost unchanged.

```java
public class Study18 {
  public static void main(String[] args) {
    int cash = 90, lots = 0;
    while (cash >= 100) {
      cash -= 100;
      lots++;
    }
    System.out.println(lots);
    System.out.println(cash);
  }
}
```

**Revised output**

```text
0
90
```

The first balance supports two purchases and leaves forty cents. Ninety never clears the first test, so every cent remains available.

**2.** Suppose the opening balance is 200 cents. Does the loop spend the final hundred or stop one lot early?

Equality permits one more pass at a balance of one hundred. The second purchase leaves zero and the next comparison ends the loop.

**Repair to the original program, line 3**

```java
    int cash = 240, lots = 0;
```

Replace both colons with assignment signs. The comma already separates the two variables in this declaration.

### 2.9  do-while loops and exit conditions

Pages 58 and 59  ·  [Original program](studies/first/Study19.java)  ·  [Revised program](studies/change/Study19.java)

**1.** Raise the allowance to three and count the calls.

```java
public class Study19 {
  public static void main(String[] args) {
    int tries = 0, allowance = 3;
    do {
      tries++;
    } while (tries < allowance);
    System.out.println(tries);
  }
}
```

**Revised output**

```text
3
```

Zero still permits the first visit because the comparison comes afterward. Three permits two further visits, which makes the difference between a retry budget and a total-attempt budget worth specifying.

**2.** Where could a zero-budget check be placed if the caller must guarantee that no first attempt ever occurs?

Guard the whole loop with `if (allowance > 0)`. The condition then runs before entry and can prevent even the first attempt.

**Repair to the original program, line 3**

```java
    int tries = 0, allowance = 0;
```

Remove the commas before each initial zero, keeping the separator between the two counter declarations.

### 2.10  Loop control with continue and break

Pages 60 and 61  ·  [Original program](studies/first/Study20.java)  ·  [Revised program](studies/change/Study20.java)

**1.** Stop at the negative sentinel instead of skipping that observation.

```java
public class Study20 {
  public static void main(String[] args) {
    int total = 0;
    for (int q : new int[]{40, -1, 60}) {
      if (q < 0) break;
      total += q;
    }
    System.out.println(total);
  }
}
```

**Revised output**

```text
40
```

The enhanced loop visits quantities in order. With the scan cut short, the 60-share fill that follows the sentinel drops out of the total.

**2.** If the input becomes `{40, 0, 60}`, does the zero cause the enhanced loop to ignore the final observation?

Zero fails the negative test and contributes nothing to the sum. The loop proceeds to sixty and finishes with one hundred.

**Repair to the original program, line 8**

```java
    System.out.println(total);
```

Close the print call after the accumulated quantity. The conditional inside the scan cannot close this later expression.

### Chapter 2 review, pages 62 and 63

**1.** Given fills of 20, zero, 35, minus one and 15 shares in arrival order, a loop skips zeros and stops on negative quantities. What total survives, and what if negative quantities are skipped too?

Twenty and thirty-five enter the running balance before the negative sentinel terminates the scan, giving fifty-five. If the negative branch uses `continue` instead of `break`, the fifteen after the sentinel also enters and the total rises to seventy.

**2.** Write one boolean expression requiring positive `q` and an average cost no greater than 25 cents, given integer `cash` and `q`. Check the boundary with 101 cents for four shares.

Use `q > 0 && (double) cash / q <= 25`. The left operand rules out zero before the division runs. With cash of 101 cents the average is 25.25, so the order fails despite the integer quotient being 25.

**3.** The header `for (int i = 1; i <= 4; i++)` counts visits to a price array with four elements. Which elements can be reached safely and what change visits all four?

The loop begins at the second element and reaches valid indices one through three before trying the invalid index four. Use `for (int i = 0; i < 4; i++)`, or replace four with the array length to accommodate future changes.

## Chapter 3

**Methods, arrays and strings**

### 3.1  Static methods, arguments and return

Pages 65 and 66  ·  [Original program](studies/first/Study21.java)  ·  [Revised program](studies/change/Study21.java)

**1.** Exchange the opening and closing prices in the call.

```java
public class Study21 {
  static int pnl(int entry, int exit) {
    return exit - entry;
  }
  public static void main(String[] args) {
    System.out.println(pnl(2503, 2500));
  }
}
```

**Revised output**

```text
-3
```

Both prices enter the method unchanged. Which one goes into the second parameter decides the sign of the gain per share.

**2.** Why can the entry and exit arguments in the call be literals even though the parameters have variable names?

Each argument expression supplies a value when the call starts. The method receives copies named `entry` and `exit` for that invocation.

**Repair to the original program, line 6**

```java
    System.out.println(pnl(2500, 2503));
```

Both nested calls have matching parentheses. Finish the outer statement with a semicolon after the second closing parenthesis.

### 3.2  Guard clauses and early returns

Pages 67 and 68  ·  [Original program](studies/first/Study22.java)  ·  [Revised program](studies/change/Study22.java)

**1.** Supply four shares instead of an empty quantity.

```java
public class Study22 {
  static String avg(int cost, int q) {
    if (q == 0) return "missing";
    return String.valueOf((double) cost / q);
  }
  public static void main(String[] args) {
    System.out.println(avg(200, 4));
  }
}
```

**Revised output**

```text
50.0
```

The empty case returns a text marker before any division occurs. Four shares take the second path and yield a measured cost per share.

**2.** Suppose `avg(0, 5)` is passed to the printer. How does this distinguish a zero cost from a quantity of zero?

Five shares clear the empty-quantity guard, so division yields `0.0`. The missing label is reserved for a denominator of zero.

**Repair to the original program, line 7**

```java
    System.out.println(avg(200, 0));
```

Let the average-cost call supply the first argument to the printer. The comma inside that calculation separates its inputs.

### 3.3  Method overloads and argument types

Pages 69 and 70  ·  [Original program](studies/first/Study23.java)  ·  [Revised program](studies/change/Study23.java)

**1.** Write the argument as a decimal literal.

```java
public class Study23 {
  static String unit(int x) { return "ticks"; }
  static String unit(double x) { return "dollars"; }
  public static void main(String[] args) {
    System.out.println(unit(25.0));
  }
}
```

**Revised output**

```text
dollars
```

Both literals denote the same numerical amount. The second selects a different overload, showing why a price API should make its units explicit.

**2.** Which version of `unit` would Java choose for `25L` if the available parameters remain `int` and `double`?

Java can widen a long to a double during method selection. Conversion to int would require narrowing, so the decimal overload wins.

**Repair to the original program, line 5**

```java
    System.out.println(unit(25));
```

Open the outer call before `unit`. The existing inner parentheses select the integer overload.

### 3.4  Varargs and the enhanced for loop

Pages 71 and 72  ·  [Original program](studies/first/Study24.java)  ·  [Revised program](studies/change/Study24.java)

**1.** Call the same method without any fills.

```java
public class Study24 {
  static long sum(int... fills) {
    long total = 0;
    for (int q : fills) total += q;
    return total;
  }
  public static void main(String[] args) {
    System.out.println(sum());
  }
}
```

**Revised output**

```text
0
```

The two fills add to 35. With no arguments the array is empty, the loop makes no visits and the initialized total survives.

**2.** Could the caller pass an existing `int[]` containing three quantities to `sum` without writing each quantity as a separate argument?

Yes. The final parameter is an array inside the method. Here the integer array supplies its elements without another list of individual arguments.

**Repair to the original program, line 3**

```java
    long total = 0;
```

Terminate the accumulator's initialization before the loop visits any of the variable arguments.

### 3.5  Array indexing and length

Pages 73 and 74  ·  [Original program](studies/first/Study25.java)  ·  [Revised program](studies/change/Study25.java)

**1.** Select the close just before the most recent one.

```java
public class Study25 {
  public static void main(String[] args) {
    int[] close = {100, 103, 101};
    int i = close.length - 2;
    System.out.println(close[i]);
  }
}
```

**Revised output**

```text
103
```

The array length counts three observations, but the last index is two. One more subtraction moves the observation back one period without disturbing the array.

**2.** What index does the original expression produce for an empty price array, and what must precede the lookup?

Zero length gives index minus one, outside the array. Check that the length is positive before reading the most recent close.

**Repair to the original program, line 3**

```java
    int[] close = {100, 103, 101};
```

Keep the brackets beside the element type and use `=` to introduce the array initializer.

### 3.6  Array references and clone()

Pages 75 and 76  ·  [Original program](studies/first/Study26.java)  ·  [Revised program](studies/change/Study26.java)

**1.** Clone the original array when saving the quote.

```java
public class Study26 {
  public static void main(String[] args) {
    int[] bid = {2500, 2499};
    int[] saved = bid.clone();
    bid[0] = 2501;
    System.out.println(saved[0]);
  }
}
```

**Revised output**

```text
2500
```

Without the clone, both names expose the revised bid. Independent storage leaves the archived value at the earlier price.

**2.** If the program reassigns `bid` to a fresh array instead of updating an element, what does the existing `saved` reference see?

Reassignment directs `bid` elsewhere. The previous array still exists through `saved` and keeps the original best bid if nobody modifies that array.

**Repair to the original program, line 5**

```java
    bid[0] = 2501;
```

After selecting the first bid with brackets, assign its revised price without an intervening comma.

### 3.7  Jagged arrays and nested indexing

Pages 77 and 78  ·  [Original program](studies/first/Study27.java)  ·  [Revised program](studies/change/Study27.java)

**1.** Read the last displayed quantity on the second book.

```java
public class Study27 {
  public static void main(String[] args) {
    int[][] books = {{4, 3}, {8, 6, 2}};
    int row = 1;
    int last = books[row].length - 1;
    System.out.println(books[row][last]);
  }
}
```

**Revised output**

```text
2
```

On the first book the second entry is also the deepest one. That column would miss the third level available on the second book.

**2.** How many price levels exist across both rows, and why would multiplying the outer length by two give the wrong count?

Add the row lengths to obtain five levels. Multiplication by two assumes equal row lengths and misses the third entry of the second book.

**Repair to the original program, line 6**

```java
    System.out.println(books[row][last]);
```

Both array indices are complete. Close the enclosing output call with a round parenthesis after the final bracket.

### 3.8  Reference identity and String.equals

Pages 79 and 80  ·  [Original program](studies/first/Study28.java)  ·  [Revised program](studies/change/Study28.java)

**1.** Use the text comparison when matching the symbols.

```java
public class Study28 {
  public static void main(String[] args) {
    String a = new String("ABC");
    String b = new String("ABC");
    System.out.println(a.equals(b));
  }
}
```

**Revised output**

```text
true
```

Two distinct objects were created from the same three letters. Joins based on identity would lose a match that a comparison of the symbol text preserves.

**2.** If `b = a;` replaces the second constructor call, what happens to the identity test and how many strings are explicitly constructed?

Both names now refer to one explicitly constructed string, so identity succeeds. Assignment copies the reference without running another constructor.

**Repair to the original program, line 3**

```java
    String a = new String("ABC");
```

The quote identifies string content and the parenthesis closes construction. One semicolon still needs to end the declaration.

### 3.9  String.split and trailing empty fields

Pages 81 and 82  ·  [Original program](studies/first/Study29.java)  ·  [Revised program](studies/change/Study29.java)

**1.** Pass minus one as the second argument to `split`.

```java
public class Study29 {
  public static void main(String[] args) {
    String row = "ABC,40,";
    String[] fields = row.split(",", -1);
    System.out.println(fields.length);
  }
}
```

**Revised output**

```text
3
```

Both parses see a symbol and a quantity. That last empty field distinguishes a missing price in a three-column row from a row with two columns.

**2.** How would the default split treat `"ABC,,25"`, where the empty quantity occurs between two populated fields?

The default behavior removes trailing empty fields. Here the empty middle component stays between symbol and price, preserving three separate positions.

**Repair to the original program, line 5**

```java
    System.out.println(fields.length);
```

Remove the leading argument separator so the array length can be printed as one value.

### 3.10  Regex quantifiers and String.matches

Pages 83 and 84  ·  [Original program](studies/first/Study30.java)  ·  [Revised program](studies/change/Study30.java)

**1.** Permit two or three digits after the two uppercase letters.

```java
public class Study30 {
  public static void main(String[] args) {
    String id = "AB123";
    String rule = "[A-Z]{2}[0-9]{2,3}";
    System.out.println(id.matches(rule));
  }
}
```

**Revised output**

```text
true
```

One digit remains unmatched because the first rule stops after two. The revised interval permits that extra digit without relaxing either letter requirement.

**2.** Does the relaxed pattern accept `"Ab123"`, and which part of the rule determines the answer before the digits matter?

The lowercase b fails the uppercase character class in the second position. Extra permitted digits leave the letter restriction unchanged.

**Repair to the original program, line 5**

```java
    System.out.println(id.matches(rule));
```

Place a left parenthesis before the identifier. The matching test then sits inside the output call.

### Chapter 3 review, pages 85 and 86

**1.** The archive receives `int[] b = a;` while `a` contains the two values 25 and 27. After `a[1] = 28;`, which value appears at `b[1]` and how can the archive preserve 27?

Both names reference the same array, so the later assignment is visible through `b` and the result is 28. Save `int[] b = a.clone();` before updating the price. With primitive elements the cloned array keeps its original values.

**2.** Suppose a method `static int change(int open, int close)` returns `close - open`. Predict the two results for `change(101, 98)` and `change(98, 101)`. Could a longer result type resolve the disagreement?

The first call measures minus three and the second plus three. Both results fit in an integer. The sign follows from the positions of the arguments, so increasing the return width would leave the disagreement in place.

**3.** One feed row is `"ABC,40,"`. The importer requires symbol, quantity and price as three text fields before validation. Which split form preserves the distinction between an absent column and a blank price?

Choose `row.split(",", -1)` to obtain three fields, the last containing an empty string. The default split discards trailing empty fields and would leave two. Validation can now distinguish a supplied but empty price from a shorter row.

## Chapter 4

**Classes, interfaces and records**

### 4.1  Field shadowing and this

Pages 88 and 89  ·  [Original program](studies/first/Study31.java)  ·  [Revised program](studies/change/Study31.java)

**1.** Qualify the assignment target with `this.` inside the setter.

```java
public class Study31 {
  static class Account {
    int qty;
    void set(int qty) { this.qty = qty; }
  }
  public static void main(String[] args) {
    var account = new Account();
    account.set(40);
    System.out.println(account.qty);
  }
}
```

**Revised output**

```text
40
```

The original method assigns the parameter to itself and leaves the field at its default zero. Once the target names the field, the account retains the new quantity.

**2.** Would `account.qty` be readable from the enclosing class if you changed the nested account's quantity field to `private`?

Yes. The enclosing class and its nested class share private access here. Unrelated top-level classes would need an accessible method to read that field.

**Repair to the original program, line 7**

```java
    var account = new Account();
```

Complete the new account declaration before invoking the setter. Terminate it just after the constructor call.

### 4.2  Constructor delegation with this()

Pages 90 and 91  ·  [Original program](studies/first/Study32.java)  ·  [Revised program](studies/change/Study32.java)

**1.** Call the constructor that accepts a lot size.

```java
public class Study32 {
  static class Ticket {
    final int lot;
    Ticket() { this(100); }
    Ticket(int q) { lot = q; }
  }
  public static void main(String[] args) {
    var a = new Ticket(25);
    System.out.println(a.lot);
  }
}
```

**Revised output**

```text
25
```

The no-argument path supplies a default size of 100 to the other constructor. Your explicit argument takes precedence by entering that constructor at once.

**2.** Can the program change `a.lot` to fifty after construction when the field retains its present modifier?

The constructor has already assigned the final field. Any further assignment fails at compile time, so select the intended lot when constructing the ticket.

**Repair to the original program, line 8**

```java
    var a = new Ticket();
```

Type inference still requires an initializer introduced by an equals sign. Leave the default constructor's parentheses empty.

### 4.3  Static fields and instance fields

Pages 92 and 93  ·  [Original program](studies/first/Study33.java)  ·  [Revised program](studies/change/Study33.java)

**1.** Remove `static` from the counter declaration.

```java
public class Study33 {
  static class Order {
    int count;
    final int id = ++count;
  }
  public static void main(String[] args) {
    var first = new Order();
    var second = new Order();
    System.out.println(second.id);
  }
}
```

**Revised output**

```text
1
```

The shared counter gives the second ticket a distinct identifier. With a fresh counter per ticket, both constructors start at zero and the identifiers collide.

**2.** If the first order is never printed, does its construction still contribute to the original shared identifier counter?

Construction of the first object evaluates its field initializer and increments the shared count. Whether the resulting identifier appears on screen makes no difference.

**Repair to the original program, line 8**

```java
    var second = new Order();
```

The second order should receive the new object as its initial value. Remove the comma before construction.

### 4.4  Method overriding and dynamic dispatch

Pages 94 and 95  ·  [Original program](studies/first/Study34.java)  ·  [Revised program](studies/change/Study34.java)

**1.** Construct a discounted plan and retain the base type on the left.

```java
public class Study34 {
  static class Plan { int cents() { return 5; } }
  static class Discount extends Plan {
    @Override int cents() { return 2; }
  }
  public static void main(String[] args) {
    Plan fee = new Discount();
    System.out.println(fee.cents());
  }
}
```

**Revised output**

```text
2
```

Java uses the declared type to decide which methods are available to call. When the program runs, the actual object supplies the discounted rate.

**2.** Could a variable declared as `Discount` receive `new Plan()` without a cast when the inheritance relationship stays the same?

No. Every discount is a plan, but a general plan need not provide the subtype's behavior. The assignment would fail during compilation.

**Repair to the original program, line 8**

```java
    System.out.println(fee.cents());
```

The first closing parenthesis finishes the fee method. Add another for the outer printing operation.

### 4.5  Base class method calls with super

Pages 96 and 97  ·  [Original program](studies/first/Study35.java)  ·  [Revised program](studies/change/Study35.java)

**1.** Include the original routing fee in the urgent schedule.

```java
public class Study35 {
  static class Route { int fee() { return 3; } }
  static class Urgent extends Route {
    @Override int fee() { return super.fee() + 2; }
  }
  public static void main(String[] args) {
    System.out.println(new Urgent().fee());
  }
}
```

**Revised output**

```text
5
```

The first override discards the original schedule. With the base method included, the calculation turns two cents into an increment on top of the existing three.

**2.** What would happen if the urgent override called `fee()` inside itself without qualifying the inherited implementation?

That call would enter the same override again. Without a terminating condition, repeated recursive calls exhaust the available space on the thread's stack.

**Repair to the original program, line 7**

```java
    System.out.println(new Urgent().fee());
```

Follow the constructor call through the fee lookup and the output call. Close that statement with a semicolon.

### 4.6  Default interface methods

Pages 98 and 99  ·  [Original program](studies/first/Study36.java)  ·  [Revised program](studies/change/Study36.java)

**1.** Give `Venue` a public `tick` method that returns five.

```java
public class Study36 {
  interface Market {
    default int tick() { return 1; }
  }
  static class Venue implements Market {
    public int tick() { return 5; }
  }
  public static void main(String[] args) {
    Venue v = new Venue();
    System.out.println(v.tick());
  }
}
```

**Revised output**

```text
5
```

Without a local override the market supplies a one-cent increment. The venue can narrow its price grid to every fifth cent without changing the general contract.

**2.** Why must a venue's own implementation of the tick method remain public even if all callers live in this file?

The interface promises public access to the method. Implementations cannot narrow that access, regardless of where the present callers happen to reside.

**Repair to the original program, line 8**

```java
    System.out.println(v.tick());
```

Delete the comma preceding the venue expression. The tick lookup already supplies a complete argument.

### 4.7  Record components and equality

Pages 100 and 101  ·  [Original program](studies/first/Study37.java)  ·  [Revised program](studies/change/Study37.java)

**1.** Keep the execution identifier and change the second reported quantity to 45.

```java
public class Study37 {
  record Fill(String id, int qty) {}
  public static void main(String[] args) {
    var a = new Fill("E1", 40);
    var b = new Fill("E1", 45);
    System.out.println(a.equals(b));
  }
}
```

**Revised output**

```text
false
```

Equal identifiers do not settle whether the reports agree. With five extra shares on the second copy, record equality exposes the conflict.

**2.** Could the two original fill records serve as interchangeable hash map keys if both were constructed from equal component values?

Yes. Generated record equality and hashing agree on the components. Use the second equal record to retrieve the first key's value.

**Repair to the original program, line 6**

```java
    System.out.println(a.equals(b));
```

Enclose the equality test inside the print call, retaining the parentheses around the second record in the comparison.

### 4.8  Compact record constructors

Pages 102 and 103  ·  [Original program](studies/first/Study38.java)  ·  [Revised program](studies/change/Study38.java)

**1.** Leave the input unchanged instead of stripping surrounding spaces.

```java
public class Study38 {
  record Symbol(String code) {
    Symbol { code = code; }
  }
  public static void main(String[] args) {
    var s = new Symbol(" ABC ");
    System.out.println(s.code().length());
  }
}
```

**Revised output**

```text
5
```

The accessor returns the stored text. After normalization the symbol spans three characters, while the untouched feed contributes two more that can spoil a key comparison.

**2.** What stored code results when all three characters in a symbol are spaces and the original compact constructor runs?

The strip operation removes all three spaces and leaves an empty string. Rejection of that value requires a separate check in the constructor.

**Repair to the original program, line 6**

```java
    var s = new Symbol(" ABC ");
```

Restore the opening quote before the leading space. Both spaces belong inside the symbol passed to the constructor.

### 4.9  Enum constants and constructors

Pages 104 and 105  ·  [Original program](studies/first/Study39.java)  ·  [Revised program](studies/change/Study39.java)

**1.** Switch the selected side to the purchase constant.

```java
public class Study39 {
  enum Side {
    BUY(1), SELL(-1);
    final int sign;
    Side(int s) { sign = s; }
  }
  public static void main(String[] args) {
    Side side = Side.BUY;
    System.out.println(side.sign * 30);
  }
}
```

**Revised output**

```text
30
```

The unsigned quantity remains thirty. Because the sign belongs to the side, each constant applies its own convention without relying on declaration order.

**2.** How would moving the sale constant before the purchase constant affect the signed position calculation in this enumeration?

The sign comes from each constant's constructor argument. Rearrangement changes declaration order but leaves the sale contribution at minus thirty.

**Repair to the original program, line 8**

```java
    Side side = Side.SELL;
```

Use assignment to select the sale constant. Retain the dot connecting that constant to its enum type.

### 4.10  Sealed interfaces and instanceof

Pages 106 and 107  ·  [Original program](studies/first/Study40.java)  ·  [Revised program](studies/change/Study40.java)

**1.** Replace the fill event with a cancellation.

```java
public class Study40 {
  sealed interface Event permits Fill, Cancel {}
  record Fill(int qty) implements Event {}
  record Cancel() implements Event {}
  public static void main(String[] args) {
    Event e = new Cancel();
    if (e instanceof Fill f) {
      System.out.println(f.qty());
    } else {
      System.out.println("cancel");
    }
  }
}
```

**Revised output**

```text
cancel
```

When the pattern matches, `f` gives access to the fill quantity. Cancellation follows a separate path because it carries no quantity in this model.

**2.** Can the code after the conditional read `f.qty()` without a fresh type check when the alternative branch reaches that same statement?

No. The pattern variable exists where the match is guaranteed. Once either branch can reach the following statement, that guarantee disappears.

**Repair to the original program, line 6**

```java
    Event e = new Fill(40);
```

Start the right-hand expression with `new`. The comma belongs between constructor arguments when several are passed.

### Chapter 4 review, pages 108 and 109

**1.** Suppose a constructor receives a parameter called `size` and the object also has a field named `size`. What does `size = size;` change and which expression records the incoming quantity on the object?

Both names resolve to the constructor parameter, so the assignment leaves the field at its prior value. With an uninitialized integer field that value is zero. Write `this.size = size;` to select the receiving object's field on the left.

**2.** Each object initializes its identifier with `int id = ++count;`. Compare the first two identifiers when `count` is a fresh instance integer and when the class declares `static int count;` instead.

Instance counters start at zero for each fresh object, so the two identifiers are one and one. The static field is shared. If one thread creates two objects from a fresh class, the identifiers become one and two.

**3.** Suppose `record Fill(String id, int q) {}` receives `new Fill("E9", 12)` twice and later `new Fill("E9", 14)`. Which comparisons pass, and what check catches the disputed quantity?

Both original records compare equal through `equals` because their identifiers and quantities agree. Once the quantity changes, equality fails. Store the first report by identifier and compare each later occurrence with it to expose a conflict.

## Chapter 5

**Collections and generic types**

### 5.1  ArrayList.remove overloads and boxing

Pages 111 and 112  ·  [Original program](studies/first/Study41.java)  ·  [Revised program](studies/change/Study41.java)

**1.** Box the argument as an `Integer` so the call selects a value.

```java
import java.util.*;
public class Study41 {
  public static void main(String[] args) {
    var ids = new ArrayList<>(List.of(1, 7, 9));
    ids.remove(Integer.valueOf(1));
    System.out.println(ids);
  }
}
```

**Revised output**

```text
[7, 9]
```

Index one is the second entry, whose identifier is seven. The boxed argument instead removes identifier one and keeps the entry at the former index one.

**2.** Which result would `ids.remove(Integer.valueOf(9))` return, and what would remain in the original three-element list after that call?

The object overload reports true when removal succeeds. Nine occurs once at the last position, leaving identifiers one and seven in order.

**Repair to the original program, line 6**

```java
    System.out.println(ids);
```

Close the output method's parentheses around the list after its removal operation.

### 5.2  List.subList views and copies

Pages 113 and 114  ·  [Original program](studies/first/Study42.java)  ·  [Revised program](studies/change/Study42.java)

**1.** Copy the view into a new list before revising its first element.

```java
import java.util.*;
public class Study42 {
  public static void main(String[] args) {
    var q = new ArrayList<>(List.of(4, 6, 8));
    var part = new ArrayList<>(q.subList(1, 3));
    part.set(0, 9);
    System.out.println(q);
  }
}
```

**Revised output**

```text
[4, 6, 8]
```

The view maps its first position onto the second quantity in the source. Once copied, a change to that list leaves all three original quantities untouched.

**2.** What happens if the original two-element view is cleared before any independent copy of the range has been made?

This operation removes the elements at the selected parent positions. The original list retains its first quantity of four alone.

**Repair to the original program, line 4**

```java
    var q = new ArrayList<>(List.of(4, 6, 8));
```

Both the factory and constructor have closed. End the list declaration before asking it for a sublist.

### 5.3  LinkedHashSet and insertion order

Pages 115 and 116  ·  [Original program](studies/first/Study43.java)  ·  [Revised program](studies/change/Study43.java)

**1.** Submit a fresh execution identifier on the last call.

```java
import java.util.*;
public class Study43 {
  public static void main(String[] args) {
    var seen = new LinkedHashSet<String>();
    seen.add("E2");
    seen.add("E1");
    System.out.println(seen.add("E3"));
    System.out.println(seen);
  }
}
```

**Revised output**

```text
true
[E2, E1, E3]
```

The repeated E2 leaves its original position intact and returns false. E3 extends the sequence, so the final report can be recognized as new.

**2.** Would adding E1 again after E2 move E1 to the end of an insertion-ordered set if E1 was already first?

Repeated insertion leaves the existing entry in place. E1 remains first and the call returns false because the set gained no new identifier.

**Repair to the original program, line 8**

```java
    System.out.println(seen);
```

The set itself supplies the printable object. Remove the stray comma before its name.

### 5.4  HashMap.put and putIfAbsent

Pages 117 and 118  ·  [Original program](studies/first/Study44.java)  ·  [Revised program](studies/change/Study44.java)

**1.** Preserve the first E1 quantity when processing its later copy.

```java
import java.util.*;
public class Study44 {
  public static void main(String[] args) {
    var report = new HashMap<String, Integer>();
    report.put("E1", 40);
    report.putIfAbsent("E1", 45);
    System.out.println(report.get("E1"));
  }
}
```

**Revised output**

```text
40
```

The first policy keeps the latest report and the second preserves the original. Neither choice establishes which quantity the desk should book.

**2.** Which value does the second ordinary `put` call return before the map exposes its revised quantity through `get`?

Map replacement returns the previous value. The caller could retain forty as evidence of what changed before the new value of forty-five becomes visible.

**Repair to the original program, line 7**

```java
    System.out.println(report.get("E1"));
```

Open the printer's argument list before the report lookup and keep the quoted execution key inside the inner call.

### 5.5  Map.merge and method references

Pages 119 and 120  ·  [Original program](studies/first/Study45.java)  ·  [Revised program](studies/change/Study45.java)

**1.** Keep the largest individual fill instead of the total.

```java
import java.util.*;
public class Study45 {
  public static void main(String[] args) {
    var q = new HashMap<String, Integer>();
    q.put("ABC", 40);
    q.merge("ABC", 60, Integer::max);
    System.out.println(q.get("ABC"));
  }
}
```

**Revised output**

```text
60
```

The original result accounts for all shares bought. With `max` the same input measures the largest clip, so it cannot serve as a position balance.

**2.** What happens if the merge for sixty shares runs against an empty map with no previous entry for ABC?

The incoming sixty becomes the initial value for ABC. No earlier number exists to combine with it, so the merge function is skipped.

**Repair to the original program, line 7**

```java
    System.out.println(q.get("ABC"));
```

Pair the existing closing quote with one before ABC. The map expects a text key.

### 5.6  TreeMap.floorEntry and lowerEntry

Pages 121 and 122  ·  [Original program](studies/first/Study46.java)  ·  [Revised program](studies/change/Study46.java)

**1.** Require the quote to precede time 15 by changing the lookup method.

```java
import java.util.*;
public class Study46 {
  public static void main(String[] args) {
    var tape = new TreeMap<Integer, Integer>();
    tape.put(10, 2500);
    tape.put(15, 2504);
    var row = tape.lowerEntry(15);
    System.out.println(row.getValue());
  }
}
```

**Revised output**

```text
2500
```

The quote at time 15 is eligible for the first search. Traders acting before that update must use the earlier observation and also check for a missing predecessor.

**2.** How would a search at time twelve differ between the two lookup methods when observations exist at ten and fifteen?

Both methods choose time ten because no observation sits on the search boundary. Their distinction matters when the requested time matches a stored key.

**Repair to the original program, line 4**

```java
    var tape = new TreeMap<Integer, Integer>();
```

Initialize the ordered map through `=`. Its two type arguments remain separated by the comma inside the angles.

### 5.7  ArrayDeque and removal order

Pages 123 and 124  ·  [Original program](studies/first/Study47.java)  ·  [Revised program](studies/change/Study47.java)

**1.** Remove an order from the same end at which it arrived.

```java
import java.util.*;
public class Study47 {
  public static void main(String[] args) {
    Deque<String> q = new ArrayDeque<>();
    q.addLast("older");
    q.addLast("newer");
    System.out.println(q.removeLast());
  }
}
```

**Revised output**

```text
newer
```

Opposite ends implement first-in, first-out service. The new choice takes the most recent arrival first, which would violate time priority at one price.

**2.** Which method could inspect the oldest waiting order without removing it, and how would it respond to an empty queue?

Use `peekFirst()` to inspect the head while retaining it. On an empty deque that call returns null, allowing an explicit absence check.

**Repair to the original program, line 4**

```java
    Deque<String> q = new ArrayDeque<>();
```

Move straight from assignment into deque construction. The empty angle brackets let the compiler infer the element type.

### 5.8  PriorityQueue and comparator order

Pages 125 and 126  ·  [Original program](studies/first/Study48.java)  ·  [Revised program](studies/change/Study48.java)

**1.** Give the queue a reverse comparator so its head holds the best bid.

```java
import java.util.*;
public class Study48 {
  public static void main(String[] args) {
    var q = new PriorityQueue<Integer>(
        Comparator.reverseOrder());
    q.addAll(List.of(2501, 2505, 2503));
    System.out.println(q.poll());
  }
}
```

**Revised output**

```text
2505
```

The first removal delivers the lowest quote. With reversed ordering, the queue makes the highest bid come out first, though equal prices still need a separate time rule.

**2.** Could the program use a plain traversal of the priority queue to print all price levels in sorted order?

Queue iteration makes no such ordering guarantee. Repeated removal retrieves successive heads in priority order, so copy the queue first if it must survive.

**Repair to the original program, line 6**

```java
    System.out.println(q.poll());
```

After the empty parentheses that remove the queue head, add the closing delimiter for the output method.

### 5.9  Generic methods and type variables

Pages 127 and 128  ·  [Original program](studies/first/Study49.java)  ·  [Revised program](studies/change/Study49.java)

**1.** Replace the numeric levels with two side labels.

```java
import java.util.*;
public class Study49 {
  static <T> T last(List<T> xs) {
    return xs.get(xs.size() - 1);
  }
  public static void main(String[] args) {
    var ticks = List.of("bid", "ask");
    System.out.println(last(ticks));
  }
}
```

**Revised output**

```text
ask
```

The first call infers an integer element type. With text labels, the compiler infers a string and the last element reaches the matching print overload.

**2.** What happens if `last` receives an empty list even though Java has inferred its element type?

The computed index becomes minus one and the list rejects access. Type inference guarantees the element type without guaranteeing that an element exists.

**Repair to the original program, line 7**

```java
    var ticks = List.of(10, 20, 30);
```

Finish the list factory statement before passing the resulting reference to the generic method.

### 5.10  Bounded wildcards with ? extends Number

Pages 129 and 130  ·  [Original program](studies/first/Study50.java)  ·  [Revised program](studies/change/Study50.java)

**1.** Call the same method with fractional quantities.

```java
import java.util.*;
public class Study50 {
  static double sum(List<? extends Number> xs) {
    double cash = 0;
    for (Number x : xs) cash += x.doubleValue();
    return cash;
  }
  public static void main(String[] args) {
    System.out.println(sum(List.of(4.5, 6.25)));
  }
}
```

**Revised output**

```text
10.75
```

Integer inputs contribute whole units to the double accumulator. The wildcard also admits a list of doubles, preserving the fractional units without changing the method.

**2.** Why would appending a new double inside the summation method violate the promise made by its wildcard parameter?

Suppose the caller supplies a list restricted to integers. The method can read those values as numbers without knowing which subtype would be safe to insert.

**Repair to the original program, line 9**

```java
    System.out.println(sum(List.of(4, 6)));
```

The nested summation is one complete argument. Remove the separator before it while preserving the commas inside the list.

### Chapter 5 review, pages 131 and 132

**1.** Suppose a chronological map stores prices 101 at time 4 and 105 at time 8. What will `floorEntry(8)` and `lowerEntry(8)` select, and how should the code handle a strict search at time 4?

Given time eight, the floor returns 105 and the strict predecessor search returns 101. The same strict search at time four has no predecessor. Check for a null entry before trying to read its value.

**2.** The mutable list `ids` begins with integers 2, 8 and 5 in that order. Compare `ids.remove(2)` with `ids.remove(Integer.valueOf(2))` when each starts from the original three identifiers.

With a primitive argument, index two points to five, leaving two and eight. The boxed argument selects the object overload, removing identifier two and leaving eight and five. Overload resolution changes which element disappears before any comparison occurs.

**3.** Your price queue should expose the highest bid first, while equal prices should preserve time priority. Does a reversed integer comparator suffice, and how could the queue represent a fair ordering?

The reversed integer comparator exposes the highest price, but equal prices have no distinct ordering key. Store both price and arrival sequence on each order. Compare prices descending and use ascending arrival sequence as the tie breaker for equal prices.

## Chapter 6

**Lambdas, streams and collectors**

### 6.1  Lambda expressions and variable capture

Pages 134 and 135  ·  [Original program](studies/first/Study51.java)  ·  [Revised program](studies/change/Study51.java)

**1.** Change the captured fee to five cents before constructing the function.

```java
import java.util.function.*;
public class Study51 {
  public static void main(String[] args) {
    int fee = 5;
    IntUnaryOperator net = x -> x - fee;
    System.out.println(net.applyAsInt(12));
  }
}
```

**Revised output**

```text
7
```

Both runs start from a gain of twelve cents. Although the function receives the same argument, its captured fee determines how much the desk keeps.

**2.** Could the enclosing method reassign the fee variable after creating this lambda and still compile without changing the declaration?

No. Once a local variable has supplied a captured value, the compiler requires its value to remain fixed throughout that invocation.

**Repair to the original program, line 6**

```java
    System.out.println(net.applyAsInt(12));
```

The function application produces an integer. Enclose that operation inside the outer call with a left parenthesis.

### 6.2  Predicate.and() and Predicate.or()

Pages 136 and 137  ·  [Original program](studies/first/Study52.java)  ·  [Revised program](studies/change/Study52.java)

**1.** Combine the bounds with `or` and send the same negative quantity.

```java
import java.util.function.*;
public class Study52 {
  public static void main(String[] args) {
    Predicate<Integer> positive = x -> x > 0;
    Predicate<Integer> small = x -> x <= 100;
    var allow = positive.or(small);
    System.out.println(allow.test(-5));
  }
}
```

**Revised output**

```text
true
```

Both conditions together exclude a negative quantity. If either condition suffices, an order below zero passes the upper bound and slips through the check.

**2.** If the tested value becomes 100, does the positive-and-small predicate admit the order at the stated size boundary?

One hundred exceeds zero and meets the inclusive upper bound. Both tests succeed, so the composed predicate accepts a quantity equal to the maximum.

**Repair to the original program, line 4**

```java
    Predicate<Integer> positive = x -> x > 0;
```

This lambda is an expression assigned to a predicate. The semicolon after the comparison terminates the declaration.

### 6.3  Bound method references with ::

Pages 138 and 139  ·  [Original program](studies/first/Study53.java)  ·  [Revised program](studies/change/Study53.java)

**1.** Bind the method reference to the holdings instead of the watchlist.

```java
import java.util.*;
import java.util.function.*;
public class Study53 {
  public static void main(String[] args) {
    var watched = Set.of("ABC", "DEF");
    var held = Set.of("DEF");
    Predicate<String> check = held::contains;
    System.out.println(check.test("ABC"));
  }
}
```

**Revised output**

```text
false
```

ABC appears on the watchlist but has no position. The method and its argument remain the same while the receiver changes which fact is being tested.

**2.** Would the membership result for DEF distinguish the two sets, or does that particular symbol conceal their different contents?

DEF belongs to both collections. Either bound method reports true, so a distinguishing test needs an identifier present in one set but absent from the other.

**Repair to the original program, line 5**

```java
    var watched = Set.of("ABC", "DEF");
```

Use ordinary assignment before the watchlist factory. The double colon belongs to the method reference on a later line.

### 6.4  IntStream.filter and average

Pages 140 and 141  ·  [Original program](studies/first/Study54.java)  ·  [Revised program](studies/change/Study54.java)

**1.** Exclude zero as well as negative observations.

```java
import java.util.stream.IntStream;
public class Study54 {
  public static void main(String[] args) {
    var x = IntStream.of(-4, 0, 8);
    double avg = x.filter(v -> v > 0)
                  .average().orElseThrow();
    System.out.println(avg);
  }
}
```

**Revised output**

```text
8.0
```

One flat session spreads eight units across two observations. After the change a single positive session supplies both the numerator and the count.

**2.** What does the average calculation do when the input contains three negative observations and the filter discards all of them?

No observations survive, so the stream returns an empty optional average. Here `orElseThrow()` raises an exception instead of reporting a return of zero.

**Repair to the original program, line 4**

```java
    var x = IntStream.of(-4, 0, 8);
```

Start the initializer with the stream factory. The stray comma leaves the assignment without an expression.

### 6.5  Stream ordering with limit and sorted

Pages 142 and 143  ·  [Original program](studies/first/Study55.java)  ·  [Revised program](studies/change/Study55.java)

**1.** Sort before restricting the number of observations.

```java
import java.util.*;
public class Study55 {
  public static void main(String[] args) {
    var xs = List.of(9, 3, 5, 1);
    var r = xs.stream().sorted().limit(2).toList();
    System.out.println(r);
  }
}
```

**Revised output**

```text
[1, 3]
```

With the early limit, the last two values never compete for a place. Sort first and the lowest value in the final row enters the result.

**2.** If the stream contains one observation and the code requests two, what extra value does the limit operation supply?

None. The limit sets a maximum size and never pads the stream. One observation remains the complete result even after the sort.

**Repair to the original program, line 6**

```java
    System.out.println(r);
```

Print the list produced by sorting and limiting. One round parenthesis is missing after its variable name.

### 6.6  Stream.map and flatMap

Pages 144 and 145  ·  [Original program](studies/first/Study56.java)  ·  [Revised program](studies/change/Study56.java)

**1.** Flatten the two batches before calling `count`.

```java
import java.util.*;
public class Study56 {
  public static void main(String[] args) {
    var a = List.of(4, 6);
    var b = List.of(9);
    var s = List.of(a, b).stream();
    System.out.println(s.flatMap(List::stream).count());
  }
}
```

**Revised output**

```text
3
```

The outer count reports two batches. Once the inner streams contribute their individual elements, the count describes three observations.

**2.** How would adding a third, empty batch affect the outer count and the number of underlying observations available to flatten?

Three batches now exist, so the outer count increases by one. The added batch contributes an empty stream and leaves the observation count unchanged.

**Repair to the original program, line 4**

```java
    var a = List.of(4, 6);
```

The first batch needs a statement terminator of its own before the second list is declared.

### 6.7  Stream.reduce and identity values

Pages 146 and 147  ·  [Original program](studies/first/Study57.java)  ·  [Revised program](studies/change/Study57.java)

**1.** Start the multiplication at zero and inspect the resulting wealth factor.

```java
import java.util.*;
public class Study57 {
  public static void main(String[] args) {
    var factors = List.of(1.25, 0.5);
    var end = factors.stream()
        .reduce(0.0, (a, b) -> a * b);
    System.out.println(end);
  }
}
```

**Revised output**

```text
0.0
```

One unit of starting wealth becomes 0.625 after both changes. Zero as a seed annihilates every subsequent product and violates the identity requirement for this reduction.

**2.** What terminal wealth does the original multiplication report for an empty list of factors, and why is that consistent with no trades?

Without factors the reduction returns its identity, one. That represents unchanged unit wealth over an interval with no recorded gains or losses.

**Repair to the original program, line 7**

```java
    System.out.println(end);
```

Remove the separator before the wealth factor. The reduction has already combined both inputs into one result.

### 6.8  Collectors.toMap and duplicate keys

Pages 148 and 149  ·  [Original program](studies/first/Study58.java)  ·  [Revised program](studies/change/Study58.java)

**1.** Keep the later price when two rows have the same symbol.

```java
import java.util.*;
import java.util.stream.Collectors;
public class Study58 {
  record Tick(String name, int price) {}
  public static void main(String[] args) {
    var rows = List.of(new Tick("A", 5),
                       new Tick("A", 8));
    var p = rows.stream().collect(Collectors.toMap(
        Tick::name, Tick::price, (a, b) -> b));
    System.out.println(p.get("A"));
  }
}
```

**Revised output**

```text
8
```

The original merge preserves the first observation. Because this list is in time order, returning the other value recovers the last recorded price.

**2.** Would the original map collect both prices if the second tick had symbol B, and what role would the merge rule play?

Separate keys each receive one price. No collision occurs, so the merge rule never decides between the observations and the map retains both values.

**Repair to the original program, line 10**

```java
    System.out.println(p.get("A"));
```

Begin the outer argument list before looking up symbol A. Each method needs its own pair of parentheses.

### 6.9  Collectors.groupingBy and aggregation

Pages 150 and 151  ·  [Original program](studies/first/Study59.java)  ·  [Revised program](studies/change/Study59.java)

**1.** Sum the positive quantities in place of counting their records.

```java
import java.util.*;
import java.util.stream.Collectors;
public class Study59 {
  public static void main(String[] args) {
    var q = List.of(10, 20, -5);
    var m = q.stream().collect(Collectors.groupingBy(
        x -> x > 0, Collectors.summingInt(x -> x)));
    System.out.println(m.get(true));
  }
}
```

**Revised output**

```text
30
```

The positive group contains two events. Their quantities add to thirty, so the second result measures volume on that side.

**2.** Where would a quantity of zero be grouped by the current predicate, and would it increase the count of that group?

Zero fails the strict positive test and enters the false group. Its inclusion increases the record count even though zero contributes no additional volume.

**Repair to the original program, line 5**

```java
    var q = List.of(10, 20, -5);
```

The semicolon after the list of signed quantities separates its construction from the grouping operation.

### 6.10  Optional.orElse and orElseGet

Pages 152 and 153  ·  [Original program](studies/first/Study60.java)  ·  [Revised program](studies/change/Study60.java)

**1.** Pass a supplier for the fallback rather than calling it as an argument.

```java
import java.util.*;
public class Study60 {
  static int backup() {
    System.out.println("backup requested");
    return 24;
  }
  public static void main(String[] args) {
    var price = Optional.of(25);
    System.out.println(price.orElseGet(Study60::backup));
  }
}
```

**Revised output**

```text
25
```

Both runs retain the observed price. The diagnostic line disappears because the supplier never runs when a quote is present.

**2.** If the optional price were empty, which fallback form would call `backup`, and what number would the caller receive?

Both forms would call the fallback once and deliver twenty-four. Their difference in this example becomes visible when an observed value already exists.

**Repair to the original program, line 8**

```java
    var price = Optional.of(25);
```

Bind the observed optional price with the equals sign before evaluating either fallback policy.

### Chapter 6 review, pages 154 and 155

**1.** Prices arrive in the order 8, 2, 6, 1. Predict the output of `limit(2).sorted()` and `sorted().limit(2)` on fresh ordered streams when each pipeline collects its result into a list.

Limit the stream first and the sorter receives eight and two, returning two and eight. Sort all four prices first and their order becomes one, two, six, eight. Now the limit selects one and two, the smallest prices observed.

**2.** Suppose a fallback method logs a data request before returning a replacement price. The optional quote already contains 25. What happens with `orElse(fetch())` and how would a supplier change the trace?

Both forms return the present quote of 25. Ordinary argument evaluation runs `fetch()` before `orElse` starts, so the log gains an entry. Use `orElseGet(() -> fetch())` to defer the request until a price is absent.

**3.** Two batches contain the quantities 30 and 10 in the first, then 25 in the second. How would a stream count batches, count executions and calculate total volume?

Call `batches.stream().count()` to count two batches. On a fresh stream use `flatMap(List::stream).count()` to count three executions. Another fresh traversal with `flatMap(List::stream).mapToInt(Integer::intValue).sum()` returns the combined quantity of sixty-five shares. Each traversal starts again because a consumed stream cannot be reused.

## Chapter 7

**Exceptions, I/O, decimals and time**

### 7.1  Integer.parseInt and try-catch blocks

Pages 157 and 158  ·  [Original program](studies/first/Study61.java)  ·  [Revised program](studies/change/Study61.java)

**1.** Replace the final zero with the uppercase letter O.

```java
public class Study61 {
  public static void main(String[] args) {
    String raw = "4O";
    try {
      System.out.println(Integer.parseInt(raw));
    } catch (NumberFormatException e) {
      System.out.println("bad quantity");
    }
  }
}
```

**Revised output**

```text
bad quantity
```

The letter O resembles a zero on the screen. The exception preserves evidence of the malformed quantity before it can enter the ledger.

**2.** Would the original conversion accept `" 40 "` with intact leading and trailing spaces, and where should normalization occur?

The integer parser rejects those spaces. When the feed permits surrounding whitespace, apply `strip()` before parsing while retaining the original text for diagnostics.

**Repair to the original program, line 3**

```java
    String raw = "40";
```

The feed quantity is stored as a quoted string. Remove the comma ahead of that string literal.

### 7.2  Multi-catch exception handlers

Pages 159 and 160  ·  [Original program](studies/first/Study62.java)  ·  [Revised program](studies/change/Study62.java)

**1.** Feed the conversion a letter so failure occurs before division.

```java
public class Study62 {
  public static void main(String[] args) {
    try {
      int n = Integer.parseInt("x");
      System.out.println(100 / n);
    } catch (NumberFormatException |
             ArithmeticException e) {
      System.out.println(e.getClass().getSimpleName());
    }
  }
}
```

**Revised output**

```text
NumberFormatException
```

Zero passes conversion but triggers an arithmetic error in the next statement. The letter stops the conversion itself, which explains the new exception name.

**2.** What number reaches the printer if the parser receives the text `"4"` and neither exception branch is needed?

The conversion yields the integer four, which divides one hundred into twenty-five. Control leaves the protected block without entering the shared exception handler.

**Repair to the original program, line 8**

```java
      System.out.println(e.getClass().getSimpleName());
```

Follow the chain through both method calls on the exception. One more right parenthesis closes the outer output call.

### 7.3  Return paths through finally

Pages 161 and 162  ·  [Original program](studies/first/Study63.java)  ·  [Revised program](studies/change/Study63.java)

**1.** Allow the request to reach the acceptance line.

```java
public class Study63 {
  public static void main(String[] args) {
    boolean valid = true;
    try {
      if (!valid) return;
      System.out.println("accepted");
    } finally {
      System.out.println("attempt ended");
    }
  }
}
```

**Revised output**

```text
accepted
attempt ended
```

Invalid requests return before the acceptance message. Both paths still record the end of one attempt, so the two lines measure different counts.

**2.** Would the cleanup line still appear if the protected block threw an uncaught exception instead of returning early?

Ordinary exception propagation runs the `finally` block before leaving the method. The cleanup message would appear even as the exception continued to the caller.

**Repair to the original program, line 3**

```java
    boolean valid = false;
```

End the flag declaration after the boolean literal, before the protected block tests it.

### 7.4  AutoCloseable and try-with-resources

Pages 163 and 164  ·  [Original program](studies/first/Study64.java)  ·  [Revised program](studies/change/Study64.java)

**1.** Move the finish message into the resource block, after the read.

```java
public class Study64 {
  static class Feed implements AutoCloseable {
    public void close() {
      System.out.println("closed");
    }
  }
  public static void main(String[] args) {
    try (var x = new Feed()) {
      System.out.println("read");
      System.out.println("finish");
    }
  }
}
```

**Revised output**

```text
read
finish
closed
```

The original trace closes the feed before reporting completion. With the message inside the block, the resource remains open at the moment the program prints it.

**2.** If a second resource is declared after the first in the same protected header, which one closes first?

Resources close in reverse declaration order. The later resource closes first, allowing it to finish any cleanup that still requires the earlier resource.

**Repair to the original program, line 11**

```java
    System.out.println("finish");
```

The completion label begins the argument list. No separator should precede its opening quotation mark.

### 7.5  BufferedReader.readLine and end of file

Pages 165 and 166  ·  [Original program](studies/first/Study65.java)  ·  [Revised program](studies/change/Study65.java)

**1.** Remove the second line from the in-memory file.

```java
import java.io.*;
public class Study65 {
  public static void main(String[] args)
      throws IOException {
    var src = new StringReader("E1");
    try (var r = new BufferedReader(src)) {
      r.readLine();
      System.out.println(r.readLine());
    }
  }
}
```

**Revised output**

```text
null
```

Both runs consume E1 on the first read. What follows depends on whether another line exists. If it does, the reader returns E2. Otherwise it reports exhaustion.

**2.** How would an empty second line differ from a missing second line when the program calls the reader twice?

Each blank line yields an empty string and prints a blank line. End of input instead produces a null reference, printed here as `null`.

**Repair to the original program, line 8**

```java
      System.out.println(r.readLine());
```

Restore the left parenthesis before the reader expression. The inner empty pair invokes the next line read.

### 7.6  String length and UTF-8 byte encoding

Pages 167 and 168  ·  [Original program](studies/first/Study66.java)  ·  [Revised program](studies/change/Study66.java)

**1.** Replace the euro sign escape with the letter B.

```java
import java.nio.charset.StandardCharsets;
public class Study66 {
  public static void main(String[] args) {
    String s = "AB";
    var b = s.getBytes(StandardCharsets.UTF_8);
    System.out.println(s.length());
    System.out.println(b.length);
  }
}
```

**Revised output**

```text
2
2
```

Both strings use two UTF-16 code units. UTF-8 needs three bytes for the euro sign and one for B, so the byte count changes while the string length stays fixed.

**2.** Could the number of encoded bytes serve as a reliable index for the second character in an arbitrary UTF-8 symbol?

No. Earlier characters can occupy several bytes, so character positions and byte offsets diverge. Decode the byte sequence before interpreting character positions.

**Repair to the original program, line 4**

```java
    String s = "A\u20AC";
```

Put the opening quote before A so the letter and Unicode escape form one string.

### 7.7  ByteBuffer and byte order

Pages 169 and 170  ·  [Original program](studies/first/Study67.java)  ·  [Revised program](studies/change/Study67.java)

**1.** Change the order used to read the same two bytes.

```java
import java.nio.*;
public class Study67 {
  public static void main(String[] args) {
    byte[] raw = {1, 2};
    var b = ByteBuffer.wrap(raw);
    b.order(ByteOrder.LITTLE_ENDIAN);
    System.out.println(b.getShort());
  }
}
```

**Revised output**

```text
513
```

With the first byte worth 256 units, the value is 258. Little-endian interpretation weights the second byte by 256, enough to turn the same message into a quantity of 513.

**2.** After one relative short read on this two-byte buffer, how many bytes remain for another short without rewinding?

Both bytes have been consumed. Another relative short read encounters insufficient remaining data and raises a buffer underflow unless the position is reset.

**Repair to the original program, line 4**

```java
    byte[] raw = {1, 2};
```

The raw bytes form an array initializer. Introduce the braces with assignment and retain the comma between bytes.

### 7.8  BigDecimal.setScale and RoundingMode

Pages 171 and 172  ·  [Original program](studies/first/Study68.java)  ·  [Revised program](studies/change/Study68.java)

**1.** Choose the nearest even final digit at this tie.

```java
import java.math.*;
public class Study68 {
  public static void main(String[] args) {
    var px = new BigDecimal("25.005");
    var r = RoundingMode.HALF_EVEN;
    System.out.println(px.setScale(2, r));
  }
}
```

**Revised output**

```text
25.00
```

Given a tie, the first rule rounds away from zero. Since the cent digit in 25.00 is even, the second policy retains it.

**2.** If the price becomes `25.015`, does the rounding choice still separate the two results when retaining two decimal places?

Both rules select 25.02. The nearest even cent lies above this tie, so the even choice coincides with the positive half-up choice.

**Repair to the original program, line 5**

```java
    var r = RoundingMode.HALF_UP;
```

Select the rounding constant after the equals sign. Remove the comma before the enum name.

### 7.9  OffsetDateTime and conversion to Instant

Pages 173 and 174  ·  [Original program](studies/first/Study69.java)  ·  [Revised program](studies/change/Study69.java)

**1.** Keep the local clock reading and reduce its UTC offset by an hour.

```java
import java.time.OffsetDateTime;
public class Study69 {
  public static void main(String[] args) {
    String local = "2024-11-03T01:30:00";
    var t = OffsetDateTime.parse(local + "-05:00");
    System.out.println(t.toInstant());
  }
}
```

**Revised output**

```text
2024-11-03T06:30:00Z
```

The second clock lags UTC by five hours. That moves the observation forward an hour even though the displayed local time is unchanged.

**2.** What local time with offset minus five hours would describe the same instant as `01:30` at minus four hours?

Subtract an hour from the original local reading to obtain `00:30` at minus five hours. Both representations convert to `05:30` UTC.

**Repair to the original program, line 6**

```java
    System.out.println(t.toInstant());
```

The conversion to an instant takes no arguments. Its own parentheses leave the surrounding print method open.

### 7.10  ZonedDateTime.plusDays and plusHours

Pages 175 and 176  ·  [Original program](studies/first/Study70.java)  ·  [Revised program](studies/change/Study70.java)

**1.** Move forward twenty-four hours instead of one calendar day.

```java
import java.time.*;
public class Study70 {
  public static void main(String[] args) {
    var zone = ZoneId.of("America/New_York");
    var day = LocalDate.of(2024, 3, 9);
    var start = day.atTime(12, 0).atZone(zone);
    System.out.println(start.plusHours(24));
  }
}
```

**Revised output**

```text
2024-03-10T13:00-04:00[America/New_York]
```

New York advanced its clocks that weekend. The next local noon lies twenty-three hours away, so the elapsed-time calculation lands at one in the afternoon.

**2.** Would the calendar and elapsed methods agree for a noon start on March 11, 2024 in the same zone?

That interval contains no offset transition. Both methods advance to local noon the following day, with twenty-four elapsed hours separating the observations.

**Repair to the original program, line 4**

```java
    var zone = ZoneId.of("America/New_York");
```

Terminate the zone lookup declaration before constructing the calendar date that uses it.

### Chapter 7 review, pages 177 and 178

**1.** One record contains `"12O"`, ending in the capital letter O. Which exception follows from `Integer.parseInt`, and why should an importer retain the original text when handling this case?

Java raises `NumberFormatException` before any arithmetic takes place. Keep the original value alongside its row identifier to distinguish a transcription error from a valid zero. The recovery path can then report the record without changing the position balance.

**2.** Two fills cost `"10.005"` each. Use decimal arithmetic and half-up rounding to two places. How do the invoice totals compare when each fill is rounded first and when the sum is rounded once?

Each fill becomes 10.01 if rounded on its own, giving 20.02 in total. The unrounded sum is 20.010 and yields 20.01 after one rounding. Both calculations follow the same tie rule, but the earlier rounding adds a cent.

**3.** One event carries the timestamp `2025-01-02T09:30:00-05:00` and the desk receives it at `2025-01-02T14:30:02Z`. What elapsed time do the two clocks imply if synchronized, and which Java representation supports this comparison?

Convert both timestamps to `Instant` values after parsing their offsets. The first clock corresponds to 14:30:00 UTC and the second reads two seconds later. The difference measures the delay from the reported event to receipt on the synchronized-clock assumption.

## Chapter 8

**Concurrency, reflection and tests**

### 8.1  Thread.run, start and join

Pages 180 and 181  ·  [Original program](studies/first/Study71.java)  ·  [Revised program](studies/change/Study71.java)

**1.** Start the worker before waiting for its completion with `join`.

```java
public class Study71 {
  public static void main(String[] args)
      throws InterruptedException {
    var t = new Thread(() -> {
      var x = Thread.currentThread();
      System.out.println(x.getName());
    }, "feed");
    t.start();
    t.join();
  }
}
```

**Revised output**

```text
feed
```

With the ordinary method call, the main thread prints its own name. Once started, the worker prints the distinct name assigned to it.

**2.** Can the worker be started a second time after it has finished and the call to `join` has returned?

Each thread instance can start once. After termination, another call to start raises an illegal thread state exception, so create a fresh worker.

**Repair to the original program, line 6**

```java
      System.out.println(x.getName());
```

Give the worker's name to the printer without a leading comma. The inner call retrieves that name.

### 8.2  AtomicInteger.compareAndSet

Pages 182 and 183  ·  [Original program](studies/first/Study72.java)  ·  [Revised program](studies/change/Study72.java)

**1.** Use the actual current sequence number as the expected value.

```java
import java.util.concurrent.atomic.*;
public class Study72 {
  public static void main(String[] args) {
    var next = new AtomicInteger(12);
    boolean won = next.compareAndSet(12, 13);
    System.out.println(won);
    System.out.println(next.get());
  }
}
```

**Revised output**

```text
true
13
```

Twelve remains in the counter after the stale expectation fails. Given a match, one atomic update can reserve the sequence number without a separate read and write.

**2.** If a successful update is repeated with the same expectation and replacement, what does the second comparison report?

The first success stores thirteen. Another attempt expecting twelve finds a different value, returns false and leaves thirteen intact without another increment.

**Repair to the original program, line 7**

```java
    System.out.println(next.get());
```

Restore the opening parenthesis before the atomic read. The existing final pair closes two separate invocations.

### 8.3  AtomicLong.getAndAdd and addAndGet

Pages 184 and 185  ·  [Original program](studies/first/Study73.java)  ·  [Revised program](studies/change/Study73.java)

**1.** Ask the update to return the new cumulative quantity.

```java
import java.util.concurrent.atomic.*;
public class Study73 {
  public static void main(String[] args) {
    var q = new AtomicLong(40);
    long report = q.addAndGet(60);
    System.out.println(report);
    System.out.println(q.get());
  }
}
```

**Revised output**

```text
100
100
```

Both counters finish at one hundred shares. The first call exposes the previous forty, which could be mistaken for the new total in an execution report.

**2.** How would an atomic addition of minus ten affect a counter holding forty when the caller inspects it afterward?

The counter stores thirty because the supplied change is signed. Atomicity protects the update but imposes no policy against reductions or negative balances.

**Repair to the original program, line 4**

```java
    var q = new AtomicLong(40);
```

Finish creating the atomic counter before applying the first increment. The semicolon follows the constructor.

### 8.4  ArrayBlockingQueue capacity and offer

Pages 186 and 187  ·  [Original program](studies/first/Study74.java)  ·  [Revised program](studies/change/Study74.java)

**1.** Increase capacity by one and observe both the result and the size.

```java
import java.util.concurrent.*;
public class Study74 {
  public static void main(String[] args) {
    var q = new ArrayBlockingQueue<String>(2);
    q.offer("E1");
    System.out.println(q.offer("E2"));
    System.out.println(q.size());
  }
}
```

**Revised output**

```text
true
2
```

One available slot is occupied by E1 before E2 arrives. The expanded queue accepts both, but a real feed still needs a policy for the next failed offer.

**2.** After the first event is consumed, could the rejected event be offered again to the original one-slot queue?

Removal of the first event frees its slot. Another offer of E2 can succeed if another producer has not occupied that slot first.

**Repair to the original program, line 4**

```java
    var q = new ArrayBlockingQueue<String>(1);
```

The queue reference requires assignment to a new bounded queue. Keep its capacity inside the constructor parentheses.

### 8.5  Executor submission and Future.get

Pages 188 and 189  ·  [Original program](studies/first/Study75.java)  ·  [Revised program](studies/change/Study75.java)

**1.** Subtract the five-cent fee inside the submitted task.

```java
import java.util.concurrent.*;
public class Study75 {
  public static void main(String[] args)
      throws Exception {
    var pool = Executors.newSingleThreadExecutor();
    try {
      Future<Integer> f = pool.submit(() -> 40 * 25 - 5);
      System.out.println(f.get());
    } finally {
      pool.shutdown();
    }
  }
}
```

**Revised output**

```text
995
```

The receiving thread performs no calculation beyond retrieving the result. Once the task deducts the fee, the result falls by five cents.

**2.** Which exception reaches a waiting caller if the submitted task fails by throwing an arithmetic exception during its calculation?

The future reports an `ExecutionException` through its get method. Inspect the cause to recover the arithmetic failure that occurred inside the worker.

**Repair to the original program, line 7**

```java
      Future<Integer> f = pool.submit(() -> 40 * 25);
```

Remove the comma between assignment and task submission. The empty parentheses belong to the lambda inside the call.

### 8.6  CompletableFuture.thenApply and join

Pages 190 and 191  ·  [Original program](studies/first/Study76.java)  ·  [Revised program](studies/change/Study76.java)

**1.** Join the original stage rather than the derived stage.

```java
import java.util.concurrent.*;
public class Study76 {
  public static void main(String[] args) {
    var gross = CompletableFuture.completedFuture(40);
    var net = gross.thenApply(x -> x - 3);
    System.out.println(gross.join());
  }
}
```

**Revised output**

```text
40
```

Although the new stage holds the fee-adjusted amount, the original future retains the gross result. Both remain available for reconciliation.

**2.** What happens if two separate fee stages both derive from the same gross stage, subtracting three and five from forty?

Each stage receives the original forty. Their results are thirty-seven and thirty-five, since neither stage consumes the result produced by the other.

**Repair to the original program, line 6**

```java
    System.out.println(net.join());
```

Once the net stage has been joined, the print operation still needs its own closing parenthesis.

### 8.7  CountDownLatch and signal counts

Pages 192 and 193  ·  [Original program](studies/first/Study77.java)  ·  [Revised program](studies/change/Study77.java)

**1.** Signal arrival of the second input before checking readiness.

```java
import java.util.concurrent.*;
public class Study77 {
  public static void main(String[] args) {
    var ready = new CountDownLatch(2);
    ready.countDown();
    ready.countDown();
    System.out.println(ready.getCount());
  }
}
```

**Revised output**

```text
0
```

One missing input keeps the gate closed to a caller of `await`. After both signals the count is zero and a waiting caller may proceed.

**2.** What would a third countdown do after both required inputs had already signaled and the count reached zero?

Further calls leave the count at zero. The latch remains open, so a separate coordination cycle requires a new latch or another synchronization mechanism.

**Repair to the original program, line 4**

```java
    var ready = new CountDownLatch(2);
```

Place the semicolon after the latch constructor, keeping the signal count inside its parentheses.

### 8.8  Object monitors and synchronized blocks

Pages 194 and 195  ·  [Original program](studies/first/Study78.java)  ·  [Revised program](studies/change/Study78.java)

**1.** Enter a monitor belonging to another object before checking `gate`.

```java
public class Study78 {
  public static void main(String[] args) {
    Object gate = new Object();
    synchronized (new Object()) {
      System.out.println(Thread.holdsLock(gate));
    }
  }
}
```

**Revised output**

```text
false
```

The check fails even though execution still occurs inside a synchronized block. Writers protecting one balance need to agree on the same lock object.

**2.** Does leaving a synchronized block through an exception keep its monitor locked until the worker thread exits?

No. Java releases the monitor upon leaving the block, even during exception propagation, allowing another thread to acquire that same lock afterward.

**Repair to the original program, line 5**

```java
      System.out.println(Thread.holdsLock(gate));
```

The monitor query is the complete argument. Eliminate the comma that introduces an empty argument before it.

### 8.9  Annotation retention and reflection

Pages 196 and 197  ·  [Original program](studies/first/Study79.java)  ·  [Revised program](studies/change/Study79.java)

**1.** Retain the annotation in the class file without exposing it through run-time reflection.

```java
import java.lang.annotation.*;
public class Study79 {
  @Retention(RetentionPolicy.CLASS)
  @interface Unit {}
  @Unit static class Price {}
  public static void main(String[] args) {
    var type = Price.class;
    boolean found = type.isAnnotationPresent(Unit.class);
    System.out.println(found);
  }
}
```

**Revised output**

```text
false
```

The first check can identify the annotated type when the program runs. Class-file retention alone makes the marker unavailable to this reflective query.

**2.** If the marker is removed from the price class, can runtime retention alone make the presence check succeed?

Retention determines whether an applied annotation survives for reflection. It cannot attach a missing declaration, so the inspected class would lack the marker.

**Repair to the original program, line 9**

```java
    System.out.println(found);
```

Open a parenthesized argument list around the stored annotation check result before printing it.

### 8.10  Explicit tests with AssertionError

Pages 198 and 199  ·  [Original program](studies/first/Study80.java)  ·  [Revised program](studies/change/Study80.java)

**1.** Remove the replayed final observation while preserving the expected total.

```java
public class Study80 {
  public static void main(String[] args) {
    int[] fills = {40, 60};
    int sum = 0;
    for (int x : fills) sum += x;
    try {
      if (sum != 100) throw new AssertionError();
      System.out.println("pass");
    } catch (AssertionError err) {
      System.out.println("position mismatch");
    }
  }
}
```

**Revised output**

```text
pass
```

The failed trial counted a second copy of the first forty shares. Agreement after removing it is evidence for this test case, though a live ledger would need execution identifiers to distinguish equal-sized trades.

**2.** Could two erroneous quantities still pass the total test if one overstates and the other understates the same number of shares?

Yes. Quantities fifty and fifty also sum to one hundred. Check individual execution identifiers and amounts to detect offsetting errors hidden by the aggregate.

**Repair to the original program, line 10**

```java
      System.out.println("position mismatch");
```

Restore the opening quote before the two-word diagnostic so the failure handler prints it as one string.

### Chapter 8 review, pages 200 and 201

**1.** Suppose an atomic counter begins at 12 and two workers both attempt `compareAndSet(12, 13)` with no intervening resets. How many calls succeed and which value does a later reader see?

Whichever worker performs the first successful comparison changes the value to thirteen as part of the same atomic operation. The other worker sees a mismatch. One call succeeds, the other returns false and the reader sees thirteen.

**2.** The queue has room for two pending executions. Three calls to `offer` occur with no removals. Predict the boolean results and explain what the third result requires from a reliable consumer pipeline.

Both slots fill on the first two successful offers, so the third call returns false. Responsibility for the rejected event stays with the caller, which can record it for recovery or retry once capacity becomes available.

**3.** Two threads each execute `synchronized (new Object())` around a shared balance update. What has each protected, and how should both writers select a monitor to prevent lost updates?

Each writer acquires a different monitor, so the two updates can overlap. Give both writers the same stable lock object and hold its monitor throughout the read, calculation and write to prevent one update from erasing the other.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  Source files, javac and the JVM

Exercise on page 17  ·  Solution on page 229

Reduce the order in `Cost.java` from 100 shares to 40. Keep the same price and calculate the new bill in cents.

Replace the declaration of `shares` in `main`. Each of the 40 shares costs 2,503 cents, so the multiplication gives 100,120 cents. The console prints `100120` without a thousands separator.

```java
int shares = 40;
```

### Exercise 2  9.2 Primitive types, casts and var

Exercise on page 204  ·  Solution on page 229

Set `filled` to 100 in `Fraction.java`. Compare both fractions and the partial flag. How many shares would remain outside complete lots of ten on an order of 105?

Use the first line in place of the old declaration. Append the second line at the end of `main`. Both divisions now give one, and `filled < ordered` fails. The display reads `1.0 1.0 false`. Ten complete lots account for 100 shares, leaving 5 on the next line.

```java
int filled = 100;
System.out.println(105 % 10);
```

### Exercise 3  9.4 Array traversal with indexed for loops

Exercise on page 207  ·  Solution on page 229

Exchange the two quantities in `Average.java` without moving the prices. Recalculate the average and check that every quantity has a price.

Use `int[] q = {60, 40};` and insert the check below after both arrays have been declared. Since the arrays match in length, the loop adds 150,000 and 100,200 cents. Divide the sum by 100 shares to obtain `2502.0`. Unequal lengths now fail the check before the loop starts.

```java
if (q.length != p.length)
    throw new IllegalArgumentException("Length");
```

### Exercise 4  9.6 Constructors and private fields

Exercise on page 210  ·  Solution on page 230

Give `copy` its own balance in `Balance.java` with the same initial value as `desk`. What will each account hold after both updates?

Replace the old assignment. Forty shares go to the new object, which started at zero. Sixty reach the desk, so the print statement displays `60`. The modifier `final` on the reference would prevent reassignment, though calls to `apply` could still change the balance.

```java
Balance copy = new Balance(desk.read());
```

### Exercise 5  9.10 Interfaces, overrides and lambdas

Exercise on page 215  ·  Solution on page 230

Divide the 100 shares in `Rates.java` into two equal fills. Compare the three charges and explain why the last two agree.

Replace the last print statement. While the linear charge is 200 cents, the minimum schedule charges 100 for one invoice or 50 for each of the two fills. Both totals reach 100 here. The original split of 40 and 60 would charge 50 plus 60 if invoiced separately.

```java
System.out.println(minimum.charge(50)
                 + minimum.charge(50));
```

### Exercise 6  9.11 Abstract classes and inheritance

Exercise on page 216  ·  Solution on page 230

Call `charge` with zero in `Checked.java`. Does the subclass calculate a fee? Explain which declaration keeps the check in place.

Use this statement in `main`. The base method throws `IllegalArgumentException` with the message `Size` before it calls `variable`. Because `charge` is `final`, a subclass cannot override it. On the class `PerShare` it prevents another subclass.

```java
System.out.println(fee.charge(0));
```

### Exercise 7  9.13 BigDecimal arithmetic and rounding

Exercise on page 219  ·  Solution on page 231

Compare `BigDecimal` amounts built from `"25.0"` and `"25.00"` in `Decimals.java`. Would a hash map treat them as one key?

Append these lines in `main`. The numeric comparison returns 0. Since the scales are one and two, `equals` returns `false`. Both keys can coexist in a hash map. Use an agreed scale before insertion if the desk treats these spellings as the same price.

```java
var x = new BigDecimal("25.0");
var y = new BigDecimal("25.00");
System.out.println(x.compareTo(y));
System.out.println(x.equals(y));
```

### Exercise 8  9.14 File I/O and exception chaining

Exercise on page 220  ·  Solution on page 231

Leave the last quantity empty in `data.txt` and run `Reader.java`. Will the program publish the first forty shares as a total?

Save these two lines as the input file. The negative split limit preserves the empty field after the comma on the last line. Conversion fails on the empty string. The handler throws `IllegalArgumentException` with the message `Quantity` before any total is printed. Restore the second quantity to 60 for the original run.

```java
E1,40
E2,
```

### Exercise 9  9.16 ExecutorService and Future results

Exercise on page 223  ·  Solution on page 232

Work out the original sum in `Tasks.java`. Make the second task multiply the largest `long` by two with overflow checking. Where does the caller learn of the failure?

The first task gives 100,000 cents and the second 150,300, a total of 250,300. Replace the declaration of `b`. The worker throws `ArithmeticException` and the caller receives `ExecutionException` from `b.get()` with the arithmetic error as its cause. No revised total is printed.

```java
Future<Long> b = pool.submit(() ->
    Math.multiplyExact(Long.MAX_VALUE, 2L));
```

### Exercise 10  9.18 Exception tests and assertions

Exercise on page 226  ·  Solution on page 232

Remove the conflict check from `Reconcile.java`, recompile it with `Tests.java` and run the tests. Which case fails? Restore the check.

Keep the closing brace of the insertion branch. Without its `else if`, the second price for E1 passes unnoticed and the last test raises `AssertionError` with `Conflict ignored`. Restore the branch immediately after the insertion block and recompile both files. The expected exception now reaches the handler and the tests print `OK`.

```java
else if (!prior.equals(f)) {
    throw new IllegalArgumentException(f.id());
}
```

### Exercise 11  9.19 Record varargs and enum switches

Exercise on page 227  ·  Solution on page 233

Compute both costs in `Shortfall.java`. Explain the sign on the sale and check both results with one test.

The buyer pays 100 cents above the reference before fees. On a sale those 100 cents favor the seller. Two charges of ten cents enter both costs with a positive sign, giving 120 for the purchase and minus 80 for the sale. Append this check in `main` after the two print statements.

```java
if (cost(Side.BUY, a, b) != 120
        || cost(Side.SELL, a, b) != -80)
    throw new AssertionError();
```
