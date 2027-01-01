# FIX & QuickFIX | Worked solutions

[Code under MIT](LICENSE) · [Explanations for personal study](LICENSE-TEXT.md)

The 191 questions follow the printed edition. Page numbers refer to the supplied PDF. Test your own edit in a fresh copy of the example. Follow the file links below to see the full programs.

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

**TagValue encoding and framing**

### 1.1  TagValue parsing with str.partition

Pages 20 and 21  ·  [Original program](studies/first/Study01.py)  ·  [Revised program](studies/change/Study01.py)

**1.** Replace the instrument symbol with an order quantity field.

```python
field = "38=100"
tag, mark, value = field.partition("=")
print(tag)
print(value)
```

**Revised output**

```text
38
100
```

Both parts still arrive as text. Tag 55 names a symbol, while tag 38 tells the reader to interpret the value as a quantity.

**2.** What should the reader inspect if `partition` receives a field with no equals sign anywhere in its text?

Check the middle result before trusting the other two. Absence of the separator leaves that result empty and the original text in the first position.

**Repair to the original program, line 2**

```python
tag, mark, value = field.partition("=")
```

Close the quoted equals sign before the partition call ends. Its three results can then reach their separate names.

### 1.2  Text (58) and the split limit

Pages 22 and 23  ·  [Original program](studies/first/Study02.py)  ·  [Revised program](studies/change/Study02.py)

**1.** Limit the split to the first occurrence of the delimiter.

```python
field = "58=limit=25"
parts = field.split("=", 1)
print(parts)
```

**Revised output**

```text
['58', 'limit=25']
```

Tag 58 describes text. The unrestricted split loses the relationship between the word limit and its quoted value, while the bounded version keeps that text intact.

**2.** Can a field with an equals sign but no characters afterward be distinguished from a field missing its separator altogether?

Yes. The bounded split returns two parts for `58=`, with an empty second part. Text without any separator produces one part.

**Repair to the original program, line 1**

```python
field = "58=limit=25"
```

Use ordinary assignment for the complete text field. The other equals signs belong inside the quotes as message data.

### 1.3  SOH delimiters and byte strings

Pages 24 and 25  ·  [Original program](studies/first/Study03.py)  ·  [Revised program](studies/change/Study03.py)

**1.** Use the actual field delimiter between the two sample fields.

```python
delimiter = b"\x01"
raw = delimiter.join([b"35=D", b"55=ABC"])
print(delimiter[0])
print(repr(raw))
```

**Revised output**

```text
1
b'35=D\x0155=ABC'
```

Both byte sequences have the same length. Their separators differ by 123 in numerical value, enough to alter a checksum even if every visible field is unchanged.

**2.** Why does joining the two example fields leave the final field unterminated even when the separator byte is correct?

This method inserts a delimiter between items. Append one more SOH after the joined bytes to terminate the last field of the fragment.

**Repair to the original program, line 4**

```python
print(repr(raw))
```

The inner call produces a visible representation of the bytes. Add one closing parenthesis for the surrounding print operation.

### 1.4  Trailing delimiters and empty fields

Pages 26 and 27  ·  [Original program](studies/first/Study04.py)  ·  [Revised program](studies/change/Study04.py)

**1.** Remove one final display separator before splitting.

```python
part = "35=D|55=ABC|"
fields = part.removesuffix("|").split("|")
print(len(fields))
print(repr(fields[-1]))
```

**Revised output**

```text
2
'55=ABC'
```

The empty suffix was an artifact of splitting a terminated sequence. Removal of one terminator restores the two fields without filtering away internal evidence of malformed data.

**2.** What does the parser learn from two adjacent separators within a message rather than a single separator at its end?

Empty internal pieces may indicate a malformed field boundary. Preserve that evidence for validation instead of discarding every empty component.

**Repair to the original program, line 2**

```python
fields = part.split("|")
```

Place a quote after the vertical bar so the separator is a complete string before the method closes.

### 1.5  ClOrdID (11) and leading zeros

Pages 28 and 29  ·  [Original program](studies/first/Study05.py)  ·  [Revised program](studies/change/Study05.py)

**1.** Convert both identifiers to integers before the comparison.

```python
a = "11=0042".split("=")[1]
b = "11=42".split("=")[1]
print(int(a) == int(b))
```

**Revised output**

```text
True
```

The conversion merges two distinct strings into the same integer. Such a key could collapse separate orders if the counterparty assigns significance to the leading zeros.

**2.** Would applying ordinary text sorting to identifiers `"2"` and `"10"` place them in the same order as their integer values?

String comparison examines the first differing character. Ten begins with one and precedes two lexically, so identifier order cannot substitute for numerical order.

**Repair to the original program, line 3**

```python
print(a == b)
```

The equality test compares two client identifiers. Finish the print call after the second identifier with a round parenthesis.

### 1.6  Repeated tags in lists and dictionaries

Pages 30 and 31  ·  [Original program](studies/first/Study06.py)  ·  [Revised program](studies/change/Study06.py)

**1.** Inspect the list of pairs before any dictionary conversion.

```python
flat = "269=0|269=1"
pairs = [x.split("=") for x in flat.split("|")]
print(pairs)
```

**Revised output**

```text
[['269', '0'], ['269', '1']]
```

The dictionary retains the later side code and drops the earlier one. Both occurrences survive in the list, which still needs a group definition to interpret them.

**2.** If two occurrences of tag 269 both carry zero, how many entries would the pair list still record?

Both pairs remain in the list even when their values agree. Equal side codes can describe different price levels on one side of the book.

**Repair to the original program, line 2**

```python
pairs = [x.split("=") for x in flat.split("|")]
```

Close the inner split with parentheses and the surrounding list comprehension with a square bracket.

### 1.7  Header field order (8, 9, 35)

Pages 32 and 33  ·  [Original program](studies/first/Study07.py)  ·  [Revised program](studies/change/Study07.py)

**1.** Move the message type ahead of the body length.

```python
head = "8=FIX.4.4|35=A|9=39"
tags = [x.split("=")[0] for x in head.split("|")]
print(tags == ["8", "9", "35"])
```

**Revised output**

```text
False
```

All three fields remain present. Their new order fails the prefix check because a parser expects to discover the frame length before interpreting the message type.

**2.** Could a header beginning `8=FIX.4.4|9=wrong|35=A` pass this particular tag-order check despite its malformed body length?

Yes. Extraction keeps the keys and discards their values. That leaves the decimal length and actual byte count unchecked even when the order is correct.

**Repair to the original program, line 2**

```python
tags = [x.split("=")[0] for x in head.split("|")]
```

The second split requires a quoted vertical bar. Restore the closing quote before finishing the comprehension.

### 1.8  BodyLength (9) and the byte count

Pages 34 and 35  ·  [Original program](studies/first/Study08.py)  ·  [Revised program](studies/change/Study08.py)

**1.** Add a test identifier and its terminating SOH to the heartbeat fragment.

```python
body = b"35=0\x01112=P1\x01"
print(len(body))
```

**Revised output**

```text
12
```

The added field contributes its three tag digits, equals sign, two characters and delimiter. Neither version nor length itself enters this count.

**2.** Suppose the value in tag 112 grows from two ASCII characters to ten. How many additional bytes enter the count?

Eight additional bytes enter because the tag digits, equals sign and single terminator stay unchanged. Account for the difference in encoded value length.

**Repair to the original program, line 1**

```python
body = b"35=0\x01"
```

Assign the byte literal to the body with an ordinary equals sign. Preserve the escaped final delimiter.

### 1.9  CheckSum (10) and modulo 256

Pages 36 and 37  ·  [Original program](studies/first/Study09.py)  ·  [Revised program](studies/change/Study09.py)

**1.** Change the single-byte message type in the illustrative prefix.

```python
raw = b"8=FIX.4.4\x019=5\x0135=1\x01"
value = sum(raw) % 256
print(f"10={value:03d}")
```

**Revised output**

```text
10=164
```

The new character has a code one greater than the old one. This calculation checks framing arithmetic on a short fixture that omits routing and other required fields.

**2.** If the remainder is seven, what characters belong after the equals sign and how many bytes does the complete trailer occupy?

Format seven as `007`. The two tag digits, one equals sign, three checksum digits and final delimiter together occupy seven bytes.

**Repair to the original program, line 3**

```python
print(f"10={value:03d}")
```

The checksum formatter already closes with a quote. End the surrounding call with a round parenthesis instead of a bracket.

### 1.10  Byte permutations and equal checksums

Pages 38 and 39  ·  [Original program](studies/first/Study10.py)  ·  [Revised program](studies/change/Study10.py)

**1.** Reorder the letters of ABC in the second symbol.

```python
a = b"55=ABC\x01"
b = b"55=CBA\x01"
print(a == b)
print(sum(a) % 256 == sum(b) % 256)
```

**Revised output**

```text
False
True
```

The symbols remain distinct while the byte sums now agree. Checksum agreement cannot establish field order, economic meaning or sender identity.

**2.** What happens to the byte sum if one covered character rises by one and another falls by one?

Both changes cancel in the total. With the remainder unchanged, the checksum cannot establish whether the two fields arrived intact.

**Repair to the original program, line 4**

```python
print(sum(a) % 256 == sum(b) % 256)
```

Both remainders belong to one comparison. Match the first print parenthesis with a final round delimiter.

### Chapter 1 review, pages 40 and 41

**1.** The support log displays `58=limit=25|` with a vertical bar for the delimiter. How should the reader separate the tag from its value without losing part of the explanatory text?

Strip the final display separator and split at the first equals sign with `field.split("=", 1)`. The tag is 58 and the rest of the text is `limit=25`. Another split would mistake an internal character for a field boundary.

**2.** The body fragment `35=0|112=P7|` uses one printed bar per SOH byte. Count the bytes contributing to BodyLength in this fragment and explain why the checksum field would add nothing to that count.

Count five bytes for the message type and seven for the test identifier, including both field terminators. Together they contribute twelve bytes. BodyLength stops after the delimiter preceding tag 10, leaving the checksum field outside the counted region.

**3.** Suppose the sender changes the symbol `ABC` to `CBA` without changing any other bytes. Which of the message length, checksum and economic interpretation might expose the substitution?

Both symbols occupy three bytes. Their bytes contribute the same sum in either order, so the length and checksum can both survive the substitution. Comparison against the intended instrument detects the discrepancy and prevents the analyst from attributing a trade to the wrong symbol.

## Chapter 2

**Session sequencing and recovery**

### 2.1  SenderCompID (49) and TargetCompID (56)

Pages 43 and 44  ·  [Original program](studies/first/Study11.py)  ·  [Revised program](studies/change/Study11.py)

**1.** Exchange sender and target to represent the simulator’s reply.

```python
msg = {"49": "SIM", "56": "DESK"}
expected = ("SIM", "DESK")
print((msg["49"], msg["56"]) == expected)
```

**Revised output**

```text
True
```

Since both directions use the same parties, their names alone cannot determine the route. Reverse the pair and the incoming message matches the desk's expectation.

**2.** Would an inbound message addressed to SIM pass the original expectation if its sender also claimed to be SIM?

No. Correct sender identity meets one condition, but the second member must be DESK. Check both endpoints before associating the message with this route.

**Repair to the original program, line 1**

```python
msg = {"49": "DESK", "56": "SIM"}
```

Complete the simulator's quoted target name before closing the message dictionary.

### 2.2  MsgSeqNum (34) by session direction

Pages 45 and 46  ·  [Original program](studies/first/Study12.py)  ·  [Revised program](studies/change/Study12.py)

**1.** Include each sender in the key for this single pair of parties.

```python
events = [("DESK", 2), ("SIM", 2)]
keys = {(sender, seq) for sender, seq in events}
print(len(keys))
```

**Revised output**

```text
2
```

Without the sender both messages collapse to the integer two. The revised set retains the request and its response as distinct records within this session.

**2.** Why could a sender-and-number pair still collide if one archive combines several independent session days or counterparties?

Sequence numbers can recur in other sessions. Retain the configured session identity and its reset interval alongside the directional number when combining histories.

**Repair to the original program, line 1**

```python
events = [("DESK", 2), ("SIM", 2)]
```

The sender-number pairs form a list assigned in a statement. Use `=` outside that list.

### 2.3  Sequence gaps and half-open ranges

Pages 47 and 48  ·  [Original program](studies/first/Study13.py)  ·  [Revised program](studies/change/Study13.py)

**1.** Deliver sequence twelve when the receiver expects twelve.

```python
expected = 12
received = int("34=12".split("=")[1])
missing = list(range(expected, received))
print(missing)
```

**Revised output**

```text
[]
```

The first run lacks numbers twelve and thirteen. Receipt of the expected message leaves no missing positions, though the receiver must still validate the message contents.

**2.** If a message arrives at ten while twelve is expected, what limitation of the missing-number range becomes visible?

The range is empty even though ten is behind expectation. Compare the received number with twelve before distinguishing an old message from an on-time arrival.

**Repair to the original program, line 3**

```python
missing = list(range(expected, received))
```

Restore the ordinary assignment before converting the missing range to a list. Neither endpoint needs to change.

### 2.4  ResendRequest bounds (7, 16)

Pages 49 and 50  ·  [Original program](studies/first/Study14.py)  ·  [Revised program](studies/change/Study14.py)

**1.** Set the ending number equal to the starting number.

```python
request = {7: 12, 16: 12}
start, end = request[7], request[16]
print(list(range(start, end + 1)))
```

**Revised output**

```text
[12]
```

The broad request spans three positions. Equal endpoints select one missing message, which explains the extra unit in the range bound.

**2.** What should the desk conclude if a finite ending number is smaller than the positive start and is not zero?

That pair reverses the requested interval. Reject the inconsistent bounds before relying on an empty range as evidence that no recovery is needed.

**Repair to the original program, line 2**

```python
start, end = request[7], request[16]
```

Close the first lookup with a square bracket after seven. Preserve the comma separating the two endpoints.

### 2.5  Open-ended requests with EndSeqNo (16)

Pages 51 and 52  ·  [Original program](studies/first/Study15.py)  ·  [Revised program](studies/change/Study15.py)

**1.** Request a finite endpoint of seventeen instead.

```python
last_sent = 18
end = 17
limit = last_sent if end == 0 else end
print(list(range(16, limit + 1)))
```

**Revised output**

```text
[16, 17]
```

With an open end the peer includes the message at eighteen. The explicit endpoint stops one position earlier even though that message remains in storage.

**2.** Would the current range include a message numbered nineteen if the last available position advanced after the limit was calculated?

No. The local limit already holds its resolved endpoint. Later messages require processing through normal session traffic or another appropriate recovery request.

**Repair to the original program, line 1**

```python
last_sent = 18
```

Initialize the highest sent sequence with `=`. Reserve named expressions for contexts that admit them.

### 2.6  PossDupFlag (43) and retransmission

Pages 53 and 54  ·  [Original program](studies/first/Study16.py)  ·  [Revised program](studies/change/Study16.py)

**1.** Mark the old sequence as a potential retransmission.

```python
msg = {34: "7", 43: "Y"}
if int(msg[34]) < 10:
    replay = msg.get(43) == "Y"
    print("review replay" if replay else "out of turn")
```

**Revised output**

```text
review replay
```

The flag changes which checks come next. Even a flagged report can contain an execution missing from the business journal, so the classifier makes no posting decision.

**2.** Why is the default returned by `msg.get(43)` useful when the low-numbered message contains no duplicate flag?

Absence of tag 43 produces `None` and fails the comparison with Y. The classifier can identify an unmarked low number without a key lookup exception.

**Repair to the original program, line 2**

```python
if int(msg[34]) < 10:
```

Finish looking up tag 34 with a square bracket before closing the integer conversion.

### 2.7  SendingTime (52) and OrigSendingTime (122)

Pages 55 and 56  ·  [Original program](studies/first/Study17.py)  ·  [Revised program](studies/change/Study17.py)

**1.** Compare the original sending time with the same cutoff.

```python
msg = {52: "20250102-14:31:00",
       122: "20250102-14:29:00"}
cut = "20250102-14:30:00"
print(msg[122] < cut)
```

**Revised output**

```text
True
```

Fixed-width UTC strings sort by time here. Although the original send comes before the cutoff, its timestamp cannot establish when the recipient first saw the message.

**2.** Would ordinary string comparison still preserve chronological order if the hour appeared without a leading zero on some messages?

Variable-width clock fields can sort out of time order because the leading digit dominates the comparison. Parse timestamps or normalize fields to fixed-width UTC.

**Repair to the original program, line 3**

```python
cut = "20250102-14:30:00"
```

Assign the cutoff timestamp with a plain equals sign. All punctuation inside its quoted clock reading belongs to the data.

### 2.8  SequenceReset and GapFillFlag (123)

Pages 57 and 58  ·  [Original program](studies/first/Study18.py)  ·  [Revised program](studies/change/Study18.py)

**1.** Set the next expected number to eleven.

```python
gap = {35: "4", 34: 10, 123: "Y", 36: 11}
if gap[123] == "Y" and gap[36] > gap[34]:
    print(list(range(gap[34], gap[36])))
```

**Revised output**

```text
[10]
```

Instead of skipping positions ten through twelve, the shorter gap fill accounts for ten alone. Neither version supplies business data for that position.

**2.** If tag 36 equals tag 34 in this fixture, does the condition enter the branch that displays skipped numbers?

Equality fails the strict advance check. The program prints nothing from that branch, leaving an invalid or nonadvancing input for separate investigation.

**Repair to the original program, line 3**

```python
    print(list(range(gap[34], gap[36])))
```

Count the outer call as well as the list and range conversions. Three opening parentheses require three closing parentheses.

### 2.9  Heartbeat replies and TestReqID (112)

Pages 59 and 60  ·  [Original program](studies/first/Study19.py)  ·  [Revised program](studies/change/Study19.py)

**1.** Return the probe identifier in the heartbeat.

```python
probe = {35: "1", 112: "P7"}
reply = {35: "0", 112: "P7"}
matched = reply.get(112) == probe[112]
print(reply[35] == "0" and matched)
```

**Revised output**

```text
True
```

Traffic has arrived, but the first heartbeat does not answer P7. With the identifier present the desk can link the second heartbeat to its request.

**2.** Could a message with the correct probe identifier but a message type of 1 satisfy the original response test?

No. Its identifier matches, but type one denotes another request. Here a valid answer also requires the heartbeat message type zero.

**Repair to the original program, line 4**

```python
print(reply[35] == "0" and matched)
```

Add a final parenthesis after the probe comparison so both conditions feed the same print call.

### 2.10  Reject and RefSeqNum (45)

Pages 61 and 62  ·  [Original program](studies/first/Study20.py)  ·  [Revised program](studies/change/Study20.py)

**1.** Look up the referenced number in the desk’s outgoing journal.

```python
sent = {7: "Logon", 8: "Order"}
reject = {35: "3", 34: 10, 45: 8}
print(sent.get(reject[45], "unknown"))
```

**Revised output**

```text
Order
```

The reject traveled in the reverse direction, so its own number does not identify the rejected message. Reference eight links the rejection to the order in this fixture.

**2.** Which text appears if the referenced sequence does not exist in the local journal, and what should an analyst inspect next?

The lookup returns `unknown`. Check the session direction, reset interval and completeness of the archived outgoing messages before attributing the rejection to an order.

**Repair to the original program, line 3**

```python
print(sent.get(reject[34], "unknown"))
```

The fallback string ends the lookup arguments. Close the lookup and output with matching round parentheses.

### Chapter 2 review, pages 63 and 64

**1.** The desk expects inbound sequence 20 but receives 23. Give the finite ResendRequest bounds for the missing positions. How would a zero in the ending field change the request?

Use `7=20` and `16=22` to include twenty, twenty-one and twenty-two. Sequence twenty-three has already arrived. With `16=0` the requested interval extends through the latest available number, so recovery may also revisit messages already present in the receiver's journal.

**2.** Suppose a Heartbeat with no identifier arrives after the desk has sent `35=1|112=Q9|`. Which evidence remains missing, and what two fields should appear on the response that answers this probe?

Traffic has arrived, but the desk lacks a reply correlated with Q9. Look for a Heartbeat carrying `35=0` and `112=Q9`. The identifier in the reply distinguishes the response from another heartbeat sent during a quiet interval.

**3.** Suppose a replay arrives with `34=7`, `43=Y` and a recent sending timestamp in tag 52. Why might tag 122 carry an earlier time, and should the desk update its position on receipt?

Tag 122 preserves the time associated with the original transmission. The later tag 52 belongs to the resend. Check the sequence context, message purpose and business journal before posting any trade, since a possible duplicate may already have been accounted for.

## Chapter 3

**Order fields and request types**

### 3.1  Code F in MsgType and ExecType

Pages 66 and 67  ·  [Original program](studies/first/Study21.py)  ·  [Revised program](studies/change/Study21.py)

**1.** Look up the character in tag 150 rather than tag 35.

```python
meaning = {(35, "F"): "cancel request",
           (150, "F"): "trade"}
print(meaning[150, "F"])
```

**Revised output**

```text
trade
```

Read the letter together with its tag. This composite key separates an order cancellation request from a report of an executed trade.

**2.** What happens if a field supplies an unfamiliar character and the code indexes the meaning dictionary without checking membership first?

Python raises a key error when the pair is missing. Preserve both the field and the code when reporting an unsupported value.

**Repair to the original program, line 1**

```python
meaning = {(35, "F"): "cancel request",
```

Initialize the meaning dictionary with `=`, leaving its internal colons to connect each composite key to its description.

### 3.2  Symbol (55) and SecurityExchange (207)

Pages 68 and 69  ·  [Original program](studies/first/Study22.py)  ·  [Revised program](studies/change/Study22.py)

**1.** Include tag 207 in the set key for these illustrative rows.

```python
rows = [{55: "ABC", 207: "XNYS"},
        {55: "ABC", 207: "XNAS"}]
print(len({(r[55], r[207]) for r in rows}))
```

**Revised output**

```text
2
```

The two venue labels now lead to separate entries. Real instrument identification depends on the agreed identifier scheme, so this local pair need not be a universal security key.

**2.** If two rows carry the same symbol and exchange but different currencies, does the expanded example distinguish those instruments?

No. Both pairs still coincide because currency is outside the chosen key. Use the instrument definition agreed for the feed before merging such records.

**Repair to the original program, line 1**

```python
rows = [{55: "ABC", 207: "XNYS"},
```

The pair of venue rows is a standalone assignment. Remove the colon before the outer equals sign.

### 3.3  SecurityID (48) and SecurityIDSource (22)

Pages 70 and 71  ·  [Original program](studies/first/Study23.py)  ·  [Revised program](studies/change/Study23.py)

**1.** Keep the fictional identifier text and switch the declared source.

```python
msg = {48: "DEMO123", 22: "1"}
schemes = {"4": "ISIN", "1": "CUSIP"}
print(schemes[msg[22]], msg[48])
```

**Revised output**

```text
CUSIP DEMO123
```

Although the text stays fixed, changing its source selects a different label. DEMO123 is a placeholder, so format validation remains a separate step.

**2.** Would recognizing the source as ISIN prove that the sample text conforms to that identifier scheme's format rules?

No. The lookup attaches a scheme label to the supplied string. Its required length, character structure and other validation rules remain unchecked.

**Repair to the original program, line 3**

```python
print(schemes[msg[22]], msg[48])
```

Tag 22 indexes the message first. Close that inner lookup with a bracket before closing the scheme lookup.

### 3.4  Side (54) and OrderQty (38)

Pages 72 and 73  ·  [Original program](studies/first/Study24.py)  ·  [Revised program](studies/change/Study24.py)

**1.** Change the request from buy to sell without touching its size.

```python
order = {54: "2", 38: "40"}
sign = {"1": 1, "2": -1}
change = sign[order[54]] * int(order[38])
print(change)
```

**Revised output**

```text
-40
```

The requested exposure shifts from positive to negative. Both quantities describe prospective changes, since an order alone has no authority to alter an executed position.

**2.** How would a negative quantity combined with the sell code affect the computed sign in this two-side model?

Two negatives produce a positive change, reversing the economic side. Validate quantity as positive before multiplying it by the supplied side sign.

**Repair to the original program, line 1**

```python
order = {54: "1", 38: "40"}
```

Bind the order mapping to its name using ordinary assignment, preserving the colons between field numbers and their values.

### 3.5  Limit orders and required Price (44)

Pages 74 and 75  ·  [Original program](studies/first/Study25.py)  ·  [Revised program](studies/change/Study25.py)

**1.** Add the missing limit without changing the order type.

```python
order = {40: "2", 38: "100", 44: "25.05"}
missing = order[40] == "2" and 44 not in order
print("price required" if missing else "price set")
```

**Revised output**

```text
price set
```

The new field clears this specific presence check. Full validation must still consider its value, the tick size and every other required field.

**2.** If the price key exists but contains an empty string, what result does the current presence test produce?

Membership succeeds because the key exists. The branch reports a supplied price despite empty content, so numeric conversion and business checks must follow.

**Repair to the original program, line 2**

```python
missing = order[40] == "2" and 44 not in order
```

Close the quoted limit code after two so the price-presence test remains executable Python.

### 3.6  StopPx (99) and limit Price (44)

Pages 76 and 77  ·  [Original program](studies/first/Study26.py)  ·  [Revised program](studies/change/Study26.py)

**1.** Read the limit instead of the trigger in this illustrative buy order.

```python
order = {40: "4", 99: "25.00", 44: "25.05"}
print(order[44])
```

**Revised output**

```text
25.05
```

The trigger is five cents below the maximum purchase price. Even after activation the order can go unfilled because the eligible market may already be above the limit.

**2.** Does the pair of prices alone tell the program whether the stop condition has already been reached in the market?

No. These fields describe order terms. Activation depends on the agreed trigger rule and a relevant sequence of market observations or broker status events.

**Repair to the original program, line 2**

```python
print(order[99])
```

The square bracket finishes the trigger lookup. One additional round parenthesis must end the output operation.

### 3.7  TimeInForce (59) codes 0 and 3

Pages 78 and 79  ·  [Original program](studies/first/Study27.py)  ·  [Revised program](studies/change/Study27.py)

**1.** Select Immediate or Cancel in the order.

```python
order = {59: "3"}
rules = {"0": "day", "3": "immediate or cancel"}
print(rules[order[59]])
```

**Revised output**

```text
immediate or cancel
```

The immediate instruction allows a partial fill and cancels any unfilled balance. Day orders may continue to rest within its eligible trading session.

**2.** Could a partially executed immediate instruction still produce a trade report if its remaining quantity was canceled?

Yes. Cancellation of the unfilled balance leaves the completed trade intact. The journal must account for both the execution and the terminal remainder.

**Repair to the original program, line 3**

```python
print(rules[order[59]])
```

Close both nested dictionary lookups with square brackets. The final delimiter belongs to the print call.

### 3.8  ClOrdID (11) and OrigClOrdID (41)

Pages 80 and 81  ·  [Original program](studies/first/Study28.py)  ·  [Revised program](studies/change/Study28.py)

**1.** Resolve the target order through `OrigClOrdID`.

```python
chain = {"C1": "active order", "C2": "cancel"}
request = {35: "F", 11: "C2", 41: "C1"}
print(chain[request[41]])
```

**Revised output**

```text
active order
```

Look up C2 to identify the cancellation request, then follow its link to C1. The original order still needs a response confirming what happened to its balance.

**2.** If the current and prior identifiers match by mistake, how would storing both actions in the example's dictionary affect their history?

One dictionary key cannot preserve two separate descriptions. The later value can overwrite the earlier action, breaking the distinction between request and target.

**Repair to the original program, line 1**

```python
chain = {"C1": "active order", "C2": "cancel"}
```

Use `=` before the chain dictionary. Its two internal colons already connect each request identifier with its role.

### 3.9  OrderCancelReplaceRequest and OrderQty

Pages 82 and 83  ·  [Original program](studies/first/Study29.py)  ·  [Revised program](studies/change/Study29.py)

**1.** Keep the forty executed shares fixed and propose a total of one hundred.

```python
filled = 40
replace = {35: "G", 11: "C2", 41: "C1", 38: 100}
if replace[38] >= filled:
    print(replace[38] - filled)
```

**Revised output**

```text
60
```

The first proposal would leave thirty shares. With a proposed total of one hundred, sixty would remain if no other execution arrived before acceptance.

**2.** What does the fixture print if the proposed replacement total falls below the quantity already executed?

The guard fails and the example prints nothing. Real handlers need a defined rejection or reconciliation path when a proposed total falls below prior executions.

**Repair to the original program, line 4**

```python
    print(replace[38] - filled)
```

End the tag 38 lookup with a square bracket before subtracting the shares already executed.

### 3.10  OrderCancelReject and CxlRejResponseTo

Pages 84 and 85  ·  [Original program](studies/first/Study30.py)  ·  [Revised program](studies/change/Study30.py)

**1.** Change the rejected action while preserving the reported state.

```python
msg = {35: "9", 434: "2", 39: "1"}
kind = {"1": "cancel", "2": "replace"}
print("rejected", kind[msg[434]])
print("status", msg[39])
```

**Revised output**

```text
rejected replace
status 1
```

Both replies leave status one, meaning partially filled. The rejected action changes while the existing order remains the subject of later reconciliation.

**2.** Can the status code alone identify whether the customer tried to cancel the order or change its terms?

No. Either rejection may leave the order partially filled. The response-to field supplies the action that the state alone cannot recover.

**Repair to the original program, line 3**

```python
print("rejected", kind[msg[434]])
```

Close the quoted rejection label before the comma. The lookup is the second argument to the output method.

### Chapter 3 review, pages 86 and 87

**1.** The desk requests 100 shares on C1 and receives a fill for 35. It proposes replacing the total with 80 shares on C2. Which identifiers and proposed quantity belong in the replacement?

Use `35=G` with `11=C2`, `41=C1` and `38=80`. The replacement names the original accepted request and carries a fresh identifier. If accepted before another trade, the proposed total leaves forty-five shares open after the earlier thirty-five.

**2.** One report contains the character F in tag 150, while a different message contains F in tag 35. What action does each describe, and which one could contribute a new fill?

On a FIX 4.4 execution report, `150=F` describes a trade. Elsewhere, `35=F` identifies an order cancellation request. The trade can contribute a new fill after validation, while the request expresses an intention concerning the remaining balance.

**3.** Suppose an equity instruction specifies `40=4`, `99=25.00` and `44=25.05` on the buy side. Which price activates the instruction and what can happen if the first eligible offer after activation is 25.08?

The stop price of 25.00 describes the trigger according to the agreed activation rules. Once the order becomes active, its limit caps the buyer's price at 25.05. That offer of 25.08 exceeds that cap and cannot fill this order at that price.

## Chapter 4

**ExecutionReport fields and events**

### 4.1  ExecutionReport and ExecType (150)

Pages 89 and 90  ·  [Original program](studies/first/Study31.py)  ·  [Revised program](studies/change/Study31.py)

**1.** Change the purpose of the report while keeping its message type.

```python
event = {35: "8", 150: "F"}
kind = {"0": "new", "F": "trade"}
print(kind[event[150]])
```

**Revised output**

```text
trade
```

Both inputs belong to the same message family. The trade code directs the handler to find the last quantity, price and execution identity before posting anything.

**2.** How would this two-code lookup behave if an order rejection arrived with execution type eight instead of the two supported codes?

The mapping has no entry for eight and raises a key error. Add a rejection path that inspects the reason before attempting any trade accounting.

**Repair to the original program, line 2**

```python
kind = {"0": "new", "F": "trade"}
```

The execution code mapping requires statement assignment. Keep the descriptive labels as quoted values inside the dictionary.

### 4.2  LastQty (32) and CumQty (14)

Pages 91 and 92  ·  [Original program](studies/first/Study32.py)  ·  [Revised program](studies/change/Study32.py)

**1.** Add the last trade instead of the cumulative quantity.

```python
report = {32: "60", 14: "100"}
prior = 40
print(prior + int(report[32]))
```

**Revised output**

```text
100
```

Because the cumulative value already includes the first forty shares, the original sum counts them twice. After the edit the total matches the broker's one hundred shares.

**2.** What prior position do the report's last quantity of sixty and cumulative quantity of one hundred imply for this unchanged order?

Subtract the last fill from the cumulative amount to recover forty earlier shares. Compare that number with the ledger before accepting the next update.

**Repair to the original program, line 1**

```python
report = {32: "60", 14: "100"}
```

Start this report declaration with a standard equals sign. The last and cumulative quantities remain text until conversion.

### 4.3  OrderQty, CumQty and LeavesQty

Pages 93 and 94  ·  [Original program](studies/first/Study33.py)  ·  [Revised program](studies/change/Study33.py)

**1.** Reduce the reported leaves quantity by five while preserving the order and fills.

```python
msg = {38: 100, 14: 40, 151: 55}
reported = msg[14] + msg[151]
print(msg[38] - reported)
```

**Revised output**

```text
5
```

Zero indicates internal agreement for the original report. The resulting difference of five flags a discrepancy, without proving which field or prior event caused it.

**2.** Would the consistency check detect a reported cumulative amount of 45 and leaves of 55 for the same order size?

Both fields together still account for one hundred shares. Check the independent trade history to establish whether forty-five shares were executed.

**Repair to the original program, line 3**

```python
print(msg[38] - reported)
```

Finish the comparison amount with the printer's round delimiter. The tag 38 lookup already has its closing bracket.

### 4.4  LeavesQty (151) after cancellation

Pages 95 and 96  ·  [Original program](studies/first/Study34.py)  ·  [Revised program](studies/change/Study34.py)

**1.** Report the quantity still working in the market instead of the unfilled quantity.

```python
msg = {39: "4", 38: 100, 14: 40, 151: 0}
unfilled = msg[38] - msg[14]
print(msg[151])
```

**Revised output**

```text
0
```

Sixty shares were never bought. The cancellation leaves none working, which explains the zero even though the purchase fell short of its original size.

**2.** Could the quantity fields alone distinguish an order canceled after forty shares from an order that expired at the same point?

Both outcomes can leave forty executed and zero working. Inspect the terminal status and report purpose to identify how the remaining order ended.

**Repair to the original program, line 1**

```python
msg = {39: "4", 38: 100, 14: 40, 151: 0}
```

Remove the extra colon in the outer assignment without changing the canceled status in tag 39.

### 4.5  AvgPx (6) from LastPx and LastQty

Pages 97 and 98  ·  [Original program](studies/first/Study35.py)  ·  [Revised program](studies/change/Study35.py)

**1.** Move twenty shares from the dearer trade to the cheaper one.

```python
from decimal import Decimal as D
trades = [(60, D("25.00")), (40, D("25.05"))]
cash = sum(q * p for q, p in trades)
qty = sum(q for q, p in trades)
print(cash / qty)
```

**Revised output**

```text
25.02
```

The two prices and total volume stay fixed. More of the order now trades at the cheaper price, which lowers the average by one cent.

**2.** What average would the program report if it split the original forty-share purchase into two twenty-share purchases at the same price?

Two smaller purchases preserve the original cost and volume. The combined weighted average therefore remains 25.03 despite the extra execution record.

**Repair to the original program, line 2**

```python
trades = [(40, D("25.00")), (60, D("25.05"))]
```

Assign the list of quantity-price pairs using `=`. The decimal constructors inside each pair remain unchanged.

### 4.6  Duplicate detection with ExecID (17)

Pages 99 and 100  ·  [Original program](studies/first/Study36.py)  ·  [Revised program](studies/change/Study36.py)

**1.** Give the same quantity a distinct execution identifier.

```python
seen = {"E1"}
report = {17: "E2", 32: 40}
new = report[17] not in seen
print(report[32] if new else 0)
```

**Revised output**

```text
40
```

The original duplicate adds nothing. With a new identifier the equal-sized trade adds forty, assuming the report is a validated trade and repeated identifiers have consistent contents.

**2.** Why should the application compare the quantity on a repeated E1 with the first recorded quantity before skipping it?

Identifier reuse with different contents may indicate a correction or conflicting report. Sets detect repetition without retaining enough information to verify agreement.

**Repair to the original program, line 1**

```python
seen = {"E1"}
```

Initialize the set of prior execution identifiers with standard assignment before checking membership.

### 4.7  SenderCompID and ExecID as a joint key

Pages 101 and 102  ·  [Original program](studies/first/Study37.py)  ·  [Revised program](studies/change/Study37.py)

**1.** Drop the issuer from the key while keeping both reports.

```python
rows = [{49: "A", 17: "E1"}, {49: "B", 17: "E1"}]
keys = {m[17] for m in rows}
print(len(keys))
```

**Revised output**

```text
1
```

The two independent issuers each named a different execution E1. When the issuer disappears, the set collapses them to one entry and understates the number of trades.

**2.** What happens to the scoped key if both sources use the same local desk label despite representing separate brokers?

The apparent issuer no longer distinguishes the records. Replace the ambiguous label with a stable counterparty or session identity appropriate to the archive.

**Repair to the original program, line 3**

```python
print(len(keys))
```

One parenthesis closes the distinct-key count. Supply another to complete the call displaying that number.

### 4.8  Trade Correct and ExecRefID (19)

Pages 103 and 104  ·  [Original program](studies/first/Study38.py)  ·  [Revised program](studies/change/Study38.py)

**1.** Correct the quantity down to thirty-five rather than up to forty-five.

```python
prior = {"E1": 40}
fix = {150: "G", 17: "E2", 19: "E1", 32: 35}
delta = fix[32] - prior[fix[19]]
print(delta)
```

**Revised output**

```text
-5
```

Both alternatives refer to the same prior fill. One adds five shares and the other removes five. Each preserves the original execution in the audit history.

**2.** If a correction repeats the original number of shares at a different price, which ledger balance could still change?

The quantity adjustment is zero, but cash changes with the price. Compute revised gross trade value and subtract its original value to measure that difference.

**Repair to the original program, line 2**

```python
fix = {150: "G", 17: "E2", 19: "E1", 32: 45}
```

Store the correction fields with a normal assignment statement. Keep the correction and original identifiers distinct inside the mapping.

### 4.9  Trade Cancel and ExecType (150) code H

Pages 105 and 106  ·  [Original program](studies/first/Study39.py)  ·  [Revised program](studies/change/Study39.py)

**1.** Reverse the first execution instead of the second.

```python
fills = {"E1": 40, "E2": 60}
event = {150: "H", 17: "E3", 19: "E1"}
position = sum(fills.values())
print(position - fills[event[19]])
```

**Revised output**

```text
60
```

After the larger fill is reversed, forty shares remain. The smaller reversal leaves sixty, so a recovery process must preserve more than the original total.

**2.** What problem arises if a second copy of the same reversal is subtracted from the position after the first was applied?

The ledger reverses the same execution twice. Keep the reversal identity and its effect so an identical replay leaves the reconciled balance intact.

**Repair to the original program, line 4**

```python
print(position - fills[event[19]])
```

Two brackets complete the execution-reference and fill lookups. The enclosing subtraction is printed with a round closing delimiter.

### 4.10  ExecType and pending cancel status

Pages 107 and 108  ·  [Original program](studies/first/Study40.py)  ·  [Revised program](studies/change/Study40.py)

**1.** Use the trade event to identify the last fill, independent of status precedence.

```python
msg = {150: "F", 39: "6", 32: 10}
trade = msg[150] == "F"
print(msg[32] if trade else 0)
```

**Revised output**

```text
10
```

Because a pending cancellation takes precedence in the reported state, the first test misses ten shares. The trade code recovers the event, subject to normal duplicate and quantity checks.

**2.** If an order later reports a pending status without a trade event, should the program infer another ten-share execution?

No. The pending state describes the order's condition. Additional shares require a distinct validated execution event with its own quantity and identity.

**Repair to the original program, line 1**

```python
msg = {150: "F", 39: "6", 32: 10}
```

Use an assignment sign before the report literal, preserving the separate event and pending-status fields.

### Chapter 4 review, pages 109 and 110

**1.** The desk has posted 30 shares on E1. Another report E2 carries `32=20`, `14=50` and `151=50` for an unchanged order of 100 shares. Which figures should enter the ledger and which verify it?

Book twenty new shares from the last quantity, assuming the event is a validated trade and E2 is new. The resulting fifty matches the cumulative quantity. Together with the fifty remaining shares, this recovers the original order size without counting the first execution twice.

**2.** Two executions bought 25 shares at 40.00 and 75 at 40.08. Calculate the average price for tag 6 and explain the error in using the unweighted mean of the trade prices.

Together the two purchases cost 1,000 plus 3,006, or 4,006 across one hundred shares. That gives 40.06 per share. The unweighted mean of 40.04 assigns half the weight to a trade that accounts for a quarter of the shares.

**3.** Execution E1 booked 50 shares. Later, correction E2 references E1 and revises the quantity to 45. What position adjustment follows, and what record should remain to interpret another copy of E2?

The revision reduces the position by five shares. Preserve E1, the link from E2 to E1, the revised amount and evidence that E2 was processed. The ledger can then recognize an identical replay without applying another reduction to the position.

## Chapter 5

**Market data groups and byte frames**

### 5.1  NoMDEntries (268) and group counts

Pages 112 and 113  ·  [Original program](studies/first/Study41.py)  ·  [Revised program](studies/change/Study41.py)

**1.** Declare a third entry without supplying a third row.

```python
count = int("268=3".split("=")[1])
rows = [("0", "25.00"), ("1", "25.05")]
print(len(rows) == count)
```

**Revised output**

```text
False
```

The missing row now causes an inconsistency. Agreement of the counts was a necessary first check, though valid prices and row boundaries still require separate checks.

**2.** Could a snapshot with two offer rows and no bid still satisfy the current count check?

Yes. Both rows contribute to the count regardless of side. Check that both sides are present before calculating a two-sided spread.

**Repair to the original program, line 2**

```python
rows = [("0", "25.00"), ("1", "25.05")]
```

Assign the snapshot rows with `=` and keep the tuples inside the list as written.

### 5.2  MDEntryType (269) as a group delimiter

Pages 114 and 115  ·  [Original program](studies/first/Study42.py)  ·  [Revised program](studies/change/Study42.py)

**1.** Count size fields instead of group starts in this incomplete example.

```python
fields = "269=0|270=25|271=40|269=1|270=26"
parts = fields.split("|")
print(sum(x.startswith("271=") for x in parts))
```

**Revised output**

```text
1
```

The fragment has two entry starts and one size. Size fields alone would suggest a single row and obscure which entry needs further validation.

**2.** Could a group start with the wrong tag, contain tag 269 later and still pass the occurrence check?

No. Occurrence totals ignore positions within each row. Group-aware validation also checks the required starting field and the order of subsequent members.

**Repair to the original program, line 1**

```python
fields = "269=0|270=25|271=40|269=1|270=26"
```

Write the display fragment as a string assigned with `=`. Every equals sign between its quotes belongs to FIX.

### 5.3  MDEntryType codes for bids, offers, trades

Pages 116 and 117  ·  [Original program](studies/first/Study43.py)  ·  [Revised program](studies/change/Study43.py)

**1.** Substitute the last sale for the offer in the subtraction.

```python
quotes = {"0": 2500, "1": 2505, "2": 2504}
print(quotes["2"] - quotes["0"])
```

**Revised output**

```text
4
```

Five cents separate the quoted bid and offer. The last trade stood four cents above the bid, so substituting it changes which distance the desk measures.

**2.** What does a negative quoted spread suggest if both prices came from a feed expected to show a consistent uncrossed book?

The stored bid exceeds the offer. Check timing, instrument identity and update order before interpreting that negative difference as an executable opportunity.

**Repair to the original program, line 2**

```python
print(quotes["1"] - quotes["0"])
```

Once the bid lookup closes, complete the printer's parenthesized argument around the difference between the two prices.

### 5.4  Bid selection by MDEntryType and price

Pages 118 and 119  ·  [Original program](studies/first/Study44.py)  ·  [Revised program](studies/change/Study44.py)

**1.** Allow both sides into the candidate list.

```python
rows = [("0", 25), ("1", 27), ("0", 26)]
bids = [p for side, p in rows if side in {"0", "1"}]
print(max(bids))
```

**Revised output**

```text
27
```

The larger offer displaces the true bid in the second calculation. Buyers and sellers face different sides, so mixing them changes the meaning of the best price.

**2.** How should the calculation respond if filtering leaves no bid prices and the next statement calls `max`?

Empty sequences have no maximum and trigger an exception. Check whether any bids survived and keep an absent quote distinct from a price of zero.

**Repair to the original program, line 2**

```python
bids = [p for side, p in rows if side == "0"]
```

The bid filter compares the side with a quoted zero. Restore its second quote before the list closes.

### 5.5  MDEntryID (278) and change actions

Pages 120 and 121  ·  [Original program](studies/first/Study45.py)  ·  [Revised program](studies/change/Study45.py)

**1.** Apply the replacement size to the other bid identifier.

```python
book = {"B1": 40, "B2": 80}
row = {279: "1", 278: "B2", 271: 55}
if row[279] == "1" and row[278] in book:
    book[row[278]] = row[271]
print(book)
```

**Revised output**

```text
{'B1': 40, 'B2': 55}
```

Both runs receive a size of fifty-five. The updated level changes because the entry identifier supplies the address, while the size supplies the new value.

**2.** Which local state survives if the change action names a bid identifier that this book has never received?

Both existing entries survive because the membership test fails. The application should flag the missing reference before treating the unchanged book as reliable.

**Repair to the original program, line 2**

```python
row = {279: "1", 278: "B1", 271: 55}
```

End the entry identifier after B1 with a quotation mark so the next comma introduces the size field.

### 5.6  MDUpdateAction (279) and deletion

Pages 122 and 123  ·  [Original program](studies/first/Study46.py)  ·  [Revised program](studies/change/Study46.py)

**1.** Delete the larger displayed quantity instead.

```python
book = {"B1": 40, "B2": 60}
row = {279: "2", 278: "B2"}
if row[279] == "2":
    del book[row[278]]
print(sum(book.values()))
```

**Revised output**

```text
40
```

The first removal leaves sixty visible shares and the second leaves forty. Neither deletion tells the observer whether those shares traded or were withdrawn.

**2.** Would a repeated delete of B1 succeed after the first removal if the code still uses `del` without a guard?

The first deletion removes B1 and the next raises a key error. Determine whether the repeat reflects replay or an inconsistent book state.

**Repair to the original program, line 5**

```python
print(sum(book.values()))
```

Both the values method and the summation use parentheses. Match the remaining outer opening parenthesis after them.

### 5.7  MDReqID (262) and subscription removal

Pages 124 and 125  ·  [Original program](studies/first/Study47.py)  ·  [Revised program](studies/change/Study47.py)

**1.** Reference a subscription outside the local set.

```python
active = {"Q1", "Q2"}
msg = {262: "Q3", 263: "2"}
if msg[263] == "2":
    active.discard(msg[262])
print(sorted(active))
```

**Revised output**

```text
['Q1', 'Q2']
```

With Q1 as the target, the simulation removes one entry. When the identifier is unknown, both remain. Check the peer's state before declaring the feed stopped.

**2.** Why does the exercise sort the subscription identifiers before printing the remaining entries from the set?

Set iteration provides no promised business ordering. Sorted output supplies a reproducible display without implying that the identifiers arrived in that order.

**Repair to the original program, line 1**

```python
active = {"Q1", "Q2"}
```

Pair the quotation marks around the second subscription identifier before the final set delimiter.

### 5.8  Partial frames and trailer length

Pages 126 and 127  ·  [Original program](studies/first/Study48.py)  ·  [Revised program](studies/change/Study48.py)

**1.** Supply all seven bytes of the trailer in the current read.

```python
header = b"8=FIX.4.4\x019=5\x01"
body = b"35=0\x01"
raw = header + body
last = b"10=%03d\x01" % (sum(raw) % 256)
buffer = raw + last
print(len(buffer) >= len(header) + 5 + 7)
```

**Revised output**

```text
True
```

The original buffer ends in the middle of the checksum field. Once those bytes are present, this short framing fixture is ready for validation, without implying a complete session message.

**2.** Could a buffer of the expected total length still fail validation when all seven bytes of the checksum field have arrived?

Yes. Length confirms available space but says nothing about the digits or their agreement with the byte sum. Validate the trailer before accepting the frame.

**Repair to the original program, line 1**

```python
header = b"8=FIX.4.4\x019=5\x01"
```

Close the byte literal after the final SOH escape. The invisible byte still belongs inside the encoded header.

### 5.9  Receive buffers and frame boundaries

Pages 128 and 129  ·  [Original program](studies/first/Study49.py)  ·  [Revised program](studies/change/Study49.py)

**1.** Deliver a second full framing fixture in the same read.

```python
raw = b"8=FIX.4.4\x019=5\x0135=0\x01"
frame = raw + b"10=%03d\x01" % (sum(raw) % 256)
buffer = frame + frame
rest = buffer[len(frame):]
print(len(rest))
```

**Revised output**

```text
26
```

Four bytes were waiting for the next read in the first case. The second case leaves a whole frame in memory, so a receiver must check its buffer again before waiting for more traffic.

**2.** Why does the exercise know where the second frame begins without searching for another visible version string?

Here the first frame's full serialized length is known. The slice preserves every subsequent byte, even when the next version prefix is incomplete.

**Repair to the original program, line 4**

```python
rest = buffer[len(frame):]
```

The colon begins an open-ended slice. Its right boundary is a square bracket, even though its start uses a function call.

### 5.10  RawDataLength (95) and RawData (96)

Pages 130 and 131  ·  [Original program](studies/first/Study50.py)  ·  [Revised program](studies/change/Study50.py)

**1.** Try treating the data payload as ordinary text and stop at its first SOH.

```python
raw = b"95=3\x0196=A\x01B\x01"
size, data = raw.split(b"\x01", 1)
n = int(size.split(b"=")[1])
value = data.split(b"=", 1)[1]
print(repr(value.split(b"\x01")[0]))
```

**Revised output**

```text
b'A'
```

The declared length preserves the middle byte and the final B. Without that field definition, the shortcut stops after one byte and loses part of the payload.

**2.** If tag 95 claims four payload bytes but three were transmitted, which additional byte might the current length-based slice consume?

The fourth byte could be the field terminator. Check that the declared payload is followed by a separate delimiter before trusting the extracted data.

**Repair to the original program, line 4**

```python
value = data.split(b"=", 1)[1]
```

Use statement assignment to store the payload. Keep the split limit and final index so embedded delimiters survive.

### Chapter 5 review, pages 132 and 133

**1.** Suppose a market data snapshot declares `268=2` and shows `269=0|270=25.00|271=40|269=1|270=25.06|271=60|`. Identify the two sides, compute the spread and explain why a dictionary keyed by tag would be inadequate.

The bid is forty shares at 25.00 and the offer is sixty at 25.06. Their difference is six cents. The second occurrence of each tag could overwrite the first in a flat mapping, losing one side of this snapshot.

**2.** Your local book maps B1 to 50 shares and B2 to 30. One change replaces B1 with 20, followed by a delete of B2. How much visible size remains, and how much traded?

After the change B1 holds twenty shares and B2 holds thirty. Deletion of B2 leaves twenty visible. Neither update identifies an execution by itself. Separate trade evidence or event classification is needed to determine how much traded.

**3.** The payload of tag 96 consists of the bytes A, SOH and B, preceded by `95=3`. Where should the reader look for the true field terminator and what would an unrestricted split lose?

Consume three payload bytes after the equals sign of tag 96. The next byte should be the field terminator. Without a split limit, the reader would stop at the middle SOH and misinterpret the remaining B, so the declared byte count must guide the read.

## Chapter 6

**QuickFIX field maps and messages**

### 6.1  Header and body maps in FIX::Message

Pages 135 and 136  ·  [Original program](studies/first/Study51.cpp)  ·  [Revised program](studies/change/Study51.cpp)

**1.** Ask the header whether tag 49 is present.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(49, "DESK");
  m.setField(55, "ABC");
  std::cout << m.getHeader().isSetField(49);
}
```

**Revised output**

```text
1
```

Since tag 49 sits in the header, the body lookup produces zero. Search the header and the presence test returns one.

**2.** Would `m.getHeader().isSetField(55)` succeed if the symbol had been supplied through the body setter used in the example?

No. The symbol belongs to the business map in this fixture. Query the body for tag 55 even though header fields share the message object.

**Repair to the original program, line 8**

```cpp
  std::cout << m.isSetField(49);
```

Field presence is checked by invoking a method. Use parentheses around tag 49 in place of square-bracket indexing.

### 6.2  Typed fields and getField by tag

Pages 137 and 138  ·  [Original program](studies/first/Study52.cpp)  ·  [Revised program](studies/change/Study52.cpp)

**1.** Select the client identifier by changing the requested tag.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(FIX::Symbol("ABC"));
  m.setField(FIX::ClOrdID("C1"));
  std::cout << m.getField(11);
}
```

**Revised output**

```text
C1
```

The message contains two separate strings. Their wrappers determine where each one is stored, so changing the numeric key retrieves the request identifier without altering the instrument.

**2.** What benefit does the typed symbol wrapper offer at the write site when two stored values are both plain strings?

The wrapper carries its standard tag. Source readers can identify which value names the instrument without consulting a numerical field table for each assignment.

**Repair to the original program, line 8**

```cpp
  std::cout << m.getField(55);
```

The symbol lookup takes a numerical argument. Replace the closing brace after 55 with the matching parenthesis.

### 6.3  Field replacement with setField

Pages 139 and 140  ·  [Original program](studies/first/Study53.cpp)  ·  [Revised program](studies/change/Study53.cpp)

**1.** Write the second price to the separate stop-price field, tag 99.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(44, "25.05");
  m.setField(99, "25.06");
  std::cout << m.getField(44);
}
```

**Revised output**

```text
25.05
```

The initial limit survives when the second value gets a different key. This isolated field test says nothing about whether an order type permits both prices.

**2.** If the program stores the price as `"25.050"`, does a generic text lookup have to discard the trailing zero?

The generic setter stores the supplied text. Text retrieval preserves its formatting, whereas conversion to a numeric value may lose that distinction.

**Repair to the original program, line 8**

```cpp
  std::cout << m.getField(44);
```

Select the price accessor with one dot between the message object and its method.

### 6.4  Optional fields with getFieldIfSet

Pages 141 and 142  ·  [Original program](studies/first/Study54.cpp)  ·  [Revised program](studies/change/Study54.cpp)

**1.** Store the same letters as a symbol while still looking for an account.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(55, "LAB");
  FIX::Account a;
  if (m.getFieldIfSet(a))
    std::cout << a.getValue();
  else std::cout << "absent";
}
```

**Revised output**

```text
absent
```

LAB remains in the message after the edit, but the account field disappears. The fallback describes the missing tag without assigning an empty account identifier.

**2.** Could an existing account field consisting of spaces pass the optional retrieval test and still fail the desk's account policy?

Yes. The boolean tells the caller that the field was found. Validation of the retrieved characters and permitted account identifiers is separate.

**Repair to the original program, line 9**

```cpp
    std::cout << a.getValue();
```

Qualify the output stream with the two-character scope operator. Keep the account accessor on the right of the insertion.

### 6.5  removeField and FieldNotFound

Pages 143 and 144  ·  [Original program](studies/first/Study55.cpp)  ·  [Revised program](studies/change/Study55.cpp)

**1.** Remove the quantity itself and leave the lookup unchanged.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.setField(38, "0");
  m.removeField(38);
  try { std::cout << m.getField(38); }
  catch (const FIX::FieldNotFound&) {
    std::cout << "missing";
  }
}
```

**Revised output**

```text
missing
```

The first map contains the text zero. Once the quantity is deleted, the handler reports absence, preserving a distinction that matters even for invalid order inputs.

**2.** Would the exception handler run if the requested field existed but its stored text was an invalid numerical quantity?

The lookup returns stored text without interpreting its numerical meaning. Conversion or type validation must detect malformed quantities after retrieval.

**Repair to the original program, line 8**

```cpp
  try { std::cout << m.getField(38); }
```

The stream operator needs the quantity lookup as its right operand. Remove the comma that precedes the message.

### 6.6  Administrative messages and isAdmin

Pages 145 and 146  ·  [Original program](studies/first/Study56.cpp)  ·  [Revised program](studies/change/Study56.cpp)

**1.** Replace the heartbeat code with the execution report code.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(35, "8");
  std::cout << m.isAdmin();
}
```

**Revised output**

```text
0
```

Heartbeats belong to the session layer, so the first predicate is true. Execution reports travel through the application path, even if they arrive between two heartbeats.

**2.** Does a positive administrative classification prove that a supplied heartbeat contains every required routing and timing field?

No. The predicate classifies the message by type. Session-level validation must still establish routing, sequence and time before accepting the message.

**Repair to the original program, line 7**

```cpp
  std::cout << m.isAdmin();
```

Check the spelling of the standard output stream before investigating the administrative classification method.

### 6.7  Serialized byte counts with bodyLength

Pages 147 and 148  ·  [Original program](studies/first/Study57.cpp)  ·  [Revised program](studies/change/Study57.cpp)

**1.** Extend the symbol by one ASCII character.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(35, "D");
  m.setField(55, "ABCD");
  std::cout << m.bodyLength();
}
```

**Revised output**

```text
13
```

The values of the other fields remain intact. One extra byte in the symbol adds one to the length, even though the number of fields is unchanged.

**2.** What change in body length follows from replacing the three-letter symbol with another three-letter ASCII symbol?

No change follows because the encoded width stays fixed. The content may differ and the checksum may change while the body length remains constant.

**Repair to the original program, line 8**

```cpp
  std::cout << m.bodyLength();
```

Delete the unmatched right parenthesis between the insertion operator and the method that computes body length.

### 6.8  toString and the CheckSum trailer

Pages 149 and 150  ·  [Original program](studies/first/Study58.cpp)  ·  [Revised program](studies/change/Study58.cpp)

**1.** Change the last digit of the test identifier from one to two.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  auto& h = m.getHeader();
  h.setField(8, "FIX.4.4");
  h.setField(35, "0");
  m.setField(112, "T2");
  m.toString();
  std::cout << m.getTrailer().getField(10);
}
```

**Revised output**

```text
041
```

Field width stays constant. The changed byte contributes one more to the sum, so the printed checksum advances by one modulo 256.

**2.** Why does the program bind the header with `auto&` before assigning its version and message type fields?

The reference directs each mutation to the header owned by the message. Separate copies would receive those writes without updating the original.

**Repair to the original program, line 11**

```cpp
  std::cout << m.getTrailer().getField(10);
```

Remove the stray plus and comma so the trailer lookup supplies the complete value sent to the output stream.

### 6.9  FIX::Message construction from a string

Pages 151 and 152  ·  [Original program](studies/first/Study59.cpp)  ·  [Revised program](studies/change/Study59.cpp)

**1.** Read the identifier from the revised source object.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(8, "FIX.4.4");
  m.getHeader().setField(35, "D");
  m.setField(11, "C1");
  FIX::Message copy(m.toString());
  m.setField(11, "C2");
  std::cout << m.getField(11);
}
```

**Revised output**

```text
C2
```

When the frame was serialized it still contained C1. The source object now holds C2, which explains why retaining original bytes helps an investigation.

**2.** Can the parsed copy establish that the original order reached a broker, given that its identifier survived the round trip?

No. Both objects exist in one process. Successful serialization and parsing demonstrate local retention of the field without supplying any evidence of external receipt.

**Repair to the original program, line 11**

```cpp
  std::cout << copy.getField(11);
```

Use two colons between the standard namespace and its output stream. The copied message still provides the identifier.

### 6.10  Checksum validation and InvalidMessage

Pages 153 and 154  ·  [Original program](studies/first/Study60.cpp)  ·  [Revised program](studies/change/Study60.cpp)

**1.** Flip the low bit of the final checksum digit before parsing.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Message.h>
int main() {
  FIX::Message m;
  m.getHeader().setField(8, "FIX.4.4");
  m.getHeader().setField(35, "0");
  auto raw = m.toString();
  raw[raw.size() - 2] ^= 1;
  try { FIX::Message x(raw); std::cout << "ok"; }
  catch (const FIX::InvalidMessage&) {
    std::cout << "bad frame";
  }
}
```

**Revised output**

```text
bad frame
```

The original operation leaves that digit untouched. One flipped bit changes the stated sum without changing the covered bytes, so the parser rejects the frame.

**2.** What is the purpose of subtracting two from the serialized length when selecting the checksum digit for this experiment?

The last byte terminates the checksum field. One position earlier the program finds the final decimal digit rather than the invisible delimiter.

**Repair to the original program, line 10**

```cpp
  try { FIX::Message x(raw); std::cout << "ok"; }
```

The successful parse branch should insert a quoted status into the stream. Remove both stray punctuation marks.

### Chapter 6 review, pages 155 and 156

**1.** Suppose a message stores `49=DESK` on its header and `55=ABC` on its body. Predict the booleans from `m.isSetField(49)` and `m.getHeader().isSetField(49)`, explaining why the results differ.

The first lookup searches the body, which contains the symbol but lacks the sender field. It returns false. The second selects the header before searching, so it finds the sender and returns true for the same numerical tag.

**2.** Some application messages omit the optional account field. How can QuickFIX populate a typed destination and indicate absence without forcing the code to treat a blank account as an identifier?

Declare `FIX::Account account;` and test `m.getFieldIfSet(account)`. Read `account.getValue()` after a successful lookup. When the flag is false, follow an explicit missing-account path. Another content check can then reject a present account field whose value is blank.

**3.** The simulator calls `m.toString()` and then changes the price on the original object. Which price remains in the saved string, and when should the application inspect the revised checksum?

The saved string retains the serialized price from the first call even as the object changes. Serialize the revised message again before inspecting its trailer so the framing fields reflect the updated bytes rather than the earlier representation.

## Chapter 7

**Typed fields and repeating groups**

### 7.1  MsgType in generated FIX44 classes

Pages 158 and 159  ·  [Original program](studies/first/Study61.cpp)  ·  [Revised program](studies/change/Study61.cpp)

**1.** Use the execution report class and inspect the same header field.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
#include <quickfix/fix44/ExecutionReport.h>
int main() {
  FIX44::ExecutionReport m;
  std::cout << m.getHeader().getField(35);
}
```

**Revised output**

```text
8
```

The two classes initialize tag 35 with different codes. That distinction enables dispatch without establishing that either object represents a complete order or report.

**2.** Where does the protocol version come from when the generated order is created without a separate BeginString argument?

The versioned class belongs to the FIX 4.4 message family. Its base construction supplies that version before business fields are added by the caller.

**Repair to the original program, line 7**

```cpp
  std::cout << m.getHeader().getField(35);
```

Close the empty header accessor with a round parenthesis before selecting its field lookup.

### 7.2  Typed access to FIX::Side

Pages 160 and 161  ·  [Original program](studies/first/Study62.cpp)  ·  [Revised program](studies/change/Study62.cpp)

**1.** Construct a sale while retaining the buy-side test.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
int main() {
  FIX44::NewOrderSingle m;
  m.set(FIX::Side('2'));
  FIX::Side side;
  m.get(side);
  std::cout << (side.getValue() == '1');
}
```

**Revised output**

```text
0
```

This comparison asks whether the order is a purchase. Once the side indicates a sale, the test returns zero without a change in size or price.

**2.** Why does the side comparison use `'1'` instead of the integer literal `1` on the right of the operator?

The accessor returns a character code. Here C++ distinguishes the character representing one from the integer with the same numerical value.

**Repair to the original program, line 9**

```cpp
  std::cout << (side.getValue() == '1');
```

Access the wrapped side through one member-selection dot, then compare the character with the quoted buy code.

### 7.3  FIX::OrderQty and numeric getValue

Pages 162 and 163  ·  [Original program](studies/first/Study63.cpp)  ·  [Revised program](studies/change/Study63.cpp)

**1.** Give the field a fractional quantity while preserving the multiplier.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
int main() {
  FIX44::NewOrderSingle m;
  m.set(FIX::OrderQty(12.5));
  FIX::OrderQty q;
  m.get(q);
  std::cout << q.getValue() * 2;
}
```

**Revised output**

```text
25
```

Twelve and a half units double to twenty-five. The wrapper can hold that number, although the instrument rules must still decide whether fractional units are permitted.

**2.** What would the example print for a stored quantity of zero, and would that result imply an admissible order?

Twice zero still equals zero. The accessor handles a numerical field, while order eligibility requires separate quantity rules for the instrument.

**Repair to the original program, line 9**

```cpp
  std::cout << q.getValue() * 2;
```

Restore the full scope operator before the output stream. The multiplication of the typed quantity can remain intact.

### 7.4  Price presence checks with isSet

Pages 164 and 165  ·  [Original program](studies/first/Study64.cpp)  ·  [Revised program](studies/change/Study64.cpp)

**1.** Supply a quantity in place of the price.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/NewOrderSingle.h>
int main() {
  FIX44::NewOrderSingle m;
  m.set(FIX::OrdType('2'));
  m.set(FIX::OrderQty(100));
  FIX::Price px;
  std::cout << m.isSet(px);
}
```

**Revised output**

```text
0
```

The next call confirms that the limit price is absent. Even a well-typed quantity cannot satisfy a requirement for a different field.

**2.** Would a present price field containing zero satisfy this method even if the venue requires a strictly positive limit?

Yes. Field presence and price eligibility answer different questions. Retrieve the actual price and test its range before accepting the limit instruction.

**Repair to the original program, line 9**

```cpp
  std::cout << m.isSet(px);
```

Place the price-presence test after the insertion operator. Delete the separator ahead of the message reference.

### 7.5  OrderCancelRequest identifier types

Pages 166 and 167  ·  [Original program](studies/first/Study65.cpp)  ·  [Revised program](studies/change/Study65.cpp)

**1.** Choose the current request identifier as the destination type.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/OrderCancelRequest.h>
int main() {
  FIX44::OrderCancelRequest m;
  m.set(FIX::ClOrdID("C3"));
  m.set(FIX::OrigClOrdID("C2"));
  FIX::ClOrdID id;
  m.get(id);
  std::cout << id.getValue();
}
```

**Revised output**

```text
C3
```

C2 points to the order to be canceled and C3 identifies the cancel request. The distinction lets a rejection refer to the attempted action without erasing its target.

**2.** Does the cancel request fixture establish that C2 was accepted earlier, or does it state what the client wants canceled?

The request identifies C2 as its intended target. Confirm prior acceptance from the broker's reports before making assumptions about the order's live state.

**Repair to the original program, line 10**

```cpp
  std::cout << id.getValue();
```

Correct the standard stream's name before extracting text from the request identifier wrapper.

### 7.6  Typed ExecType and OrdStatus access

Pages 168 and 169  ·  [Original program](studies/first/Study66.cpp)  ·  [Revised program](studies/change/Study66.cpp)

**1.** Retrieve order status from the same partial execution report.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/ExecutionReport.h>
int main() {
  FIX44::ExecutionReport m;
  m.set(FIX::ExecType('F'));
  m.set(FIX::OrdStatus('1'));
  FIX::OrdStatus x;
  m.get(x);
  std::cout << x.getValue();
}
```

**Revised output**

```text
1
```

F identifies the trade event. Status 1 leaves the order partially filled, so a trade report alone does not establish that the desk has completed the purchase.

**2.** If the order later fills in full, could tag 150 remain F while a further report carries another status?

Yes. Both fills are trade events. The final report can retain F for its event and use status two to indicate completion.

**Repair to the original program, line 10**

```cpp
  std::cout << x.getValue();
```

Begin the insertion operand with the typed destination. The right parenthesis ahead of it has no matching opening delimiter.

### 7.7  addGroup and the NoMDEntries count

Pages 170 and 171  ·  [Original program](studies/first/Study67.cpp)  ·  [Revised program](studies/change/Study67.cpp)

**1.** Append an offer after the bid by changing the reusable row and adding it again.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/MarketDataSnapshotFullRefresh.h>
int main() {
  using Book = FIX44::MarketDataSnapshotFullRefresh;
  Book b;
  Book::NoMDEntries row;
  row.set(FIX::MDEntryType('0'));
  b.addGroup(row);
  row.set(FIX::MDEntryType('1'));
  b.addGroup(row);
  std::cout << b.getField(268);
}
```

**Revised output**

```text
2
```

The first append creates one entry. QuickFIX increments the parent count on the second append, so the row count follows the stored groups rather than the number of row variables.

**2.** Can the parent count be trusted as proof that an appended market data row contains a usable numerical price?

No. Each added group counts as a stored occurrence even when the exercise supplies its side alone. Verify the required data inside each row.

**Repair to the original program, line 10**

```cpp
  std::cout << b.getField(268);
```

Strip the extra two characters between stream insertion and the parent message’s group count lookup.

### 7.8  One-based indexing with getGroup

Pages 172 and 173  ·  [Original program](studies/first/Study68.cpp)  ·  [Revised program](studies/change/Study68.cpp)

**1.** Read the second occurrence rather than the first.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/MarketDataSnapshotFullRefresh.h>
int main() {
  using Book = FIX44::MarketDataSnapshotFullRefresh;
  Book b;
  Book::NoMDEntries row;
  for (char c : {'0', '1'}) {
    row.set(FIX::MDEntryType(c));
    b.addGroup(row);
  }
  b.getGroup(2, row);
  std::cout << row.getField(269);
}
```

**Revised output**

```text
1
```

When the temporary row was reused, the first occurrence retained its original bid code. The second occurrence contains the offer code from the next pass.

**2.** Why can the loop reuse one temporary entry object without causing both stored rows to display the final side code?

Each append stores a separate copy of the row at that moment. The following update changes the temporary object without revising the earlier group.

**Repair to the original program, line 13**

```cpp
  std::cout << row.getField(269);
```

Namespace qualification needs two colons. The third one prevents the stream from receiving the entry type.

### 7.9  Group copies and replaceGroup

Pages 174 and 175  ·  [Original program](studies/first/Study69.cpp)  ·  [Revised program](studies/change/Study69.cpp)

**1.** Replace occurrence one after changing the local size and before reading it back.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/MarketDataSnapshotFullRefresh.h>
int main() {
  using Book = FIX44::MarketDataSnapshotFullRefresh;
  Book b;
  Book::NoMDEntries row;
  row.set(FIX::MDEntryType('0'));
  row.set(FIX::MDEntrySize(40));
  b.addGroup(row);
  row.set(FIX::MDEntrySize(60));
  b.replaceGroup(1, row);
  b.getGroup(1, row);
  std::cout << row.getField(271);
}
```

**Revised output**

```text
60
```

The first read overwrites the local edit with the stored forty. Once replaced, the stored occurrence carries the revised size into the next read.

**2.** Should the count in tag 268 rise when the program replaces an existing row at the same occurrence number?

No. Replacement changes the contents of an existing slot. Another append would increase the number of entries, while the replacement preserves it.

**Repair to the original program, line 13**

```cpp
  std::cout << row.getField(271);
```

The displayed quantity comes from a field accessor on the row. Invoke that method with parentheses surrounding 271.

### 7.10  Group presence checks with hasGroup

Pages 176 and 177  ·  [Original program](studies/first/Study70.cpp)  ·  [Revised program](studies/change/Study70.cpp)

**1.** Probe for a second entry without adding it.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/fix44/MarketDataSnapshotFullRefresh.h>
int main() {
  using Book = FIX44::MarketDataSnapshotFullRefresh;
  Book b;
  Book::NoMDEntries row;
  row.set(FIX::MDEntryType('0'));
  b.addGroup(row);
  std::cout << b.hasGroup(2, row);
}
```

**Revised output**

```text
0
```

Position one contains a bid. The failed test at position two indicates a missing row, which differs from a row reporting zero size.

**2.** How could the program display the side of the first row after its presence test returns true?

Call `b.getGroup(1, row)` to retrieve the stored occurrence, then inspect tag 269 on that row. The presence query alone supplies no side.

**Repair to the original program, line 10**

```cpp
  std::cout << b.hasGroup(1, row);
```

Finish the occurrence check with a closing parenthesis after the destination row. The group number stays first.

### Chapter 7 review, pages 178 and 179

**1.** Consider a generated `FIX44::NewOrderSingle` object with order type Limit and a quantity of one hundred. How can the application check for a supplied price, and what does a successful check leave unresolved?

Declare `FIX::Price px;` and inspect `m.isSet(px)`. If the check succeeds, the message contains a price. The application still needs to validate it against the instrument's increment, permitted range and other business constraints before treating the instruction as ready.

**2.** Your snapshot has two entries. After retrieving the second into `row`, the program changes its size and retrieves the second entry again. Why does the old quantity return, and what call preserves the edit?

The retrieved row is a copy. Changes to that copy leave the parent message as it was. Call `book.replaceGroup(2, row)` after changing the size and before reading it back. The occurrence number two selects the second stored entry.

**3.** One execution report contains a trade event and a partially filled status. Which destination wrappers allow separate retrieval through `m.get`, and what would interpreting the event as a terminal status get wrong?

Read the event into `FIX::ExecType` and the state into `FIX::OrdStatus`. Code F describes a trade, while status one means partial execution. If the desk treated every trade as completion, it would overlook the quantity still available for execution or cancellation.

## Chapter 8

**Sessions, stores and dictionaries**

### 8.1  SessionID and endpoint reversal

Pages 181 and 182  ·  [Original program](studies/first/Study71.cpp)  ·  [Revised program](studies/change/Study71.cpp)

**1.** Print the identity from the simulator side.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/SessionID.h>
int main() {
  FIX::SessionID id("FIX.4.4", "DESK", "SIM");
  std::cout << ~id;
}
```

**Revised output**

```text
FIX.4.4:SIM->DESK
```

Both party names trade places while the version stays fixed. The outgoing sender for one side becomes the target of the reply.

**2.** What identity should result if the unary reversal operator is applied twice to the same configured pair of parties?

Each reversal exchanges the two endpoints. Its second application restores the initial perspective with the original protocol version and session qualifier.

**Repair to the original program, line 6**

```cpp
  std::cout << id;
```

Delete one colon before the output stream so QuickFIX can use its overloaded session insertion operator.

### 8.2  SessionID qualifiers and equality

Pages 183 and 184  ·  [Original program](studies/first/Study72.cpp)  ·  [Revised program](studies/change/Study72.cpp)

**1.** Give the second session a different local qualifier.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/SessionID.h>
int main() {
  using Id = FIX::SessionID;
  Id a("FIX.4.4", "D", "S", "ONE");
  Id b("FIX.4.4", "D", "S", "TWO");
  std::cout << (a == b);
}
```

**Revised output**

```text
0
```

The new comparison fails even though the three wire identifiers agree. Local configuration distinguishes the two records without adding another counterparty identifier to the message.

**2.** Can the counterparty learn the selected session qualifier by reading the sender and target fields of a standard message?

No. The qualifier distinguishes local configuration records. It is not encoded by the ordinary sender and target identifiers in this example.

**Repair to the original program, line 8**

```cpp
  std::cout << (a == b);
```

The identity comparison is already grouped. Add the missing colon between the standard namespace and the stream name.

### 8.3  MemoryStore sequence counters

Pages 185 and 186  ·  [Original program](studies/first/Study73.cpp)  ·  [Revised program](studies/change/Study73.cpp)

**1.** Read the expected incoming number after advancing the outgoing one.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/MessageStore.h>
int main() {
  FIX::MemoryStore s;
  s.incrNextSenderMsgSeqNum();
  std::cout << s.getNextTargetMsgSeqNum();
}
```

**Revised output**

```text
1
```

Next in the outgoing sequence is two. The inbound expectation remains at one because a message sent by the desk provides no evidence of what the peer sent.

**2.** After three more outgoing increments and no incoming processing, what sender and target numbers should the fresh store expose?

Four outgoing advances from one leave the next sender number at five. The incoming expectation stays at one until its own counter changes.

**Repair to the original program, line 7**

```cpp
  std::cout << s.getNextSenderMsgSeqNum();
```

Remove the comma that interrupts stream insertion before reading the next outgoing sequence number.

### 8.4  MemoryStore::get and inclusive ranges

Pages 187 and 188  ·  [Original program](studies/first/Study74.cpp)  ·  [Revised program](studies/change/Study74.cpp)

**1.** End the requested interval at the first stored sequence.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/MessageStore.h>
int main() {
  FIX::MemoryStore s;
  s.set(3, "E1");
  s.set(4, "E2");
  std::vector<std::string> rows;
  s.get(3, 3, rows);
  std::cout << rows.size();
}
```

**Revised output**

```text
1
```

Both stored labels fall within the original request. With an upper endpoint of three the first label remains, confirming that the interval includes its endpoints.

**2.** How many stored labels should the vector contain if the requested range runs from two through five in this fixture?

The store has entries at three and four alone. Both fall inside the requested interval, so two labels are returned without placeholders for missing positions.

**Repair to the original program, line 10**

```cpp
  std::cout << rows.size();
```

Check the spelling of the standard output stream before inserting the number of replay records.

### 8.5  MemoryStore::reset and stored messages

Pages 189 and 190  ·  [Original program](studies/first/Study75.cpp)  ·  [Revised program](studies/change/Study75.cpp)

**1.** Reset this isolated store before looking for the saved frame.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/MessageStore.h>
int main() {
  FIX::MemoryStore s;
  s.set(9, "test frame");
  s.setNextSenderMsgSeqNum(10);
  std::vector<std::string> rows;
  s.reset();
  s.get(9, 9, rows);
  std::cout << rows.size() << " ";
  std::cout << s.getNextSenderMsgSeqNum();
}
```

**Revised output**

```text
0 1
```

The lost record can no longer be replayed and the outgoing counter returns to one. Such a reset would damage recovery if used to conceal a gap in an active session.

**2.** If the test writes sequence nine into a fresh store, does that operation alone assign ten as the next sender number?

No. The code sets the next outgoing number through a separate method. Stored message bytes and sequence-counter state are distinct responsibilities.

**Repair to the original program, line 10**

```cpp
  std::cout << rows.size() << " ";
```

The initial stream insertion should receive the stored-row count without a preceding right parenthesis. Preserve the following space.

### 8.6  Dictionary::setString and getInt

Pages 191 and 192  ·  [Original program](studies/first/Study76.cpp)  ·  [Revised program](studies/change/Study76.cpp)

**1.** Halve the proposed heartbeat interval and recalculate two intervals.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Dictionary.h>
int main() {
  FIX::Dictionary opts;
  opts.setString("HeartBtInt", "15");
  int interval = opts.getInt("HeartBtInt");
  std::cout << 2 * interval;
}
```

**Revised output**

```text
30
```

The output is a duration in seconds for two intervals. It illustrates the configuration unit without prescribing the timeout a live session must use.

**2.** What goes wrong if the heartbeat interval is stored as the text `"thirty"` and read through the integer accessor?

The text cannot be interpreted as a decimal integer. QuickFIX reports a configuration conversion error before the calculation of two intervals can proceed.

**Repair to the original program, line 8**

```cpp
  std::cout << 2 * interval;
```

Let the product of two and the interval follow the stream operator without the extra plus and comma.

### 8.7  Dictionary::has and getBool

Pages 193 and 194  ·  [Original program](studies/first/Study77.cpp)  ·  [Revised program](studies/change/Study77.cpp)

**1.** Read the configured value in place of testing key presence.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/Dictionary.h>
int main() {
  FIX::Dictionary opts;
  opts.setBool("ResetOnDisconnect", false);
  std::cout << opts.getBool("ResetOnDisconnect");
}
```

**Revised output**

```text
0
```

The setting exists, so the presence test succeeds. Its stored value disables the option, which explains why reading the boolean yields zero.

**2.** Could the program distinguish a misspelled configuration key from a valid false flag before asking for a typed value?

Check the intended key with `has` first. Misspellings can leave that key absent even when the user expected an explicit false setting.

**Repair to the original program, line 7**

```cpp
  std::cout << opts.has("ResetOnDisconnect");
```

Repair the namespace separator before the stream. The setting-presence query itself is already a valid expression.

### 8.8  DataDictionary field names and tags

Pages 195 and 196  ·  [Original program](studies/first/Study78.cpp)  ·  [Revised program](studies/change/Study78.cpp)

**1.** Resolve the price field using the same two-name dictionary.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/DataDictionary.h>
int main() {
  FIX::DataDictionary d;
  d.addFieldName(55, "Symbol");
  d.addFieldName(44, "Price");
  int tag = 0;
  d.getFieldTag("Price", tag);
  std::cout << tag;
}
```

**Revised output**

```text
44
```

The lookup translates a human-readable field name into a numeric key. This miniature registry contains two entries and has none of the other validation rules of the full FIX 4.4 dictionary.

**2.** What should the caller inspect before relying on the output variable when a dictionary lookup uses an unregistered name?

Inspect the boolean returned by the lookup. If it reports failure, the initial number provides no evidence of a valid tag mapping.

**Repair to the original program, line 10**

```cpp
  std::cout << tag;
```

Add a second colon to qualify the output stream before inserting the dictionary's numeric tag.

### 8.9  Message membership with isMsgField

Pages 197 and 198  ·  [Original program](studies/first/Study79.cpp)  ·  [Revised program](studies/change/Study79.cpp)

**1.** Ask whether a heartbeat in this small dictionary includes the order price.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/DataDictionary.h>
int main() {
  FIX::DataDictionary d;
  d.addField(44);
  d.addMsgField("D", 44);
  std::cout << d.isMsgField("0", 44);
}
```

**Revised output**

```text
0
```

The field remains registered in the dictionary. Since the example assigned the price to new orders alone, the heartbeat membership check fails.

**2.** Does adding one price field to the order definition also establish every field that is required for a valid new order?

No. The miniature dictionary records a membership relation. Required fields, valid values and conditional rules still need their own definitions and validation.

**Repair to the original program, line 8**

```cpp
  std::cout << d.isMsgField("D", 44);
```

End the dictionary membership query with a parenthesis, keeping the message type and price tag as separate arguments.

### 8.10  SessionSettings defaults and overrides

Pages 199 and 200  ·  [Original program](studies/first/Study80.cpp)  ·  [Revised program](studies/change/Study80.cpp)

**1.** Override the interval within the session section.

```cpp
#include <iostream>
#include <sstream>
#include <quickfix/SessionSettings.h>
int main() {
  std::istringstream src(
    "[DEFAULT]\nConnectionType=initiator\n"
    "HeartBtInt=30\n"
    "[SESSION]\nBeginString=FIX.4.4\n"
    "SenderCompID=D\nTargetCompID=S\n"
    "HeartBtInt=15\n");
  FIX::SessionSettings cfg(src);
  FIX::SessionID id("FIX.4.4", "D", "S");
  std::cout << cfg.get(id).getInt("HeartBtInt");
}
```

**Revised output**

```text
15
```

The first lookup inherits the default of thirty seconds. With a local entry, the same session resolves to fifteen without changing the shared default or opening a connection.

**2.** If a second session omits its heartbeat entry, will the first session's local override also change that second session's interval?

Without a local entry the second session inherits thirty seconds. The first override belongs to its own configuration section and leaves the shared default intact.

**Repair to the original program, line 12**

```cpp
  std::cout << cfg.get(id).getInt("HeartBtInt");
```

One dot selects the session configuration accessor. Keep the other dot that retrieves its integer setting.

### Chapter 8 review, pages 201 and 202

**1.** Two peers share version FIX 4.4 and call themselves D and S. Give the identity from D's perspective, the reversed identity and a reason two local sessions might need different qualifiers.

Construct `FIX::SessionID id("FIX.4.4", "D", "S");`. The expression `~id` reverses the endpoints to S and D. Separate local qualifiers can distinguish two configured conversations sharing those three identifiers, though their transport and counterparty arrangements must support that design.

**2.** Each fresh `MemoryStore` starts both directional sequence counters at one. Two outgoing increments occur before any incoming report. Predict both next numbers and explain what a reset would do to stored replay evidence.

The next outgoing number is three, while the incoming expectation stays at one. Once this test store resets, both counters return to their starting values. Prior outbound records disappear and can no longer be replayed.

**3.** Your local dictionary registers tag 44 and includes it in the definition of message D. What do `isField(44)` and `isMsgField("0", 44)` test, assuming the heartbeat has no price field?

Global registration makes the first query true. The second looks for the price in the heartbeat definition and returns false. Validators must know which message is being interpreted before deciding whether a recognized tag belongs there.

## Workshop solutions

Use the program named in each exercise as your starting point. The excerpts show the relevant changes, checks or message fields.

### Exercise 1  9.1 SOH delimiters and ASCII encoding

Exercise on page 204  ·  Solution on page 248

Reduce the price in `wire.py` from 25.05 to 25.04. Predict tags 9 and 10 before running the encoder again. Restore the original input afterwards.

The replacement takes the same number of bytes, so BodyLength stays at 111. The last digit has dropped from ASCII 53 to 52, decreasing the sum by one. Here the remainder falls from 39 to 38. The trailer keeps three digits. Add this check after the construction of `body`.

```python
changed = body.replace(b"25.05", b"25.04")
frame = encode(changed)
assert b"9=111" + S in frame
assert frame.endswith(b"10=038" + S)
```

### Exercise 2  9.3 Session identifiers and MsgSeqNum

Exercise on page 207  ·  Solution on page 248

DESK sends a heartbeat with sequence 3 and then a new order. SIM has sent two messages. If neither side sends anything else, which sequence numbers appear on the order and its acknowledgment?

The order advances the outgoing DESK counter to 4. SIM has issued numbers 1 and 2, so the reply uses 3. The next local number depends on the sender. These excerpts give selected fields in each direction.

```text
35=D|34=4|49=DESK|56=SIM|
35=8|34=3|49=SIM|56=DESK|
```

### Exercise 3  9.5 NewOrderSingle fields and codes

Exercise on page 209  ·  Solution on page 249

The same session receives two new orders labeled `C1` at limits of 25.05 and 25.10. Should the desk replace the stored limit with the second price? Show the fields that expose the problem.

Both messages identify a new order. The second reuses the identifier with different terms. Flag the conflict and reconcile the original with the broker before authorizing a new request. Look for a separate report confirming any replacement. The following extracts show the disagreement.

```text
35=D|11=C1|40=2|44=25.05|
35=D|11=C1|40=2|44=25.10|
```

### Exercise 4  9.7 OrderCancelRequest and OrigClOrdID

Exercise on page 211  ·  Solution on page 249

After a fill of 40 shares on `C1`, propose a new total of 70. Identify the replacement request and calculate the open balance if the broker accepts it before any further trade.

Give the request a fresh identifier, here `R1`, and link it to `C1`. Tag 38 contains the revised total. While the change is pending the previous terms still matter. Once accepted, 70 less 40 leaves 30 shares open. These are selected request and report fields.

```text
35=G|11=R1|41=C1|38=70|
35=8|11=R1|150=5|39=1|14=40|151=30|
```

### Exercise 5  9.12 Typed FIX44::NewOrderSingle fields

Exercise on page 218  ·  Solution on page 250

Remove the price setter in `messages.hpp`. Would a successful build prove that the resulting limit order was valid? Add a check before the function returns.

The constructor sets the order type to limit but can still build a message without its price. Check for tag 44 before handing this order to the session. Include `<stdexcept>` at the top of the file. The guard throws until you restore the price setter.

```cpp
if (!m.isSetField(44)) {
    throw std::invalid_argument("Missing price");
}
return m;
```

### Exercise 6  9.18 Snapshot groups and incremental updates

Exercise on page 225  ·  Solution on page 250

The snapshot shows 25.00 bid and 25.05 offered. An incremental update is missing. May the last spread be published as current? Show how to mark the result unavailable in Python.

The old spread was five cents. The missing update could have removed a side or changed its price. Withhold a current value until a fresh snapshot or a complete recovery restores the book. Store cents as integers so the test for the original spread is unambiguous.

```python
bid, ask = 2500, 2505
assert ask - bid == 5
gap = True
spread = None if gap else ask - bid
assert spread is None
```

### Exercise 7  9.19 LastQty and LastPx aggregation

Exercise on page 227  ·  Solution on page 251

The desk has the first trade for 40 shares but lost the next report. Tag 14 later reads 100. Given two trades and no corrections, can you recover the missing price? Show two possible cash amounts before fees.

The missing trade accounts for 60 shares. Its price remains unknown. With the first 40 shares at 25.00, the two candidate prices below produce totals of 250,000 and 250,300 cents. Both agree with the reported quantity. Reconcile the trade price with the broker before posting the cash.

```python
missing = 100 - 40
for price in (2500, 2505):
    print(40 * 2500 + missing * price)
```
