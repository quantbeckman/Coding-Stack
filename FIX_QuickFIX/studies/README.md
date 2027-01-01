# FIX & QuickFIX | Studies

[Book folder](../README.md) · [Worked solutions](../solutions.md)

The first file in each row is the program printed with the exercises. The second shows the revision on the solution page. The last reproduces the error discussed below it. Compare each repair with the original.

## Chapter 1

**TagValue encoding and framing**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 1.1 | 20–21 | TagValue parsing with str.partition | [Study01.py](first/Study01.py) | [Revision](change/Study01.py) | [Line 2](../repairs/Study01.py.txt) |
| 1.2 | 22–23 | Text (58) and the split limit | [Study02.py](first/Study02.py) | [Revision](change/Study02.py) | [Line 1](../repairs/Study02.py.txt) |
| 1.3 | 24–25 | SOH delimiters and byte strings | [Study03.py](first/Study03.py) | [Revision](change/Study03.py) | [Line 4](../repairs/Study03.py.txt) |
| 1.4 | 26–27 | Trailing delimiters and empty fields | [Study04.py](first/Study04.py) | [Revision](change/Study04.py) | [Line 2](../repairs/Study04.py.txt) |
| 1.5 | 28–29 | ClOrdID (11) and leading zeros | [Study05.py](first/Study05.py) | [Revision](change/Study05.py) | [Line 3](../repairs/Study05.py.txt) |
| 1.6 | 30–31 | Repeated tags in lists and dictionaries | [Study06.py](first/Study06.py) | [Revision](change/Study06.py) | [Line 2](../repairs/Study06.py.txt) |
| 1.7 | 32–33 | Header field order (8, 9, 35) | [Study07.py](first/Study07.py) | [Revision](change/Study07.py) | [Line 2](../repairs/Study07.py.txt) |
| 1.8 | 34–35 | BodyLength (9) and the byte count | [Study08.py](first/Study08.py) | [Revision](change/Study08.py) | [Line 1](../repairs/Study08.py.txt) |
| 1.9 | 36–37 | CheckSum (10) and modulo 256 | [Study09.py](first/Study09.py) | [Revision](change/Study09.py) | [Line 3](../repairs/Study09.py.txt) |
| 1.10 | 38–39 | Byte permutations and equal checksums | [Study10.py](first/Study10.py) | [Revision](change/Study10.py) | [Line 4](../repairs/Study10.py.txt) |

## Chapter 2

**Session sequencing and recovery**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 2.1 | 43–44 | SenderCompID (49) and TargetCompID (56) | [Study11.py](first/Study11.py) | [Revision](change/Study11.py) | [Line 1](../repairs/Study11.py.txt) |
| 2.2 | 45–46 | MsgSeqNum (34) by session direction | [Study12.py](first/Study12.py) | [Revision](change/Study12.py) | [Line 1](../repairs/Study12.py.txt) |
| 2.3 | 47–48 | Sequence gaps and half-open ranges | [Study13.py](first/Study13.py) | [Revision](change/Study13.py) | [Line 3](../repairs/Study13.py.txt) |
| 2.4 | 49–50 | ResendRequest bounds (7, 16) | [Study14.py](first/Study14.py) | [Revision](change/Study14.py) | [Line 2](../repairs/Study14.py.txt) |
| 2.5 | 51–52 | Open-ended requests with EndSeqNo (16) | [Study15.py](first/Study15.py) | [Revision](change/Study15.py) | [Line 1](../repairs/Study15.py.txt) |
| 2.6 | 53–54 | PossDupFlag (43) and retransmission | [Study16.py](first/Study16.py) | [Revision](change/Study16.py) | [Line 2](../repairs/Study16.py.txt) |
| 2.7 | 55–56 | SendingTime (52) and OrigSendingTime (122) | [Study17.py](first/Study17.py) | [Revision](change/Study17.py) | [Line 3](../repairs/Study17.py.txt) |
| 2.8 | 57–58 | SequenceReset and GapFillFlag (123) | [Study18.py](first/Study18.py) | [Revision](change/Study18.py) | [Line 3](../repairs/Study18.py.txt) |
| 2.9 | 59–60 | Heartbeat replies and TestReqID (112) | [Study19.py](first/Study19.py) | [Revision](change/Study19.py) | [Line 4](../repairs/Study19.py.txt) |
| 2.10 | 61–62 | Reject and RefSeqNum (45) | [Study20.py](first/Study20.py) | [Revision](change/Study20.py) | [Line 3](../repairs/Study20.py.txt) |

## Chapter 3

**Order fields and request types**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 3.1 | 66–67 | Code F in MsgType and ExecType | [Study21.py](first/Study21.py) | [Revision](change/Study21.py) | [Line 1](../repairs/Study21.py.txt) |
| 3.2 | 68–69 | Symbol (55) and SecurityExchange (207) | [Study22.py](first/Study22.py) | [Revision](change/Study22.py) | [Line 1](../repairs/Study22.py.txt) |
| 3.3 | 70–71 | SecurityID (48) and SecurityIDSource (22) | [Study23.py](first/Study23.py) | [Revision](change/Study23.py) | [Line 3](../repairs/Study23.py.txt) |
| 3.4 | 72–73 | Side (54) and OrderQty (38) | [Study24.py](first/Study24.py) | [Revision](change/Study24.py) | [Line 1](../repairs/Study24.py.txt) |
| 3.5 | 74–75 | Limit orders and required Price (44) | [Study25.py](first/Study25.py) | [Revision](change/Study25.py) | [Line 2](../repairs/Study25.py.txt) |
| 3.6 | 76–77 | StopPx (99) and limit Price (44) | [Study26.py](first/Study26.py) | [Revision](change/Study26.py) | [Line 2](../repairs/Study26.py.txt) |
| 3.7 | 78–79 | TimeInForce (59) codes 0 and 3 | [Study27.py](first/Study27.py) | [Revision](change/Study27.py) | [Line 3](../repairs/Study27.py.txt) |
| 3.8 | 80–81 | ClOrdID (11) and OrigClOrdID (41) | [Study28.py](first/Study28.py) | [Revision](change/Study28.py) | [Line 1](../repairs/Study28.py.txt) |
| 3.9 | 82–83 | OrderCancelReplaceRequest and OrderQty | [Study29.py](first/Study29.py) | [Revision](change/Study29.py) | [Line 4](../repairs/Study29.py.txt) |
| 3.10 | 84–85 | OrderCancelReject and CxlRejResponseTo | [Study30.py](first/Study30.py) | [Revision](change/Study30.py) | [Line 3](../repairs/Study30.py.txt) |

## Chapter 4

**ExecutionReport fields and events**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 4.1 | 89–90 | ExecutionReport and ExecType (150) | [Study31.py](first/Study31.py) | [Revision](change/Study31.py) | [Line 2](../repairs/Study31.py.txt) |
| 4.2 | 91–92 | LastQty (32) and CumQty (14) | [Study32.py](first/Study32.py) | [Revision](change/Study32.py) | [Line 1](../repairs/Study32.py.txt) |
| 4.3 | 93–94 | OrderQty, CumQty and LeavesQty | [Study33.py](first/Study33.py) | [Revision](change/Study33.py) | [Line 3](../repairs/Study33.py.txt) |
| 4.4 | 95–96 | LeavesQty (151) after cancellation | [Study34.py](first/Study34.py) | [Revision](change/Study34.py) | [Line 1](../repairs/Study34.py.txt) |
| 4.5 | 97–98 | AvgPx (6) from LastPx and LastQty | [Study35.py](first/Study35.py) | [Revision](change/Study35.py) | [Line 2](../repairs/Study35.py.txt) |
| 4.6 | 99–100 | Duplicate detection with ExecID (17) | [Study36.py](first/Study36.py) | [Revision](change/Study36.py) | [Line 1](../repairs/Study36.py.txt) |
| 4.7 | 101–102 | SenderCompID and ExecID as a joint key | [Study37.py](first/Study37.py) | [Revision](change/Study37.py) | [Line 3](../repairs/Study37.py.txt) |
| 4.8 | 103–104 | Trade Correct and ExecRefID (19) | [Study38.py](first/Study38.py) | [Revision](change/Study38.py) | [Line 2](../repairs/Study38.py.txt) |
| 4.9 | 105–106 | Trade Cancel and ExecType (150) code H | [Study39.py](first/Study39.py) | [Revision](change/Study39.py) | [Line 4](../repairs/Study39.py.txt) |
| 4.10 | 107–108 | ExecType and pending cancel status | [Study40.py](first/Study40.py) | [Revision](change/Study40.py) | [Line 1](../repairs/Study40.py.txt) |

## Chapter 5

**Market data groups and byte frames**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 5.1 | 112–113 | NoMDEntries (268) and group counts | [Study41.py](first/Study41.py) | [Revision](change/Study41.py) | [Line 2](../repairs/Study41.py.txt) |
| 5.2 | 114–115 | MDEntryType (269) as a group delimiter | [Study42.py](first/Study42.py) | [Revision](change/Study42.py) | [Line 1](../repairs/Study42.py.txt) |
| 5.3 | 116–117 | MDEntryType codes for bids, offers, trades | [Study43.py](first/Study43.py) | [Revision](change/Study43.py) | [Line 2](../repairs/Study43.py.txt) |
| 5.4 | 118–119 | Bid selection by MDEntryType and price | [Study44.py](first/Study44.py) | [Revision](change/Study44.py) | [Line 2](../repairs/Study44.py.txt) |
| 5.5 | 120–121 | MDEntryID (278) and change actions | [Study45.py](first/Study45.py) | [Revision](change/Study45.py) | [Line 2](../repairs/Study45.py.txt) |
| 5.6 | 122–123 | MDUpdateAction (279) and deletion | [Study46.py](first/Study46.py) | [Revision](change/Study46.py) | [Line 5](../repairs/Study46.py.txt) |
| 5.7 | 124–125 | MDReqID (262) and subscription removal | [Study47.py](first/Study47.py) | [Revision](change/Study47.py) | [Line 1](../repairs/Study47.py.txt) |
| 5.8 | 126–127 | Partial frames and trailer length | [Study48.py](first/Study48.py) | [Revision](change/Study48.py) | [Line 1](../repairs/Study48.py.txt) |
| 5.9 | 128–129 | Receive buffers and frame boundaries | [Study49.py](first/Study49.py) | [Revision](change/Study49.py) | [Line 4](../repairs/Study49.py.txt) |
| 5.10 | 130–131 | RawDataLength (95) and RawData (96) | [Study50.py](first/Study50.py) | [Revision](change/Study50.py) | [Line 4](../repairs/Study50.py.txt) |

## Chapter 6

**QuickFIX field maps and messages**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 6.1 | 135–136 | Header and body maps in FIX::Message | [Study51.cpp](first/Study51.cpp) | [Revision](change/Study51.cpp) | [Line 8](../repairs/Study51.cpp.txt) |
| 6.2 | 137–138 | Typed fields and getField by tag | [Study52.cpp](first/Study52.cpp) | [Revision](change/Study52.cpp) | [Line 8](../repairs/Study52.cpp.txt) |
| 6.3 | 139–140 | Field replacement with setField | [Study53.cpp](first/Study53.cpp) | [Revision](change/Study53.cpp) | [Line 8](../repairs/Study53.cpp.txt) |
| 6.4 | 141–142 | Optional fields with getFieldIfSet | [Study54.cpp](first/Study54.cpp) | [Revision](change/Study54.cpp) | [Line 9](../repairs/Study54.cpp.txt) |
| 6.5 | 143–144 | removeField and FieldNotFound | [Study55.cpp](first/Study55.cpp) | [Revision](change/Study55.cpp) | [Line 8](../repairs/Study55.cpp.txt) |
| 6.6 | 145–146 | Administrative messages and isAdmin | [Study56.cpp](first/Study56.cpp) | [Revision](change/Study56.cpp) | [Line 7](../repairs/Study56.cpp.txt) |
| 6.7 | 147–148 | Serialized byte counts with bodyLength | [Study57.cpp](first/Study57.cpp) | [Revision](change/Study57.cpp) | [Line 8](../repairs/Study57.cpp.txt) |
| 6.8 | 149–150 | toString and the CheckSum trailer | [Study58.cpp](first/Study58.cpp) | [Revision](change/Study58.cpp) | [Line 11](../repairs/Study58.cpp.txt) |
| 6.9 | 151–152 | FIX::Message construction from a string | [Study59.cpp](first/Study59.cpp) | [Revision](change/Study59.cpp) | [Line 11](../repairs/Study59.cpp.txt) |
| 6.10 | 153–154 | Checksum validation and InvalidMessage | [Study60.cpp](first/Study60.cpp) | [Revision](change/Study60.cpp) | [Line 10](../repairs/Study60.cpp.txt) |

## Chapter 7

**Typed fields and repeating groups**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 7.1 | 158–159 | MsgType in generated FIX44 classes | [Study61.cpp](first/Study61.cpp) | [Revision](change/Study61.cpp) | [Line 7](../repairs/Study61.cpp.txt) |
| 7.2 | 160–161 | Typed access to FIX::Side | [Study62.cpp](first/Study62.cpp) | [Revision](change/Study62.cpp) | [Line 9](../repairs/Study62.cpp.txt) |
| 7.3 | 162–163 | FIX::OrderQty and numeric getValue | [Study63.cpp](first/Study63.cpp) | [Revision](change/Study63.cpp) | [Line 9](../repairs/Study63.cpp.txt) |
| 7.4 | 164–165 | Price presence checks with isSet | [Study64.cpp](first/Study64.cpp) | [Revision](change/Study64.cpp) | [Line 9](../repairs/Study64.cpp.txt) |
| 7.5 | 166–167 | OrderCancelRequest identifier types | [Study65.cpp](first/Study65.cpp) | [Revision](change/Study65.cpp) | [Line 10](../repairs/Study65.cpp.txt) |
| 7.6 | 168–169 | Typed ExecType and OrdStatus access | [Study66.cpp](first/Study66.cpp) | [Revision](change/Study66.cpp) | [Line 10](../repairs/Study66.cpp.txt) |
| 7.7 | 170–171 | addGroup and the NoMDEntries count | [Study67.cpp](first/Study67.cpp) | [Revision](change/Study67.cpp) | [Line 10](../repairs/Study67.cpp.txt) |
| 7.8 | 172–173 | One-based indexing with getGroup | [Study68.cpp](first/Study68.cpp) | [Revision](change/Study68.cpp) | [Line 13](../repairs/Study68.cpp.txt) |
| 7.9 | 174–175 | Group copies and replaceGroup | [Study69.cpp](first/Study69.cpp) | [Revision](change/Study69.cpp) | [Line 13](../repairs/Study69.cpp.txt) |
| 7.10 | 176–177 | Group presence checks with hasGroup | [Study70.cpp](first/Study70.cpp) | [Revision](change/Study70.cpp) | [Line 10](../repairs/Study70.cpp.txt) |

## Chapter 8

**Sessions, stores and dictionaries**

| Section | Pages | Syntax | Original | Solution | Repair |
|---|---|---|---|---|---|
| 8.1 | 181–182 | SessionID and endpoint reversal | [Study71.cpp](first/Study71.cpp) | [Revision](change/Study71.cpp) | [Line 6](../repairs/Study71.cpp.txt) |
| 8.2 | 183–184 | SessionID qualifiers and equality | [Study72.cpp](first/Study72.cpp) | [Revision](change/Study72.cpp) | [Line 8](../repairs/Study72.cpp.txt) |
| 8.3 | 185–186 | MemoryStore sequence counters | [Study73.cpp](first/Study73.cpp) | [Revision](change/Study73.cpp) | [Line 7](../repairs/Study73.cpp.txt) |
| 8.4 | 187–188 | MemoryStore::get and inclusive ranges | [Study74.cpp](first/Study74.cpp) | [Revision](change/Study74.cpp) | [Line 10](../repairs/Study74.cpp.txt) |
| 8.5 | 189–190 | MemoryStore::reset and stored messages | [Study75.cpp](first/Study75.cpp) | [Revision](change/Study75.cpp) | [Line 10](../repairs/Study75.cpp.txt) |
| 8.6 | 191–192 | Dictionary::setString and getInt | [Study76.cpp](first/Study76.cpp) | [Revision](change/Study76.cpp) | [Line 8](../repairs/Study76.cpp.txt) |
| 8.7 | 193–194 | Dictionary::has and getBool | [Study77.cpp](first/Study77.cpp) | [Revision](change/Study77.cpp) | [Line 7](../repairs/Study77.cpp.txt) |
| 8.8 | 195–196 | DataDictionary field names and tags | [Study78.cpp](first/Study78.cpp) | [Revision](change/Study78.cpp) | [Line 10](../repairs/Study78.cpp.txt) |
| 8.9 | 197–198 | Message membership with isMsgField | [Study79.cpp](first/Study79.cpp) | [Revision](change/Study79.cpp) | [Line 8](../repairs/Study79.cpp.txt) |
| 8.10 | 199–200 | SessionSettings defaults and overrides | [Study80.cpp](first/Study80.cpp) | [Revision](change/Study80.cpp) | [Line 12](../repairs/Study80.cpp.txt) |
