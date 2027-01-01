# Bash | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 200 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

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

**Commands, words and quotes**

### 1.1  Command arguments and printf

Pages 19 and 20  ·  [Original program](studies/first/Study01.sh)  ·  [Revised program](studies/change/Study01.sh)

**1.** Make both symbols travel in one argument.

```bash
printf '[%s]\n' 'ABC XYZ'
```

**Revised output**

```text
[ABC XYZ]
```

The space between the names survives inside the quotes. One argument now supplies the whole string, so the command uses its format once.

**2.** How many times does the format run if the two names are followed by one empty quoted word?

Three arguments reach the format after the format string itself. The last is empty and produces a line containing just `[]`.

**Repair to the original program, line 1**

```bash
printf '[%s]\n' ABC XYZ
```

Choose the string conversion for symbol names. The format is interpreted by printf after quote removal.

### 1.2  Variable assignment and quote types

Pages 21 and 22  ·  [Original program](studies/first/Study02.sh)  ·  [Revised program](studies/change/Study02.sh)

**1.** Keep the dollar sign and the letters visible in the report.

```bash
sym=ALFA
printf 'Symbol %s\n' '$sym'
```

**Revised output**

```text
Symbol $sym
```

Single quotes suppress parameter expansion. They disappear before the command reads the argument, leaving four literal characters where the name of the instrument used to appear.

**2.** What would `printf '%s\n' "sym"` display once the assignment has finished?

It prints the letters sym. Double quotes allow expansion, but a dollar sign must introduce the reference to the stored value.

**Repair to the original program, line 1**

```bash
sym=ALFA
```

The space makes the symbol name a command. Keep assignment words together through the equals sign.

### 1.3  Braces around parameter names

Pages 23 and 24  ·  [Original program](studies/first/Study03.sh)  ·  [Revised program](studies/change/Study03.sh)

**1.** Remove the braces but keep the trailing digit.

```bash
id=QX
id2=ZZ
printf '%s\n' "$id2"
```

**Revised output**

```text
ZZ
```

The first version attaches 2 to QX. The second refers to a different variable whose name ends in 2. The missing variable could leave a filename blank at this point.

**2.** How would you attach the letters USD to the value in `id2` while leaving the name unambiguous?

Write `"${id2}USD"`. The closing brace ends the name after the digit, so the resulting argument contains ZZUSD.

**Repair to the original program, line 3**

```bash
printf '%s\n' "${id}2"
```

End the parameter name before the suffix. The exclamation mark after the name cannot mark this boundary.

### 1.4  Comments and word boundaries

Pages 25 and 26  ·  [Original program](studies/first/Study04.sh)  ·  [Revised program](studies/change/Study04.sh)

**1.** Insert one space before the first number sign.

```bash
printf '<%s>\n' order #7 # duplicate
```

**Revised output**

```text
<order>
```

The identifier loses its numeric suffix because the comment now starts sooner. Quote the full identifier whenever spaces and number signs both belong to it.

**2.** Where could a quote protect the full text `order #7` without retaining the explanatory comment?

Write `'order #7'` as the argument. Leave the space and second number sign outside the closing quote so the comment can begin.

**Repair to the original program, line 1**

```bash
printf '<%s>\n' order#7 # duplicate
```

The identifier contains letters and punctuation. Pass it to a text conversion rather than an integer conversion.

### 1.5  Escaped spaces in unquoted words

Pages 27 and 28  ·  [Original program](studies/first/Study05.sh)  ·  [Revised program](studies/change/Study05.sh)

**1.** Remove the escape before the city name's internal space.

```bash
printf '[%s]\n' New York XNAS
```

**Revised output**

```text
[New]
[York]
[XNAS]
```

New and York now occupy two lines. XNAS has moved to argument three, even though no visible letter changed. The same split can move a filename into an option's value.

**2.** How would you pass a literal backslash between the two city names without splitting the argument?

Use a single quoted word such as `'New\York'`. Everything between the quotes survives, including the backslash that otherwise serves as an escape.

**Repair to the original program, line 1**

```bash
printf '[%s]\n' New\ York XNAS
```

The second word starts a quoted region that never closes. Preserve just the space or quote the complete name.

### 1.6  Backslash and line continuation

Pages 29 and 30  ·  [Original program](studies/first/Study06.sh)  ·  [Revised program](studies/change/Study06.sh)

**1.** Keep the continuation but remove the space after ABC.

```bash
printf '%s\n' ABC\
XYZ
```

**Revised output**

```text
ABCXYZ
```

The newline vanishes in both versions. Without a remaining separator, Bash joins the last three letters to the first three and supplies one symbol.

**2.** What happens to the continuation if one invisible space follows the final backslash?

The backslash protects the space. The newline is then free to end the command and Bash tries to run XYZ as a new command.

**Repair to the original program, line 1**

```bash
printf '%s\n' ABC \
```

The parenthesis starts shell syntax here. Continue the line with a backslash immediately before the newline.

### 1.7  ANSI-C quoting and tab escapes

Pages 31 and 32  ·  [Original program](studies/first/Study07.sh)  ·  [Revised program](studies/change/Study07.sh)

**1.** Use ordinary single quotes for the record.

```bash
row='A\t25'
printf '%s\n' "${#row}"
printf '%q\n' "$row"
```

**Revised output**

```text
5
A\\t25
```

The revised string gains a character. The conversion `%q` prints a shell-quoted representation, making the literal backslash distinguishable from a tab.

**2.** Would a tab inside a quoted variable cause two arguments to reach the final print command?

Double quotes keep the expanded record together. Its tab remains data, and the diagnostic format can represent that byte within a single word.

**Repair to the original program, line 1**

```bash
row=$'A\t25'
```

The opening dollar and quote require a matching quote after the last price digit.

### 1.8  Format specifiers and width in printf

Pages 33 and 34  ·  [Original program](studies/first/Study08.sh)  ·  [Revised program](studies/change/Study08.sh)

**1.** Reserve three digits for the second magnitude and pad it with zeros.

```bash
label='move 4%'
printf '%s | %03d%%\n' "$label" 7
```

**Revised output**

```text
move 4% | 007%
```

The percent sign inside the label stays untouched. The numeric field gains two zeros because the width belongs to its conversion. Neither percent sign becomes an extra argument.

**2.** Which percent sign belongs to the label, and why does it survive without doubling?

The percent sign after 4 arrives as part of a data argument. The command interprets percent directives in its format string alone.

**Repair to the original program, line 2**

```bash
printf '%s | %d%%\n' "$label" 7
```

Keep the numeric conversion separate from the doubled percent sign that prints the unit.

### 1.9  Format reuse and missing arguments

Pages 35 and 36  ·  [Original program](studies/first/Study09.sh)  ·  [Revised program](studies/change/Study09.sh)

**1.** Omit the quantity associated with B.

```bash
printf '%s=%d\n' A 4 B
```

**Revised output**

```text
A=4
B=0
```

The revised report appears to show a valid zero. The source contained no such observation. Check the original argument count before relying on a number printed by the format.

**2.** Append `C 0` to the original command. Would an explicit zero make the third instrument disappear?

The extra arguments cause a third use of the format. Zero is a supplied numeric value, so the last line reads `C=0`.

**Repair to the original program, line 1**

```bash
printf '%s=%d\n' A 4 B 8
```

The second repetition needs an integer after B. The descriptive word cannot supply the missing quantity.

### 1.10  Variable output with printf -v

Pages 37 and 38  ·  [Original program](studies/first/Study10.sh)  ·  [Revised program](studies/change/Study10.sh)

**1.** Increase the numeric width to eight places.

```bash
seq=42
printf -v id 'T%08d' "$seq"
printf '%s %d\n' "$id" "${#id}"
```

**Revised output**

```text
T00000042 9
```

The prefix adds one character to the requested width. The identifier now contains nine characters even though the number still fits into two digits.

**2.** Does the variable receiving the formatted identifier contain a newline? Which part of the command decides?

The first format contains no newline escape and stores six characters. The later display adds its own newline without changing the saved identifier.

**Repair to the original program, line 2**

```bash
printf -v id 'T%05d' "$seq"
```

The target of formatted assignment follows variable naming rules. No digit can begin that name.

### Chapter 1 review, pages 39 and 40

**1.** Write a command that passes the venue name New York as one argument and the symbol ABC as the next. Use a single repeating format that makes every argument boundary visible.

Type `printf '<%s>\n' 'New York' ABC`. The quotes preserve the space in the first name. The format consumes one string on each use, so the output has two lines with the city and the symbol inside separate pairs of angle brackets.

**2.** Suppose `code=XY` and `code2=AB`. Which two argument spellings produce XY2 and AB in that order? Why might an incorrect spelling pass unnoticed during an early test?

Use `"${code}2"` and `"$code2"`. Braces mark the shorter name's endpoint. Both variables happen to exist, so a misplaced digit can produce a valid but unrelated identifier without triggering a missing-variable diagnostic.

**3.** Your market label contains the characters `5% #1`. Show how to store it intact and print it on one line. Which part prevents the percent sign from being treated as an instruction?

Store `label='5% #1'` and display it with `printf '%s\n' "$label"`. The quotes in the assignment keep the space and number sign. The separate constant format consumes the whole expanded value as data, including its percent sign.

## Chapter 2

**Parameter expansion**

### 2.1  Unset and empty parameter defaults

Pages 42 and 43  ·  [Original program](studies/first/Study11.sh)  ·  [Revised program](studies/change/Study11.sh)

**1.** Drop the colon from both fallback expressions.

```bash
venue=''
printf '<%s>\n' "${venue-LOCAL}"
unset venue
printf '<%s>\n' "${venue-LOCAL}"
```

**Revised output**

```text
<>
<LOCAL>
```

The first field is now empty because the assignment defined the variable. The command `unset` removes the binding before the second call, so LOCAL still appears there.

**2.** After the fallback prints LOCAL for the second time, what has happened to the variable itself?

It remains unset. The expansion supplies temporary text to the print command and performs no assignment back to the variable.

**Repair to the original program, line 2**

```bash
printf '<%s>\n' "${venue:-LOCAL}"
```

The braced value needs a recognized fallback operator. Spaces inside the braces do not supply one.

### 2.2  Default assignment with :=

Pages 44 and 45  ·  [Original program](studies/first/Study12.sh)  ·  [Revised program](studies/change/Study12.sh)

**1.** Supply X for the first print without assigning it.

```bash
unset market
printf '%s\n' "${market:-X}"
printf '%s\n' "${market:-Y}"
```

**Revised output**

```text
X
Y
```

Both versions display X first. The revised second expansion finds the name unbound and falls back to Y. Assignment was the reason the first version repeated X.

**2.** If the script started with `market=NY` in place of `unset market`, which lines would change?

Both would print NY. Any existing nonempty value wins before either fallback is considered, leaving the assignment branch unused.

**Repair to the original program, line 2**

```bash
printf '%s\n' "${market:=X}"
```

Use the pair of characters that both selects a fallback and saves it to the market name.

### 2.3  Alternate values with :+

Pages 46 and 47  ·  [Original program](studies/first/Study13.sh)  ·  [Revised program](studies/change/Study13.sh)

**1.** Make an empty but defined tag count as present.

```bash
tag='confirmed'
printf '[%s]\n' "${tag+present}"
tag=''
printf '[%s]\n' "${tag+present}"
```

**Revised output**

```text
[present]
[present]
```

Both assignments define tag. The original form treated the second one as absent for this test. Without the colon Bash keeps the label on both lines.

**2.** Could `tag=0` suppress the word present? Compare a zero quantity with an empty string.

Zero occupies one character. The parameter is set and nonempty, so the expansion produces the presence label regardless of its arithmetic value.

**Repair to the original program, line 2**

```bash
printf '[%s]\n' "${tag:+present}"
```

The colon begins an offset unless a recognized expansion operator follows. Restore the alternative-value operator.

### 2.4  Substring offsets and lengths

Pages 48 and 49  ·  [Original program](studies/first/Study14.sh)  ·  [Revised program](studies/change/Study14.sh)

**1.** Select the minutes rather than the hour.

```bash
stamp=202605141530
printf '%s\n' "${stamp:10:2}"
```

**Revised output**

```text
30
```

The year, month and day occupy the first eight characters. Another two skip the hour. Both fields have two digits, so length alone cannot reveal an incorrect offset.

**2.** How would you take the four digits that identify the month and day of the same timestamp?

Choose `"${stamp:4:4}"`. The offset skips the year and the length takes four characters, giving 0514 with the leading zero preserved.

**Repair to the original program, line 2**

```bash
printf '%s\n' "${stamp:8:2}"
```

The negative endpoint would precede the selected start. Request two characters from the current offset.

### 2.5  Negative offsets in substrings

Pages 50 and 51  ·  [Original program](studies/first/Study15.sh)  ·  [Revised program](studies/change/Study15.sh)

**1.** Close the gap before the minus sign.

```bash
code=ABCUSD
printf '%s\n' "${code:-3}"
```

**Revised output**

```text
ABCUSD
```

The first expression extracts the last three letters. The second asks for 3 if the value is missing or empty. Because the code is present it returns the full symbol.

**2.** How would you extract the first three characters without referring to the length of the currency suffix?

Use `"${code:0:3}"`. Position zero starts at the first character and the length of three stops after the letters ABC.

**Repair to the original program, line 2**

```bash
printf '%s\n' "${code: -3}"
```

The colon now announces a substring operation. Its arithmetic expression lacks an operand after the negation.

### 2.6  Prefix removal with # and ##

Pages 52 and 53  ·  [Original program](studies/first/Study16.sh)  ·  [Revised program](studies/change/Study16.sh)

**1.** Use the longest matching prefix.

```bash
path=raw/eu/ABC.tsv
printf '%s\n' "${path##*/}"
```

**Revised output**

```text
ABC.tsv
```

The extra sign moves the cut from the first slash to the last. The result is a filename without its directory components. The stored path itself remains intact.

**2.** If the input contains no slash, does the original expansion leave an empty filename?

The pattern has to match a prefix ending with a slash. No such prefix exists, so the complete original value survives.

**Repair to the original program, line 2**

```bash
printf '%s\n' "${path#*/}"
```

The path prefix is removed with number signs. Keep the star and the slash as the pattern.

### 2.7  Suffix removal with % and %%

Pages 54 and 55  ·  [Original program](studies/first/Study17.sh)  ·  [Revised program](studies/change/Study17.sh)

**1.** Remove the longest suffix that starts with a dot.

```bash
file=ABC.daily.csv.gz
printf '%s\n' "${file%%.*}"
```

**Revised output**

```text
ABC
```

The shorter cut removed the compression extension and retained the underlying filename. The longer cut removes the frequency as well, so two files from different intervals could end up with the same base.

**2.** How would the shortest suffix rule treat the file `.daily` whose first character is a dot?

The leading dot can start the matching suffix. The match consumes the full name and the remaining expansion is empty.

**Repair to the original program, line 2**

```bash
printf '%s\n' "${file%.*}"
```

The exclamation sign cannot introduce suffix removal after the variable name. Use the suffix pattern for an extension.

### 2.8  Single and global substitution

Pages 56 and 57  ·  [Original program](studies/first/Study18.sh)  ·  [Revised program](studies/change/Study18.sh)

**1.** Normalize both hyphens in the identifier.

```bash
key=ABC-EUR-OPEN
printf '%s\n' "${key//-/_}"
```

**Revised output**

```text
ABC_EUR_OPEN
```

The second hyphen now changes as well. If a hyphen also occurred inside a symbol, a global substitution would change that part of the identifier along with the intended separators.

**2.** Will a later print of `"$key"` show underscores after the substitution has already run?

The substitution generates a separate word for the command. Assign that word back to the variable if future uses should see the new spelling.

**Repair to the original program, line 2**

```bash
printf '%s\n' "${key/-/_}"
```

Specify both the old and new separators. The first slash marks the start of pattern replacement.

### 2.9  Uppercase conversion with ^ and ^^

Pages 58 and 59  ·  [Original program](studies/first/Study19.sh)  ·  [Revised program](studies/change/Study19.sh)

**1.** Convert every lowercase letter to uppercase.

```bash
export LC_ALL=C
ticker=abCxy
printf '%s\n' "${ticker^^}"
```

**Revised output**

```text
ABCXY
```

The C locale gives this example a stable alphabet. The original C already had the required case. Every other letter now matches it. Keep the vendor spelling as a separate field if case distinguishes instruments.

**2.** What if the very first letter is already uppercase and the remaining letters are lowercase?

The single caret considers the first character alone. Any existing uppercase character stays in place and the later lowercase letters survive.

**Repair to the original program, line 3**

```bash
printf '%s\n' "${ticker^}"
```

Letter conversion uses carets after the parameter name. Remove the unsupported modifier before trying a case rule.

### 2.10  Indirect expansion with ${!name}

Pages 60 and 61  ·  [Original program](studies/first/Study20.sh)  ·  [Revised program](studies/change/Study20.sh)

**1.** Make the selector refer to the buyer's quote.

```bash
bid=100
ask=105
field=bid
printf '%s\n' "$field" "${!field}"
```

**Revised output**

```text
bid
100
```

The first printed word tells us which field the code selected. The second follows that name to the quote itself. Both underlying prices remain unchanged.

**2.** How would the two outputs differ if the selector held the literal text `field`?

The first print would show field. Indirection retrieves the variable named field, whose own value is also field. Expansion stops after that lookup.

**Repair to the original program, line 3**

```bash
field=ask
```

Indirect expansion tries to interpret the contents as a variable name. Embedded spaces rule out that interpretation.

### Chapter 2 review, pages 62 and 63

**1.** One venue variable is unset, another is set to an empty string. Show the difference between `"${v-X}"` and `"${v:-X}"` for both states. Which expansion changes the variable?

Both expansions supply X for an unset variable. With an empty binding, the first supplies empty text and the second supplies X. Neither assigns the fallback. The assignment form `"${v:=X}"` can retain X for subsequent commands.

**2.** Given `path=raw/uk/ABC.daily.csv.gz`, isolate the filename and then strip the complete extension to leave ABC. Which two patterns do the work?

Set `file=${path##*/}` to remove the longest prefix ending at a slash. Then set `root=${file%%.*}`. The longest suffix starting with a dot begins after ABC, so the second result leaves the symbol alone.

**3.** The code `XS012USD` ends in a currency. Extract the currency from the right and the three digits from a fixed offset. Why does one of the offsets need a space?

Set `s=XS012USD`. The expansion `"${s: -3}"` selects USD and `"${s:2:3}"` gives 012. The space distinguishes a negative starting position from the fallback operator written as a colon followed by a minus sign.

## Chapter 3

**Integer arithmetic and arrays**

### 3.1  Arithmetic expansion and precedence

Pages 65 and 66  ·  [Original program](studies/first/Study21.sh)  ·  [Revised program](studies/change/Study21.sh)

**1.** Move the commission inside the multiplication.

```bash
q=12
price=100
fee=2
printf '%d\n' "$((q * (price + fee)))"
```

**Revised output**

```text
1224
```

Twelve charges now enter the bill. The extra eleven charges add 22 cents beyond the original total. The parentheses change which unit the fee belongs to.

**2.** What produces the digits in the answer, the double parentheses or the decimal print directive?

Arithmetic expansion computes an integer and supplies its representation as an argument. The format then interprets that argument for decimal display.

**Repair to the original program, line 4**

```bash
printf '%d\n' "$((q * price + fee))"
```

The parser has two multiplication operators without a quantity between them. Keep one product before adding the charge.

### 3.2  Signed division and remainder

Pages 67 and 68  ·  [Original program](studies/first/Study22.sh)  ·  [Revised program](studies/change/Study22.sh)

**1.** Apply the same lot split to a sale.

```bash
n=-27
printf '%d %d\n' "$((n / 10))" "$((n % 10))"
```

**Revised output**

```text
-2 -7
```

Two negative lots account for twenty shares sold. The remaining seven also have a minus sign. Ten times the quotient plus the remainder restores the signed quantity.

**2.** Which simple identity would let you check both signs of the lot calculation at once?

Multiply the quotient by ten and add the remainder. The result should equal the signed input after division truncates toward zero.

**Repair to the original program, line 2**

```bash
printf '%d %d\n' "$((n / 10))" "$((n % 10))"
```

The denominator should be the lot size. Reject an empty lot before attempting to compute a quotient.

### 3.3  Octal literals and the 10# prefix

Pages 69 and 70  ·  [Original program](studies/first/Study23.sh)  ·  [Revised program](studies/change/Study23.sh)

**1.** Treat the three characters as a padded decimal field.

```bash
raw=012
printf '%d\n' "$((10#$raw))"
```

**Revised output**

```text
12
```

One group of eight and two units gives the first result of ten. The decimal interpretation gives twelve. Both readings accept the same characters without an error message.

**2.** Which padded decimal inputs might fail outright if Bash assumes an octal base?

Values such as `008` contain a digit outside the octal alphabet. Validate decimal digits and specify base ten before using a padded positive field.

**Repair to the original program, line 1**

```bash
raw=012
```

The leading zero selects octal. Nine is a decimal digit outside that base. Mark the intended base before conversion.

### 3.4  Prefix and postfix increment

Pages 71 and 72  ·  [Original program](studies/first/Study24.sh)  ·  [Revised program](studies/change/Study24.sh)

**1.** Increase the variable before returning its value.

```bash
seq=9
used=$((++seq))
printf 'used=%d next=%d\n' "$used" "$seq"
```

**Revised output**

```text
used=10 next=10
```

The stored counter reaches ten in either version. The identifier handed to the report changes from nine to ten. The final state alone cannot recover which one was used.

**2.** If you print `seq` again after assigning the expression's result, will that print advance it another time?

The variable stays fixed each time you read it. Once the assignment completes, the sequence remains ten until another update runs.

**Repair to the original program, line 2**

```bash
used=$((seq++))
```

The first two plus signs complete the update. One more sign would need another arithmetic operand.

### 3.5  Exit status of arithmetic commands

Pages 73 and 74  ·  [Original program](studies/first/Study25.sh)  ·  [Revised program](studies/change/Study25.sh)

**1.** Start with two open shares and deduct one.

```bash
left=2
((left -= 1))
rc=$?
printf 'left=%d status=%d\n' "$left" "$rc"
```

**Revised output**

```text
left=1 status=0
```

The arithmetic still succeeds as a calculation. The remaining quantity is now nonzero, making the conditional command succeed as well. Capture the status before any later command overwrites it.

**2.** Why copy the exit status before writing a separate progress message to the terminal?

Each completed command updates the special parameter. Any successful progress message could replace the arithmetic status with its own zero status.

**Repair to the original program, line 2**

```bash
((left -= 1))
```

Count both closing parentheses and check that the subtraction has an amount on its right.

### 3.6  Indexed arrays and element counts

Pages 75 and 76  ·  [Original program](studies/first/Study26.sh)  ·  [Revised program](studies/change/Study26.sh)

**1.** Let the shell separate the two words of the first city.

```bash
venues=(New York London Tokyo)
printf '%d\n' "${#venues[@]}"
printf '%s\n' "${venues[1]}"
```

**Revised output**

```text
4
York
```

The array gains one element and London moves to position two. The lookup at position one now retrieves York. The quote can control the structure of a table before a loop ever sees it.

**2.** Which expansion selects the last city even if a fourth city is later appended?

Use `"${venues[-1]}"`. The negative subscript counts back from one past the highest occupied index, reaching the final assigned city.

**Repair to the original program, line 3**

```bash
printf '%s\n' "${venues[1]}"
```

The indexed array evaluates its subscript as arithmetic. The trailing plus sign needs a second term.

### 3.7  Sparse indices, unset and append

Pages 77 and 78  ·  [Original program](studies/first/Study27.sh)  ·  [Revised program](studies/change/Study27.sh)

**1.** Delete the highest existing index before appending.

```bash
a=(20 21 22)
unset 'a[2]'
a+=(23)
printf 'n=%d\n' "${#a[@]}"
printf 'index=%s\n' "${!a[@]}"
```

**Revised output**

```text
n=3
index=0
index=1
index=2
```

The first append used position three because position two survived. The second append reuses position two. Equal element counts conceal a different set of available indices.

**2.** Does the count of occupied elements identify the highest subscript in the original array after the append?

Both happen to equal three in this case. Another deletion below the top would reduce the count while leaving index three in place.

**Repair to the original program, line 3**

```bash
a+=(23)
```

Keep the final parenthesis when you append a batch, even if it holds one element.

### 3.8  Array expansion with @ and *

Pages 79 and 80  ·  [Original program](studies/first/Study28.sh)  ·  [Revised program](studies/change/Study28.sh)

**1.** Produce a single comma-separated label.

```bash
a=("ABC X" "DEF Y")
IFS=,
printf '[%s]\n' "${a[*]}"
```

**Revised output**

```text
[ABC X,DEF Y]
```

The original format runs twice. The revised command receives one string containing a comma between the two labels. Both embedded spaces remain part of their labels.

**2.** What happens when the same array expansion receives no elements but the print command still has its format?

The quoted at-sign expansion contributes no data arguments. Bash's print command supplies an empty string for its missing string field, producing empty brackets.

**Repair to the original program, line 3**

```bash
printf '[%s]\n' "${a[@]}"
```

The subscript fails before the format sees any values. Select the complete set of entries using the at sign.

### 3.9  Associative arrays with declare -A

Pages 81 and 82  ·  [Original program](studies/first/Study29.sh)  ·  [Revised program](studies/change/Study29.sh)

**1.** Request the lot size of a symbol missing from the table.

```bash
declare -A lot=([ABC]=100 [XYZ]=10)
symbol=DEF
printf '%s\n' "${lot[$symbol]:-1}"
```

**Revised output**

```text
1
```

The fallback supplies one. If the feed requires an explicit contract size, report the missing key before sizing an order. The valid number can conceal incomplete reference data.

**2.** If the table stores zero for the requested symbol, will the fallback lot of one take its place?

The stored text 0 is nonempty. The lookup therefore returns zero and the caller needs a separate check for positive lot sizes.

**Repair to the original program, line 3**

```bash
printf '%s\n' "${lot[$symbol]:-1}"
```

The fallback applies to a missing entry after a valid key has been selected. Any empty subscript fails earlier.

### 3.10  Line input with mapfile -t

Pages 83 and 84  ·  [Original program](studies/first/Study30.sh)  ·  [Revised program](studies/change/Study30.sh)

**1.** Preserve the line endings and inspect the representation.

```bash
mapfile ids <<'END'
ABC
XYZ
END
printf '%q\n' "${ids[@]}"
```

**Revised output**

```text
$'ABC\n'
$'XYZ\n'
```

The two strings now contain newline characters. Percent q exposes the hidden characters without sending them as real line breaks. The equality test against a three-letter ticker would fail.

**2.** Where does each record go when the command reads an empty line between two identifiers?

Each empty record gets its own array slot. With the newline stripped it becomes an empty string and the later identifier keeps its relative position.

**Repair to the original program, line 1**

```bash
mapfile -t ids <<'END'
```

The input delimiter needs removal, so choose the mapfile option that trims each record ending.

### Chapter 3 review, pages 85 and 86

**1.** Your vendor pads the count eight as `008`. Explain why a direct arithmetic expansion may fail, show a decimal conversion and divide the result into three-share lots and a remainder.

With `n=008`, use `v=$((10#$n))` after checking that the field consists of digits. The leading zero could otherwise select octal, where eight is invalid. Then `$((v / 3))` gives two whole lots and `$((v % 3))` leaves two shares.

**2.** Build an array containing Alpha Desk, Beta and Gamma. Remove Beta, then append Delta. Which indices remain and which expansion supplies each surviving name as one argument?

Use `a=('Alpha Desk' Beta Gamma)`, `unset 'a[1]'` and `a+=(Delta)` in order. The assigned indices are zero, two and three. The expansion `"${a[@]}"` preserves the space in the first name and omits the gap between indices.

**3.** Suppose `n=0`. Compare the value stored in `n` with the status of `((n++))`. Can a successful increment cause a failure branch to run?

The update leaves one in the variable, but the expression yields its old value of zero. Arithmetic commands translate a zero result into status one. The branch testing failure can therefore run even though the update took effect.

## Chapter 4

**Conditionals and pattern matching**

### 4.1  String and integer comparisons

Pages 88 and 89  ·  [Original program](studies/first/Study31.sh)  ·  [Revised program](studies/change/Study31.sh)

**1.** Compare the quantities by numerical value.

```bash
export LC_ALL=C
a=9
b=12
if [[ $a -lt $b ]]; then
  echo smaller
else
  echo other
fi
```

**Revised output**

```text
smaller
```

The digit 9 sorts after the initial 1 in the text 12. As integers, nine shares fall below twelve. Validate external input as bounded digits before using the arithmetic test.

**2.** Would the two original comparisons agree if `a=09` and `b=12` were both interpreted as text and as decimal?

Two-digit positive fields sort in the same order here. Specify decimal conversion for the numeric test because bare 09 can fail octal parsing.

**Repair to the original program, line 4**

```bash
if [[ $a < $b ]]; then
```

Put one comparison operator between the two strings. The second angle bracket appears where a value should be.

### 4.2  Nonempty string tests with -n

Pages 90 and 91  ·  [Original program](studies/first/Study32.sh)  ·  [Revised program](studies/change/Study32.sh)

**1.** Replace the zero with an empty value.

```bash
q=''
if [[ -n $q ]]; then
  echo supplied
else
  echo empty
fi
```

**Revised output**

```text
empty
```

The revised input contains no characters. Vendor feeds can require separate flags for missing and zero quantities before any arithmetic begins.

**2.** What conditional would test whether the variable exists even if its contents are empty?

Use `[[ -v q ]]`. This asks whether the variable has been set, whereas a length check also depends on the characters stored.

**Repair to the original program, line 2**

```bash
if [[ -n $q ]]; then
```

The length test needs its operand before the closing double brackets.

### 4.3  Quoted patterns in [[ ... ]]

Pages 92 and 93  ·  [Original program](studies/first/Study33.sh)  ·  [Revised program](studies/change/Study33.sh)

**1.** Make the star part of the required filename.

```bash
file=ABC.tsv
if [[ $file == "*.tsv" ]]; then
  echo eligible
else
  echo skipped
fi
```

**Revised output**

```text
skipped
```

The first comparison accepts any matching extension. The second requires a filename beginning with an actual star followed by the exact suffix, so ABC.tsv fails.

**2.** Does the filename pattern inside the conditional need a matching file on disk?

The test compares the value of the variable against a pattern. No directory search occurs, so the answer depends on the supplied text.

**Repair to the original program, line 2**

```bash
if [[ $file == *.tsv ]]; then
```

The pattern must follow the equality operator. Supply a star plus the expected extension to test the filename.

### 4.4  Regex anchors and the =~ operator

Pages 94 and 95  ·  [Original program](studies/first/Study34.sh)  ·  [Revised program](studies/change/Study34.sh)

**1.** Require the complete field to consist of digits.

```bash
raw='qty=42x'
pattern='^[0-9]+$'
if [[ $raw =~ $pattern ]]; then
  echo match
else
  echo reject
fi
```

**Revised output**

```text
reject
```

The earlier test found 42 inside the message. The two anchors now require the match to cover both the leading label and the trailing x, so the record fails.

**2.** How would you accept one or more digits after a fixed prefix and nothing else?

Store `^qty=[0-9]+$` as the expression. The anchors include the prefix in the full match and exclude the trailing letter in the sample.

**Repair to the original program, line 3**

```bash
if [[ $raw =~ $pattern ]]; then
```

The right operand is the expression to match. Supply the variable that holds the pattern before closing the test.

### 4.5  Capture groups in BASH_REMATCH

Pages 96 and 97  ·  [Original program](studies/first/Study35.sh)  ·  [Revised program](studies/change/Study35.sh)

**1.** Retrieve the numeric component.

```bash
row=ABC-405
re='^([A-Z]+)-([0-9]+)$'
if [[ $row =~ $re ]]; then
  printf '%s\n' "${BASH_REMATCH[2]}"
fi
```

**Revised output**

```text
405
```

Both versions match the same row. The second pair of parentheses surrounds the digits, so slot two holds the sequence. Save it before a later match updates the array.

**2.** What does the array element at index zero contain after the successful match?

It holds the full matched text, ABC-405. The numbered groups begin at one and expose smaller parts of that same match.

**Repair to the original program, line 4**

```bash
  printf '%s\n' "${BASH_REMATCH[1]}"
```

Check the capture number. Arithmetic inside the subscript must finish before the output command can run.

### 4.6  Compound conditions with && and ||

Pages 98 and 99  ·  [Original program](studies/first/Study36.sh)  ·  [Revised program](studies/change/Study36.sh)

**1.** Accept either an open market or a positive quantity.

```bash
market=OPEN
q=0
if [[ $market == OPEN || $q -gt 0 ]]; then
  echo pass
else
  echo stop
fi
```

**Revised output**

```text
pass
```

The open status now admits a zero-size record. That change weakens the gate even though every individual comparison is unchanged.

**2.** If quantity is negative while the market stays open, which business rule does the revised condition violate?

The open market satisfies the left operand, so the alternative accepts the request before enforcing a positive size. Both requirements need a conjunction.

**Repair to the original program, line 3**

```bash
if [[ $market == OPEN && $q -gt 0 ]]; then
```

The numerical comparison has lost its lower limit. Supply zero to require a positive quantity.

### 4.7  Branch order in if and elif

Pages 100 and 101  ·  [Original program](studies/first/Study37.sh)  ·  [Revised program](studies/change/Study37.sh)

**1.** Make the top threshold strict.

```bash
n=100
if (( n > 100 )); then
  echo block
elif (( n >= 10 )); then
  echo lot
else
  echo odd
fi
```

**Revised output**

```text
lot
```

The boundary size moves to the second category. The middle test never needed an explicit upper bound because the first branch had already removed every larger order.

**2.** Which label would a quantity of ten receive in the original decision? Trace the comparisons in order.

The first threshold misses ten. Equality satisfies the second comparison, so the command prints lot and the final branch stays unused.

**Repair to the original program, line 2**

```bash
if (( n >= 100 )); then
```

The test needs a number following the comparison. The question mark belongs to a complete conditional expression.

### 4.8  Pattern alternatives in case

Pages 102 and 103  ·  [Original program](studies/first/Study38.sh)  ·  [Revised program](studies/change/Study38.sh)

**1.** Route the sample through the first pair of alternatives.

```bash
venue=XNAS
case $venue in
  XNAS|XNYS) echo primary ;;
  A*) echo alternate ;;
  *) echo unknown ;;
esac
```

**Revised output**

```text
primary
```

XNAS matches the first pattern. The fallback star could also match it, but the double semicolon prevents any later branch from running.

**2.** What if the catch-all pattern is moved to the first position and its terminator stays unchanged?

Every venue reaches that first branch. Its terminator leaves the case command before Bash can consider either of the more precise patterns.

**Repair to the original program, line 6**

```bash
esac
```

Read the letters of the opening keyword in reverse to locate the correct terminator.

### 4.9  Fallthrough and retesting in case

Pages 104 and 105  ·  [Original program](studies/first/Study39.sh)  ·  [Revised program](studies/change/Study39.sh)

**1.** Test the next pattern before applying its label.

```bash
case ABC in
  A*) echo prefix ;;&
  Z*) echo suffix ;;
  *) echo fallback ;;
esac
```

**Revised output**

```text
prefix
fallback
```

The original printed suffix even though ABC fails the Z pattern. The new form checks the pattern, skips it and finds a match at the final star.

**2.** Would the label suffix be justified by the letters in ABC when the original terminator is present?

The first rule forces the next command to run without testing the next pattern. Its label therefore tells you nothing about a Z prefix.

**Repair to the original program, line 2**

```bash
  A*) echo prefix ;&
```

The pattern must end with a right parenthesis before the branch commands begin.

### 4.10  Status negation with !

Pages 106 and 107  ·  [Original program](studies/first/Study40.sh)  ·  [Revised program](studies/change/Study40.sh)

**1.** Put a matching symbol into the here-string.

```bash
symbol=ABC
if ! grep -Fxq ABC <<< "$symbol"; then
  echo absent
else
  echo present
fi
```

**Revised output**

```text
present
```

The fixed-string whole-line search now succeeds. Negation makes the condition fail, which sends execution to the present branch. The here-string supplies its own trailing newline.

**2.** Could a read failure be misreported as a missing symbol in a similar file search?

Yes. The negation turns both a normal miss and a search failure into success. Inspect the original status to distinguish them.

**Repair to the original program, line 2**

```bash
if ! grep -Fxq ABC <<< "$symbol"; then
```

The later fallback reveals a malformed opening branch. Check the word immediately after the search command.

### Chapter 4 review, pages 108 and 109

**1.** Require an uppercase three-letter symbol, a hyphen and one or more digits. Write a full-field match and show how to read the digits after success. Assume the C locale.

Store `re='^([A-Z]{3})-([0-9]+)$'`, then test `[[ $row =~ $re ]]`. The anchors enclose the full field. After success `"${BASH_REMATCH[2]}"` contains the second captured group. Save it before another matching expression replaces the array.

**2.** You receive the strings 11 and 9. Compare them first as text in the C locale and then as positive integer quantities. Which comes first with each rule?

With `x=11` and `y=9` the condition `[[ $x < $y ]]` succeeds because the first character 1 precedes 9. The arithmetic comparison `(( x < y ))` fails since eleven is greater than nine.

**3.** Your file should pass when its name ends in `.tsv` and its size exceeds zero. Write the two tests together. Why should a filename with a space still work?

Use `[[ $file == *.tsv && -s $file ]]`. The unquoted pattern supplies the wildcard. The conditional preserves the expanded filename as one operand, including any spaces. The positive byte count alone does not establish that the rows are valid.

## Chapter 5

**Loops, functions and arguments**

### 5.1  Brace sequences and step sizes

Pages 111 and 112  ·  [Original program](studies/first/Study41.sh)  ·  [Revised program](studies/change/Study41.sh)

**1.** Start on the second file and keep the same stride.

```bash
for i in {02..05..2}; do
  printf 'part-%s\n' "$i"
done
```

**Revised output**

```text
part-02
part-04
```

The loop now selects files 02 and 04. The leading zero on a bound supplies padding, so the names preserve their two-character suffixes.

**2.** Why might `{01..$last}` fail to generate filenames even when `last` contains the text 05?

Brace expansion runs before parameter expansion. When the bound depends on a variable, use an arithmetic loop and format each number for display.

**Repair to the original program, line 1**

```bash
for i in {01..05..2}; do
```

The loop has a closing keyword where its body should start. Keep one opening and one closing boundary.

### 5.2  Arithmetic for loops

Pages 113 and 114  ·  [Original program](studies/first/Study42.sh)  ·  [Revised program](studies/change/Study42.sh)

**1.** Begin with the third observation.

```bash
p=(11 13 12 16)
for ((i=2; i<4; i++)); do
  printf '%d\n' "$((p[i]-p[i-1]))"
done
```

**Revised output**

```text
-1
4
```

The initial two-point change disappears. Both remaining differences still use the immediately preceding element. The starting index decides which intervals get reported.

**2.** Which bound should change if a fifth consecutive price is added to the array?

Replace four with `${#p[@]}` in the comparison. This dense array's element count supplies the first index past the last price.

**Repair to the original program, line 2**

```bash
for ((i=1; i<4; i++)); do
```

The middle slot requires a complete comparison before the semicolon. Restore the upper bound.

### 5.3  Loop conditions with until

Pages 115 and 116  ·  [Original program](studies/first/Study43.sh)  ·  [Revised program](studies/change/Study43.sh)

**1.** Start with no shares outstanding.

```bash
left=0
until (( left <= 0 )); do
  printf '%d\n' "$left"
  ((left -= 3))
done
echo finished
```

**Revised output**

```text
finished
```

The completion condition holds on the first check and the body never runs. The earlier run printed one share before the last debit. Cap the debit at the outstanding balance to prevent an overshoot.

**2.** What remainder does the original loop leave in `left` when the final message is printed?

The last pass begins at one and subtracts three. The next test sees minus two and exits, so the loop overshoots the target.

**Repair to the original program, line 2**

```bash
until (( left <= 0 )); do
```

Both closing parentheses belong together at the end of the arithmetic test. Remove the extra one after zero.

### 5.4  Selective iteration with continue

Pages 117 and 118  ·  [Original program](studies/first/Study44.sh)  ·  [Revised program](studies/change/Study44.sh)

**1.** Count every row before checking the size.

```bash
n=0
for q in 2 0 4; do
  ((n += 1))
  (( q == 0 )) && continue
done
echo "$n"
```

**Revised output**

```text
3
```

The zero row now adds one to the counter before the jump. The number of valid sizes stays at two. Any report labeled accepted would now overstate coverage.

**2.** When an input of minus three arrives, does the original counter include it?

The skip condition looks for equality with zero. Any negative value passes through to the increment, so this counter measures nonzero records.

**Repair to the original program, line 3**

```bash
  (( q == 0 )) && continue
```

Depth arguments must be integers. This loop needs a jump to its own next pass, so omit the argument.

### 5.5  Nested loops and break counts

Pages 119 and 120  ·  [Original program](studies/first/Study45.sh)  ·  [Revised program](studies/change/Study45.sh)

**1.** Stop searching the moment the first pair is printed.

```bash
for v in A B; do
  for n in 1 2; do
    echo "$v-$n"
    break 2
  done
done
```

**Revised output**

```text
A-1
```

The original break ended each inner scan and resumed with the next venue. The replacement ends the outer traversal too, so no B order appears.

**2.** How would the number of printed pairs change if you removed the break from the original loop?

Both inner iterations would run for each venue. Two venues with two sequence numbers each give four lines in venue order.

**Repair to the original program, line 4**

```bash
    break 1
```

Even a jump out of a single loop requires a number when an argument is supplied.

### 5.6  Positional parameters and shift

Pages 121 and 122  ·  [Original program](studies/first/Study46.sh)  ·  [Revised program](studies/change/Study46.sh)

**1.** Discard the action and the instrument.

```bash
set -- buy ABC 20
shift 2
printf 'left=%s first=%s\n' "$#" "$1"
```

**Revised output**

```text
left=1 first=20
```

The remaining quantity moves from position three to position one. The argument count reflects the removal. If fewer than two entries were available, the requested shift would fail.

**2.** How could you count the original arguments while still discarding the action before processing?

Save `before=$#` before the shift. The ordinary variable keeps three while the live argument count falls to two after the action leaves.

**Repair to the original program, line 2**

```bash
shift
```

The built-in counts leading arguments to remove. The text description cannot specify how many positions remain.

### 5.7  Function calls and argument scope

Pages 123 and 124  ·  [Original program](studies/first/Study47.sh)  ·  [Revised program](studies/change/Study47.sh)

**1.** Forward the caller's first argument to the function.

```bash
set -- OUTER
report() {
  printf '%s\n' "$1"
}
report "$1"
printf '%s\n' "$1"
```

**Revised output**

```text
OUTER
OUTER
```

The call now copies OUTER into the function's first argument. The two prints agree because they received equal text, even though each reads its own parameter list.

**2.** What does the function see as its first argument if it is invoked with no arguments in this script?

With the default shell options used here, the quoted missing parameter expands to empty text. The caller still has its original argument after return.

**Repair to the original program, line 2**

```bash
report() {
```

The empty pair of parentheses completes the function declaration before the opening brace.

### 5.8  Dynamic scope with local

Pages 125 and 126  ·  [Original program](studies/first/Study48.sh)  ·  [Revised program](studies/change/Study48.sh)

**1.** Let the inner assignment reach the outer variable.

```bash
market=US
show() { echo "$market"; }
report() {
  market=EU
  show
}
report
show
```

**Revised output**

```text
EU
EU
```

Both runs show EU during the nested call. The outer report now shows EU as well because there was no local binding to discard on return.

**2.** Could the helper modify the caller's local currency or market variable as well as read it?

Yes. Bash searches the active function scopes for that name. Assignment reaches the existing local binding unless the helper declares a nearer one.

**Repair to the original program, line 4**

```bash
  local market=EU
```

After local, use a legal shell identifier. The initial digit makes this assignment invalid.

### 5.9  Function output and return status

Pages 127 and 128  ·  [Original program](studies/first/Study49.sh)  ·  [Revised program](studies/change/Study49.sh)

**1.** Signal a failed check after the quantity was printed.

```bash
size() {
  echo 450
  return 3
}
n=$(size)
rc=$?
printf '%d %d\n' "$n" "$rc"
```

**Revised output**

```text
450 3
```

The amount is still present, but the status now marks it as untrusted. Any caller that examines text alone would pass a failed report to the next stage.

**2.** What might happen to the recorded success code if a diagnostic is printed before the assignment to `rc`?

The assignment could pick up the diagnostic command's status. Save the original status first so printing cannot hide a failure in the function.

**Repair to the original program, line 3**

```bash
  return 0
```

The return code is numeric. Put descriptive messages on a separate output stream.

### 5.10  Option parsing with getopts

Pages 129 and 130  ·  [Original program](studies/first/Study50.sh)  ·  [Revised program](studies/change/Study50.sh)

**1.** Omit the row-count option and leave the ticker first.

```bash
set -- ABC
n=1
while getopts 'n:' opt; do
  n=$OPTARG
done
shift "$((OPTIND - 1))"
echo "$n $1"
```

**Revised output**

```text
1 ABC
```

No option is consumed, so the default of one row survives. The computed shift is zero. Both invocations leave ABC available to the reporting command.

**2.** Why does the loop subtract one from the next option index before shifting the remaining arguments?

The index begins at one. Once it points to the first unprocessed argument, the number of positions already consumed equals that index minus one.

**Repair to the original program, line 3**

```bash
while getopts 'n:' opt; do
```

The parser needs a destination for each option letter as well as the option specification.

### Chapter 5 review, pages 131 and 132

**1.** The function accepts a desk name followed by any number of symbol arguments. How would you save the desk, remove it from the list and preserve each remaining symbol's boundaries?

After checking that at least one argument exists, use `local desk=$1` and `shift`. Visit the remaining parameters with `for sym in "$@"` followed by `do` on the next line. End the loop with `done`. The function's shift leaves its caller's list alone.

**2.** Your quantity function needs to supply 450 shares and indicate that validation failed. How can its caller keep the quantity separate from the failure and avoid overwriting the status?

Have the function run `printf '%d\n' 450` and then `return 2`. With automatic exit disabled, capture `qty=$(size)` and save `rc=$?` on the next line. The printed quantity avoids the narrow range of shell return codes.

**3.** Suppose the loop visits three desks with two files each. The first file at each desk is sufficient. Where should the break go, and what changes when it receives the argument two?

Place `break` inside the inner loop after processing the first file. Each desk contributes one record, giving three in total. With `break 2` the first successful visit leaves both loops, so the remaining two desks receive no visit.

## Chapter 6

**Redirections and pipelines**

### 6.1  Truncation and append redirection

Pages 134 and 135  ·  [Original program](studies/first/Study51.sh)  ·  [Revised program](studies/change/Study51.sh)

**1.** Keep both observations in arrival order.

```bash
printf 'A\n' > demo.txt
printf 'B\n' >> demo.txt
cat demo.txt
```

**Revised output**

```text
A
B
```

The second command now starts at the end of the file. The first command still resets the example on every run, keeping the result reproducible.

**2.** Would appending the second record create a fresh output file if the first command had never run?

Append redirection creates a missing file when the parent directory and permissions allow it. The resulting file would contain the single B record.

**Repair to the original program, line 1**

```bash
printf 'A\n' > demo.txt
```

The first redirection must be followed by a destination. Two separated greater-than signs cannot select append mode.

### 6.2  Redirection of stdout and stderr

Pages 136 and 137  ·  [Original program](studies/first/Study52.sh)  ·  [Revised program](studies/change/Study52.sh)

**1.** Read the diagnostic stream's file.

```bash
{
  echo trade
  echo warning >&2
} > good.txt 2> bad.txt
cat bad.txt
```

**Revised output**

```text
warning
```

The warning traveled to the second file. Both commands used echo, so it was the redirection attached to the second call that separated a diagnostic from a trade.

**2.** Which modification would send the warning to the normal report along with the trade?

Remove `>&2` from the warning command. Both writes then follow standard output, and opening the diagnostic destination still creates an empty file.

**Repair to the original program, line 4**

```bash
} > good.txt 2> bad.txt
```

The pipe cannot supply a filename for the diagnostic stream. Complete the redirection before starting another command.

### 6.3  Descriptor order and 2>&1

Pages 138 and 139  ·  [Original program](studies/first/Study53.sh)  ·  [Revised program](studies/change/Study53.sh)

**1.** Duplicate the original standard output before opening the log.

```bash
write() { echo data; echo note >&2; }
write 2>&1 > demo.log
echo file
cat demo.log
```

**Revised output**

```text
note
file
data
```

The note appears before the file marker because it reached the outer output stream. The log now contains the data line alone. Both copies used the same two redirection operators.

**2.** Why does a duplication of file descriptors keep its earlier destination after a later redirection?

Duplication copies the current destination at that step. The subsequent change to one descriptor leaves the earlier copy pointing to its own destination.

**Repair to the original program, line 2**

```bash
write > demo.log 2>&1
```

The destination descriptor must already be open. Standard output is available after its file redirection.

### 6.4  Here-strings and read -r

Pages 140 and 141  ·  [Original program](studies/first/Study54.sh)  ·  [Revised program](studies/change/Study54.sh)

**1.** Let the reader interpret the backslash.

```bash
IFS= read line <<< 'ABC\X'
printf '<%s>\n' "$line"
```

**Revised output**

```text
<ABCX>
```

The input reached both commands intact. The second reader took the backslash as an escape and retained X alone after the symbol. This difference matters for vendor codes and paths.

**2.** Would a quoted input record with leading spaces lose those spaces before the reader sees them?

Quotes keep the spaces in the argument. The empty field separator setting also prevents the reader from trimming them while assigning the line.

**Repair to the original program, line 1**

```bash
IFS= read -r line <<< 'ABC\X'
```

Select the read option that preserves backslashes. Check the options of the shell built-in rather than an external reader.

### 6.5  Field splitting with IFS and read

Pages 142 and 143  ·  [Original program](studies/first/Study55.sh)  ·  [Revised program](studies/change/Study55.sh)

**1.** Supply a third destination but print the same first two.

```bash
IFS=, read -r a b c <<< 'ABC,9,50'
printf '[%s][%s]\n' "$a" "$b"
```

**Revised output**

```text
[ABC][9]
```

The quantity now appears without the last comma and price. Quoted commas inside a field would still require a CSV-aware reader. These records have no quoting rules.

**2.** What would happen if the middle comma-delimited field had no characters between its two separators?

The non-whitespace separators can delimit an empty field. With three destination names the second would receive empty text and the third would receive 50.

**Repair to the original program, line 1**

```bash
IFS=, read -r a b <<< 'ABC,9,50'
```

Each field needs a valid variable name. The second target begins with a prohibited digit.

### 6.6  Here-document delimiter quoting

Pages 144 and 145  ·  [Original program](studies/first/Study56.sh)  ·  [Revised program](studies/change/Study56.sh)

**1.** Allow the report to use the current symbol value.

```bash
symbol=ABC
cat <<ROWS
market $symbol
ROWS
```

**Revised output**

```text
market ABC
```

The dollar sign now introduces a variable expansion. The quoted delimiter is useful for examples that must display shell notation verbatim, while the unquoted version can fill in report values.

**2.** Does quoting the opening marker require matching quotes on the closing line?

Quote removal establishes the delimiter word ROWS. Write that word alone on the terminating line, with no quotes or trailing spaces.

**Repair to the original program, line 2**

```bash
cat <<'ROWS'
```

Finish the quoted opening delimiter before the newline. The final marker remains an ordinary unquoted word.

### 6.7  Command substitution and newlines

Pages 146 and 147  ·  [Original program](studies/first/Study57.sh)  ·  [Revised program](studies/change/Study57.sh)

**1.** Append a marker after the two trailing newlines.

```bash
text=$(printf 'A\nB\n\nX')
printf '%d %q\n' "${#text}" "$text"
```

**Revised output**

```text
6 $'A\nB\n\nX'
```

The marker turns both trailing newlines into interior ones. The new count increases by three, one for the marker and two for the retained separators. This technique helps reveal changes in exported text.

**2.** How many characters remain in the original captured value, including any newline between the two letters?

Three characters remain. The internal line break still separates A and B, while both line breaks after B disappear during command substitution.

**Repair to the original program, line 1**

```bash
text=$(printf 'A\nB\n\n')
```

The extra opening parenthesis starts arithmetic. Here printf is a command whose text should be captured.

### 6.8  Individual exit codes in PIPESTATUS

Pages 148 and 149  ·  [Original program](studies/first/Study58.sh)  ·  [Revised program](studies/change/Study58.sh)

**1.** Make the middle search succeed.

```bash
printf 'ABC\n' | grep -q ABC | cat
st=("${PIPESTATUS[@]}")
printf '%s\n' "${st[*]}"
```

**Revised output**

```text
0 0 0
```

The middle status changes from one to zero. Since quiet grep emits no selected lines, the final command still reads an empty stream. Its output cannot distinguish the two cases.

**2.** Why save the full status array before asking how many elements it holds?

Another command can replace the special array. The copied array remains available for length checks and separate inspections of the original stages.

**Repair to the original program, line 2**

```bash
st=("${PIPESTATUS[@]}")
```

Bash interprets an indexed array subscript as arithmetic before selection. The goal is to preserve all stage statuses in one assignment.

### 6.9  Pipeline status with pipefail

Pages 150 and 151  ·  [Original program](studies/first/Study59.sh)  ·  [Revised program](studies/change/Study59.sh)

**1.** Enable failure propagation for the same two stages.

```bash
set -o pipefail
false | true
echo "status=$?"
```

**Revised output**

```text
status=1
```

The first stage still fails and the last still succeeds. The altered shell option changes which result reaches the caller. Any script can now prevent publication when an upstream stage fails.

**2.** When several pipeline stages fail with different codes, which one supplies the combined status with propagation enabled?

Bash uses the rightmost stage that returned a nonzero status. If every stage succeeds, the pipeline returns zero.

**Repair to the original program, line 1**

```bash
set +o pipefail
```

The option name must match Bash's documented spelling. The suffix creates a different, unrecognized setting.

### 6.10  Process substitution and loop scope

Pages 152 and 153  ·  [Original program](studies/first/Study60.sh)  ·  [Revised program](studies/change/Study60.sh)

**1.** Feed the same loop through a pipe with lastpipe disabled.

```bash
shopt -u lastpipe
n=0
printf '4\n6\n' | while read -r q; do
  ((n += q))
done
echo "$n"
```

**Revised output**

```text
0
```

The sum reaches ten inside the pipeline's loop. The enclosing shell still prints its original zero. We could make that boundary explicit by returning the sum on a stream.

**2.** Which of the two adjacent angle brackets belongs to the loop and which belongs to the producer?

The first redirects standard input to the loop. The second begins process substitution, whose result names a readable source for that redirection.

**Repair to the original program, line 1**

```bash
shopt -u lastpipe
```

The final pipeline element is controlled by a named shell option. Check its spelling using the built-in option list.

### Chapter 6 review, pages 154 and 155

**1.** Your command writes prices to ordinary output and warnings to the diagnostic stream. Collect both in one file. Then explain what would change if the two redirections traded places.

Use `command_name > run.log 2>&1`. The shell opens the log and copies that destination onto the diagnostic descriptor. The opposite order copies the prior output destination first, so warnings can still appear in the terminal while prices reach the file.

**2.** The stages of a pipeline exit with codes 0, 7, 2 and 0. What is its default status, what does failure propagation report and how do you retain all four codes?

The last stage supplies zero by default. After `set -o pipefail` the rightmost failing stage supplies two. Copy `s=("${PIPESTATUS[@]}")` as the next command to retain every result before another command replaces the shell's status array.

**3.** One record contains a leading space and a literal backslash. Which two parts of `IFS= read -r line` preserve them? How would you supply that command with the contents of a file?

The empty separator setting prevents trimming at the edges of the line. The option `-r` preserves backslashes. Use `IFS= read -r line < "$file"` to read the first record while keeping a path with spaces in one argument.

## Chapter 7

**Pathnames and text utilities**

### 7.1  File tests with -f and -s

Pages 157 and 158  ·  [Original program](studies/first/Study61.sh)  ·  [Revised program](studies/change/Study61.sh)

**1.** Require a positive byte count.

```bash
: > incoming.tsv
if [[ -s incoming.tsv ]]; then
  echo ready
else
  echo waiting
fi
```

**Revised output**

```text
waiting
```

The file exists in both runs. The command at the start created it without writing any records. The single newline would pass the new check, so a complete feed still needs content validation.

**2.** Could a file containing a single blank line pass the revised check?

The newline occupies a byte, so the size condition would succeed. The separate content check must decide whether any valid records exist.

**Repair to the original program, line 2**

```bash
if [[ -f incoming.tsv ]]; then
```

The regular-file test requires the path whose properties it should inspect.

### 7.2  Unmatched patterns and nullglob

Pages 159 and 160  ·  [Original program](studies/first/Study62.sh)  ·  [Revised program](studies/change/Study62.sh)

**1.** Enable nullglob in an empty demonstration directory.

```bash
mkdir -p batch
shopt -s nullglob
paths=(batch/*.csv)
printf 'count=%d\n' "${#paths[@]}"
```

**Revised output**

```text
count=0
```

The first count of one represented the letters of the pattern. With the new setting the array contains no entries, as expected for this empty directory.

**2.** What happens if the wildcard is enclosed in double quotes even when several CSV files exist?

The quoted star becomes ordinary text. The array receives one literal path, leaving the files on disk out of the expansion.

**Repair to the original program, line 2**

```bash
shopt -u nullglob
```

The extra plural ending changes the option name. Look for the setting that removes unmatched pathname patterns.

### 7.3  Hidden files and dotglob

Pages 161 and 162  ·  [Original program](studies/first/Study63.sh)  ·  [Revised program](studies/change/Study63.sh)

**1.** Let the pattern include names beginning with a dot.

```bash
export LC_ALL=C
mkdir -p quotes
touch quotes/A.csv quotes/.partial.csv
shopt -s dotglob
printf '%s\n' quotes/*.csv
```

**Revised output**

```text
quotes/.partial.csv
quotes/A.csv
```

The partial file now appears before A in this locale. The CSV extension did not establish that the downloader had finished. Reserve a separate staging location when a reader scans by extension.

**2.** Why might enabling hidden-file matching expose an unfinished batch to consumers?

The hidden staging file ends in the same extension as the completed file. Once the wildcard admits its leading dot, both names become candidates.

**Repair to the original program, line 4**

```bash
shopt -u dotglob
```

Correct the internal spelling of the option before drawing conclusions about hidden files.

### 7.4  NUL delimiters with find -print0

Pages 163 and 164  ·  [Original program](studies/first/Study64.sh)  ·  [Revised program](studies/change/Study64.sh)

**1.** Add another filename that contains a space.

```bash
mkdir -p ticks
touch ticks/$'day\n1' 'ticks/day 2'
n=0
while IFS= read -r -d '' p; do
  ((n += 1))
done < <(find ticks -type f -print0)
echo "$n"
```

**Revised output**

```text
2
```

There are now two files. The line break in the first filename never became a record separator. The line count from ordinary find output would give the wrong answer here.

**2.** Why is a zero byte suitable as a separator when an ordinary line break can appear inside a filename?

Unix path components cannot contain zero bytes. Any delimiter with that property keeps each name intact even if it includes spaces, tabs or newlines.

**Repair to the original program, line 6**

```bash
done < <(find ticks -type f -print0)
```

The file-type selector requires the letter for a regular file. The wildcard belongs to a separate name test.

### 7.5  Field selection with cut -f

Pages 165 and 166  ·  [Original program](studies/first/Study65.sh)  ·  [Revised program](studies/change/Study65.sh)

**1.** Keep the symbol and volume columns.

```bash
printf 'A\t51\t8\nB\t49\t3\n' > demo.tsv
cut -f1,3 demo.tsv
```

**Revised output**

```text
A	8
B	3
```

The selected values still appear in input field order. The utility understands a delimiter and field positions. It does not apply the quoting rules that some CSV files need.

**2.** Which separator is assumed when the command names a field but no delimiter option?

The default separator is a tab. The input separated by spaces can pass through as an unsplit record and fail to supply the intended price.

**Repair to the original program, line 2**

```bash
cut -f2 demo.tsv
```

Field positions count from one. Select the price by counting the symbol as the first field.

### 7.6  Numeric sort keys with sort -k

Pages 167 and 168  ·  [Original program](studies/first/Study66.sh)  ·  [Revised program](studies/change/Study66.sh)

**1.** Rank the three records by numerical price.

```bash
export LC_ALL=C
printf 'A 9\nB 100\nC 12\n' | sort -k2,2n
```

**Revised output**

```text
A 9
C 12
B 100
```

The price beginning with 1 had placed B before A. Now the one-digit price comes first and the three-digit price comes last. The change concerns the comparator, not the underlying records.

**2.** What does the second 2 in `-k2,2` prevent when a third field is added to the record?

It ends the requested key at field two. Later fields remain outside that key, though a full-line fallback can still settle ties.

**Repair to the original program, line 2**

```bash
printf 'A 9\nB 100\nC 12\n' | sort -k2,2
```

The sort key starts with a one-based field number. The numerical modifier does not change the indexing convention.

### 7.7  Adjacent line counts with uniq -c

Pages 169 and 170  ·  [Original program](studies/first/Study67.sh)  ·  [Revised program](studies/change/Study67.sh)

**1.** Bring like symbols together before counting.

```bash
export LC_ALL=C
printf 'A\nB\nA\n' | sort | uniq -c
```

**Revised output**

```text
      2 A
      1 B
```

The two single A runs combine into one pair. This report can answer how many records mention A. It no longer describes how many separate bursts of activity occurred.

**2.** Why might the sorted count be the wrong answer for someone measuring consecutive messages from one venue?

Once sorted, the original runs disappear. Two occurrences separated by another venue become adjacent and lose the evidence that they belonged to different bursts.

**Repair to the original program, line 2**

```bash
printf 'A\nB\nA\n' | uniq -c
```

Use the documented count option. The question mark here reaches the utility as an option in this scratch directory.

### 7.8  Substitution flags in sed

Pages 171 and 172  ·  [Original program](studies/first/Study68.sh)  ·  [Revised program](studies/change/Study68.sh)

**1.** Change all separators in the two simple records.

```bash
printf 'A,20,7\nB,30,4\n' | sed 's/,/|/g'
```

**Revised output**

```text
A|20|7
B|30|4
```

The first version changed the boundary immediately after each symbol. The new one also replaces the comma before the quantity. Both inputs consist of unquoted fields with no internal commas.

**2.** Would global substitution handle a comma inside a quoted company name?

It would replace that comma too. The expression sees individual characters and has no rule for distinguishing a quoted field from a separator.

**Repair to the original program, line 1**

```bash
printf 'A,20,7\nB,30,4\n' | sed 's/,/|/'
```

The expression needs a closing delimiter after the replacement. Its global flag would follow that delimiter.

### 7.9  Field predicates and sums in awk

Pages 173 and 174  ·  [Original program](studies/first/Study69.sh)  ·  [Revised program](studies/change/Study69.sh)

**1.** Keep qualifying sizes across instruments by testing whether the second field reaches six.

```bash
printf 'A 8\nB 2\nA 5\n' > lots.txt
awk '$2 >= 6 {s += $2} END {print s}' lots.txt
```

**Revised output**

```text
8
```

The eight-share record qualifies. The other A record now fails on size. Both calculations still use the same accumulator and print it once, after input ends.

**2.** Why surround the small program with single quotes when the column references themselves start with dollar signs?

The quotes reserve those characters for the field language. Bash would otherwise try to substitute its own positional arguments before launching the program.

**Repair to the original program, line 2**

```bash
awk '$1 == "A" {s += $2} END {print s}' lots.txt
```

The outer quotes are balanced. Inside awk the increment still needs the field that contributes to the sum.

### 7.10  Literal text and regexes in grep

Pages 175 and 176  ·  [Original program](studies/first/Study70.sh)  ·  [Revised program](studies/change/Study70.sh)

**1.** Treat the ticker as fixed text and still require a whole line.

```bash
printf 'BRK.B\nBRKXB\n' | grep -Fx 'BRK.B'
```

**Revised output**

```text
BRK.B
```

The whole-line flag had prevented a partial match without changing the meaning of the dot. Fixed-string mode now excludes the second code while retaining the genuine share class.

**2.** Would removing the whole-line flag still enforce a complete ticker match when fixed text is enabled?

Fixed text protects the dot. Without a whole-line requirement a longer identifier can still contain the same sequence and qualify as a match.

**Repair to the original program, line 1**

```bash
printf 'BRK.B\nBRKXB\n' | grep -x 'BRK.B'
```

Select the whole-line flag of grep. The option letter recognized by another utility can fail here.

### Chapter 7 review, pages 177 and 178

**1.** Three rows carry symbols A, B and A. Why does `uniq -c` show three runs and how do you obtain one count per distinct symbol when each row contains just its symbol?

Adjacent matching lines form a run. With B in the middle the two A rows remain separate, so every initial count is one. Use `sort | uniq -c` on the same input to obtain two for A and one for B.

**2.** Your symbol file includes ABC.X and ABCYX on separate lines. Choose a search that accepts the first and excludes the second, even when longer symbols contain the same characters.

Use `grep -Fx 'ABC.X' symbols.txt`. Fixed text mode keeps the dot literal, excluding ABCYX. The whole-line option rules out a longer identifier that contains the requested text. The quotes pass the pattern to the search as one argument.

**3.** The input file has three tab-separated fields. Extract fields one and three while keeping each record on its own line. Could the same approach parse a quoted CSV field with an embedded comma?

Use `cut -f1,3 file.tsv`. Tabs already supply the default field boundaries. With a comma as its delimiter the same utility would treat an embedded comma as another split. Quoted CSV needs a parser that understands escaping and field boundaries.

## Chapter 8

**Shell processes and exit status**

### 8.1  Brace groups and subshells

Pages 180 and 181  ·  [Original program](studies/first/Study71.sh)  ·  [Revised program](studies/change/Study71.sh)

**1.** Isolate the trial valuation inside a subshell.

```bash
cash=90
( cash=80; echo "$cash" )
echo "$cash"
```

**Revised output**

```text
80
90
```

The inner line still reports 80. The second line now reads the original 90 because changes made inside that subshell end with the group. Files created there would still exist afterward.

**2.** Could changes to an output file survive the trial even when the balance change stays inside the subshell?

Yes. The processes have separate variable state but can write to the same filesystem. Changes to files survive the end of the subshell.

**Repair to the original program, line 2**

```bash
{ cash=80; echo "$cash"; }
```

The closing brace is recognized after a command terminator. Insert a semicolon following the final echo.

### 8.2  Child environments and export

Pages 182 and 183  ·  [Original program](studies/first/Study72.sh)  ·  [Revised program](studies/change/Study72.sh)

**1.** Expose the desk identifier to the child shell.

```bash
unset DEMO_DESK
export DEMO_DESK=ABC
bash -c 'echo "${DEMO_DESK:-missing}"'
echo "$DEMO_DESK"
```

**Revised output**

```text
ABC
ABC
```

The parent already knew ABC. The child now receives that value when it starts. The later assignment in the child cannot reach back into the parent.

**2.** If the child shell assigns another value to the exported desk name, which value does the parent print?

The child receives a copy of the environment. Its later assignments stay in that process, and the parent still prints ABC.

**Repair to the original program, line 2**

```bash
DEMO_DESK=ABC
```

The separated name becomes a command. Join the assignment before deciding whether to export the variable.

### 8.3  Single-command variable overrides

Pages 184 and 185  ·  [Original program](studies/first/Study73.sh)  ·  [Revised program](studies/change/Study73.sh)

**1.** Keep the change of currency after the child returns.

```bash
export DEMO_UNIT=USD
DEMO_UNIT=EUR
bash -c 'echo "$DEMO_UNIT"'
echo "$DEMO_UNIT"
```

**Revised output**

```text
EUR
EUR
```

The child sees EUR in both runs. The second print reveals which assignment altered the calling shell. Limit the export to one command so a later report cannot inherit the wrong currency.

**2.** How would a second child started after the original two currency lines see the exported value?

The temporary override applies to one command. Another child inherits the parent's retained USD setting unless the launch supplies a new override.

**Repair to the original program, line 2**

```bash
DEMO_UNIT=EUR bash -c 'echo "$DEMO_UNIT"'
```

The command-local environment requires an assignment word immediately before the command to start.

### 8.4  Script execution with source

Pages 186 and 187  ·  [Original program](studies/first/Study74.sh)  ·  [Revised program](studies/change/Study74.sh)

**1.** Start a separate shell for the helper.

```bash
printf 'fee=7\n' > helper.sh
fee=2
bash ./helper.sh
echo "$fee"
```

**Revised output**

```text
2
```

The child sets fee and exits without printing it. The parent's value remains two. Source trusted files whose changes you intend to keep, since their other commands also affect the current shell.

**2.** Why include `./` in the helper path when the file is in the current folder?

The slash identifies a path to the local file. Any bare helper name can trigger a search through directories in the command path.

**Repair to the original program, line 3**

```bash
source ./helper.sh
```

The path is interpreted from the working directory. Check which helper the preceding line wrote.

### 8.5  Background jobs, $! and wait

Pages 188 and 189  ·  [Original program](studies/first/Study75.sh)  ·  [Revised program](studies/change/Study75.sh)

**1.** Change the first job's exit code without changing the second.

```bash
( exit 7 ) &
first=$!
( exit 0 ) &
second=$!
wait "$first"
rc=$?
wait "$second"
echo "$rc $?"
```

**Revised output**

```text
7 0
```

The first stored status changes while the last remains zero. The order of completion is irrelevant here because both wait calls name their own child. One single final status would conceal the first failure.

**2.** Could the second job finish first even though the program waits for the first job before it?

The shell starts both jobs before waiting. The order of the waits determines how the script collects statuses, while scheduling determines completion order.

**Repair to the original program, line 5**

```bash
wait "$first"
```

The wait argument must identify a child process or a valid job. Keep the identifier saved at launch.

### 8.6  Expansion time in EXIT traps

Pages 190 and 191  ·  [Original program](studies/first/Study76.sh)  ·  [Revised program](studies/change/Study76.sh)

**1.** Capture the current state at registration time.

```bash
state=initial
trap "echo $state" EXIT
state=finished
```

**Revised output**

```text
initial
```

The first version resolves the name at exit and reports the final state. The new one registers a command containing the initial word. Use fixed command strings for traps that handle external text.

**2.** What prevents the action inside the original trap from expanding the state variable during registration?

Single quotes pass the dollar reference through as text. The shell reads it again when the exit action runs, after the assignment has changed.

**Repair to the original program, line 2**

```bash
trap 'echo "$state"' EXIT
```

The exit handler needs the recognized exit event. The arbitrary label cannot stand in for that event.

### 8.7  File descriptors with exec

Pages 192 and 193  ·  [Original program](studies/first/Study77.sh)  ·  [Revised program](studies/change/Study77.sh)

**1.** Send both decisions to the journal.

```bash
exec 3> audit.txt
echo accepted >&3
echo rejected >&3
exec 3>&-
echo saved
cat audit.txt
```

**Revised output**

```text
saved
accepted
rejected
```

The rejected line now appears after the saved marker because it reaches the file first. The ordinary output stream never received either decision until cat read the completed journal.

**2.** After descriptor three closes, where would a normal `echo` send a new line?

The script left standard output open throughout. Any command that writes to standard output can still do so after the journal closes.

**Repair to the original program, line 1**

```bash
exec 3> audit.txt
```

The redirection opened descriptor four but the writer still uses three. Use one number consistently through closure.

### 8.8  AND and OR command lists

Pages 194 and 195  ·  [Original program](studies/first/Study78.sh)  ·  [Revised program](studies/change/Study78.sh)

**1.** Let publication succeed after the check passes.

```bash
check() { return 0; }
save() { return 0; }
check && save || echo failed
echo complete
```

**Revised output**

```text
complete
```

The failure message disappears because both commands now succeed. The check passed on the first run too. The alternate branch reported the failed save, so it could not diagnose which step broke.

**2.** Does the failure message tell you which operation failed when the first command returns a nonzero code?

It cannot distinguish the two paths. Either a failed check or a failed save lets the final command run, so separate diagnostics help.

**Repair to the original program, line 2**

```bash
save() { return 4; }
```

The function needs to return an integer status. Descriptive text belongs in a diagnostic command.

### 8.9  Conditional exceptions to errexit

Pages 196 and 197  ·  [Original program](studies/first/Study79.sh)  ·  [Revised program](studies/change/Study79.sh)

**1.** Put the failing command in the conditional test.

```bash
bash -e -c 'if false; then echo yes; fi; echo after'
rc=$?
echo "child=$rc"
```

**Revised output**

```text
after
child=0
```

The revised child reaches the final echo. That success also becomes its exit status. The parent cannot infer how many tests failed inside a program from its final status alone.

**2.** Which process does the option on the nested Bash command affect? Why can the parent print a status?

The option belongs to the child shell. The parent continues after that process returns and can record its exit status in the next assignment.

**Repair to the original program, line 1**

```bash
bash -e -c 'false; echo after'
```

The child rejects an invocation option before running the example. Restore the option that introduces the command string.

### 8.10  Conditional file replacement with mv

Pages 198 and 199  ·  [Original program](studies/first/Study80.sh)  ·  [Revised program](studies/change/Study80.sh)

**1.** Supply a valid staged record and run in a disposable directory.

```bash
printf 'old\n' > report.txt
printf 'good\n' > stage.txt
if grep -Fxq good stage.txt; then
  mv -fT -- stage.txt report.txt
else
  echo rejected
fi
cat report.txt
```

**Revised output**

```text
good
```

The new contents appear after the successful rename. The earlier failed test left the old report intact. The production job also needs unique staging names, coordinated writers and recovery after interruption.

**2.** What happens to the rejected staging file after the original code finishes?

The rejection path prints a message without removing the temporary file. The old report stays in place and the rejected input remains for inspection.

**Repair to the original program, line 3**

```bash
if grep -Fxq good stage.txt; then
```

The branch should begin with a command. Any unmatched closing parenthesis interrupts the conditional before publication.

### Chapter 8 review, pages 200 and 201

**1.** The parent exports USD, overrides the currency with EUR for one command and then starts another child without an override. Predict the two child values and the parent's final value.

The first child receives EUR with its invocation. The parent retains its exported USD value and supplies USD to the second child. The child changing its own environment has no effect on the currency stored in the parent.

**2.** Two background tasks return codes four and zero. How do you collect the correct status for each job even when their finishing order changes from one run to the next?

Save `p1=$!` and `p2=$!` just after the respective launches. With automatic exit disabled run `wait "$p1"` followed by `r1=$?` and repeat for the other job. Each saved process identifier ties the collected status to its launch.

**3.** Your daily process validates a staging file before it publishes a report. Which branch should perform the rename, how should a failure reach the caller, and where should the staging file live?

Stage beside the destination on the same filesystem. Rename from the successful validation branch and check the rename's own status. Return a nonzero status on either failure. Keep the prior report untouched until the replacement is ready and prevent concurrent writers from racing.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  Shell commands, paths and arguments

Exercise on page 17  ·  Solution on page 227

Print `New York` and `London` with one format. What happens when you remove the quotes around the first name?

Each name occupies one line when `New York` stays together. Without quotes, the shell passes three words and `printf` repeats the format three times. The same split would change the number of filenames a program receives.

```bash
printf '%s\n' 'New York' London
printf '%s\n' New York London
```

### Exercise 2  9.1 Quoted variables in pathnames

Exercise on page 203  ·  Solution on page 227

Locate the file written by `paths.sh`. How can you give its full path from the directory where you ran the script?

Read the current directory from `pwd` and look for `ABC close.txt` in the listing of `quotes`. When `printf` joins the directory to the relative path, the resulting absolute path starts with `/`. Here `.` stands for the current directory and `..` for its parent.

```bash
pwd
ls -l quotes
printf '%s\n' "$PWD/quotes/ABC close.txt"
```

### Exercise 3  9.2 Standard streams and redirections

Exercise on page 205  ·  Solution on page 228

Send the last `cat` in `streams.sh` to standard error. Compare the two orders of redirection. Where does the warning go?

Replace the final line with `cat warnings.txt >&2` and run these commands. The first log receives the count and the warning. On the second run, descriptor 2 still points to the terminal when descriptor 1 moves to `other.log`. That log receives the count alone.

```bash
bash streams.sh > run.log 2>&1
bash streams.sh 2>&1 > other.log
```

### Exercise 4  9.3 Exit codes, if and file tests

Exercise on page 206  ·  Solution on page 228

Print `ok` after `status.sh` succeeds. Which operator would print a message after failure? Explain what happens if the middle command of an AND-OR list fails.

The supplied script finds 5040 and exits with zero. Both runs print `price found`. You see `ok` after the first run, while the second skips `failed`. With `first && second || third` a failure of either of the first two commands can cause the third to run.

```bash
bash status.sh && printf 'ok\n'
bash status.sh || printf 'failed\n'
```

### Exercise 5  9.4 Argument counts and default values

Exercise on page 207  ·  Solution on page 228

Pass an empty second argument to `request.sh`. Compare the default expressions with and without a colon.

Run this command with `rows=${2:-5}` to obtain `ABC 5`. Change the assignment to `rows=${2-5}` and run it again. The empty argument is present, so the second form preserves its empty value. Validation fails with status 2. Both versions give five if you omit the argument.

```bash
bash request.sh ABC ''
printf 'status=%d\n' "$?"
```

### Exercise 6  9.5 Decimal arithmetic and input checks

Exercise on page 209  ·  Solution on page 229

Price one share at 2,503 cents with `qty=01`. Why does Bash object if you give its integer formatter the raw argument `08`?

Use these assignments in `cash.sh`. Since the decimal prefix makes the calculation one times 2,503 cents, the display reads `USD 25.03`. Bash treats a leading zero in `printf '%d' 08` as an octal prefix, and eight is outside the octal digits.

```bash
qty=01
px=2503
```

### Exercise 7  9.7 Array elements as separate arguments

Exercise on page 211  ·  Solution on page 229

Remove element 1 from `files` in `names.sh` before printing the count. Which indices and filenames survive?

Insert these lines after the append. Two elements remain. Index 0 holds `ABC close.tsv` and index 2 holds `rates*.tsv`. Removal leaves the indices intact. The exclamation mark requests their values, so the loop reaches the entry beyond the gap.

```bash
unset 'files[1]'
for i in "${!files[@]}"; do
    printf '%s %s\n' "$i" "${files[i]}"
done
```

### Exercise 8  9.8 Pathname expansion and substitution

Exercise on page 213  ·  Solution on page 229

Strip the longest suffix that starts with a dot from `ABC.X.tsv`. What would the shortest match remove?

Two percent signs remove `.X.tsv` and leave `ABC`. One removes `.tsv` and leaves `ABC.X`. The star belongs to a shell pattern. Within such a pattern `?` matches one character and the range in `[A-Z]` can depend on the locale.

```bash
base=ABC.X.tsv
printf '%s\n' "${base%%.*}" "${base%.*}"
```

### Exercise 9  9.9 Pipeline failures and PIPESTATUS

Exercise on page 214  ·  Solution on page 230

Disable `pipefail` in `pipes.sh`. How does the script interpret the zero printed by `wc` now?

Put this command in place of `set -o pipefail`. The producer still fails and `wc` still counts zero lines. Its success now gives the pipeline status zero, so the script prints `accepted`. Check each status when an empty result might reflect a failed producer.

```bash
set +o pipefail
```

### Exercise 10  9.10 Command and process substitution

Exercise on page 215  ·  Solution on page 230

Feed the same numbers to the loop in `scope.sh` through a pipeline. What value reaches the outer shell?

Leave `total=0` in place and use the pipeline below with the default noninteractive Bash settings. The loop computes 25 inside a subshell. Once that process exits, the outer variable still holds zero. The original process substitution kept the loop in the current shell.

```bash
printf '12\n8\n5\n' | while read -r n; do
    ((total += n))
done
```

### Exercise 11  9.11 Functions, local variables and getopts

Exercise on page 217  ·  Solution on page 230

Ask `preview.sh` for a file that does not exist. Recover the exit status before another command changes it.

Choose an absent path. When the file check fails, the function returns 3 and the script passes that status to its caller. Read `$?` before the next command replaces it. No data rows appear on standard output.

```bash
bash preview.sh missing-file.tsv
printf 'status=%d\n' "$?"
```

### Exercise 12  9.12 Group totals in awk arrays

Exercise on page 218  ·  Solution on page 231

Find both weighted prices in `weighted.sh`. Change the final ABC quantity from three to two and then to zero. Explain each result.

The original ABC cost is 5,030 for five shares, giving 1006.00. Two shares at each price give 4,020 for four, or 1005.00. XYZ stays at 2000.00. The last test violates the positive quantity rule, so `awk` suppresses the totals and `pipefail` propagates status 2.

```bash
sed 's/^ABC 3 /ABC 2 /' weighted.sh | bash
sed 's/^ABC 3 /ABC 0 /' weighted.sh | bash
printf 'status=%d\n' "$?"
```

### Exercise 13  9.14 Job identifiers and wait status

Exercise on page 221  ·  Solution on page 231

Change the second market in `jobs.sh` to ABC. How many checks complete, and what status does the parent return?

With the revised array, both entries pass the condition in `check_feed`. The parent waits for two distinct process identifiers and prints `ABC ready` twice. Neither wait fails, so `failed` stays at zero and the script exits with zero.

```bash
markets=(ABC ABC)
```

### Exercise 14  9.15 Record validation with awk

Exercise on page 222  ·  Solution on page 231

Put a space in place of the first tab of the second record. Verify the line number and the exit status without changing the original file.

The validator splits on tabs. Row two now has two fields and fails the three-field test. Expect `Invalid row 2` on the error stream and status 2. Because the error flag prevents a partial report, the totals stay blank. Keep `day.tsv` for the next exercise.

```bash
printf 'ABC\t2\t1000\nABC 3\t1010\n' > test.tsv
LC_ALL=C awk -f totals.awk test.tsv
printf 'status=%d\n' "$?"
```

### Exercise 15  9.16 Pipeline checks and atomic rename

Exercise on page 223  ·  Solution on page 232

Give `daily.sh` an empty file. Does the previous report still agree with `before.tsv`?

Run these commands after the successful batch and backup. Redirection creates an empty file because `:` writes nothing. With no input records, the validator exits with 2. The script skips the rename, leaving `status=2` and `unchanged` on standard output.

```bash
: > empty.tsv
bash daily.sh empty.tsv
printf 'status=%d\n' "$?"
cmp before.tsv daily.tsv && echo unchanged
```

### Exercise 16  9.17 Parallel arrays and indexed arithmetic

Exercise on page 224  ·  Solution on page 232

Reduce the second quantity to 59. Then restore 60 and change the last price to 2,502 cents. What happens in each run?

With 99 shares, the first run exits with 3 before reporting a completed cost. Once all 100 shares are present, the desk saves 80 cents on the first 40 and breaks even on the last 60 before fees. Two fees consume 20 cents. The signed result is `-60 -2.40` in cents and basis points.

```bash
sed 's/40 60/40 59/' shortfall.sh | bash
printf 'status=%d\n' "$?"
sed 's/2505/2502/' shortfall.sh | bash
```
