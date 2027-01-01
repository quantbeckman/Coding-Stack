# A local broker session

The first order asks for ten shares. The broker supplies four, then accepts a request to cancel the rest. The last report shows zero shares open and four already bought. Follow that distinction through the messages before changing the order size.

## Run the session

Use a Linux terminal, including a Linux distribution inside WSL. This example needs a C++14 compiler, GNU Make, the development headers and shared library for QuickFIX/C++ 1.15.1, and Python 3.9 or later. Python uses the standard library. The XML dictionary is included. On a Debian system that offers the 1.15.1 package, `sudo apt install build-essential libquickfix-dev python3` supplies the tools. Check the package version with `apt-cache policy libquickfix-dev`. Other engine versions may require different C++ language settings and callback declarations.

Extract the project on your computer. Open a terminal in the folder containing `broker.py` and `Makefile`. Run these commands there.

```sh
make
python3 demo.py
python3 -m unittest -v
```

The first command builds `connector`. The next one runs three independent orders through the same session. The last command runs seven tests. Five exercise the combined process and two check the separate processes and configuration limits. Allow a few seconds for each logon and logout.

```text
Event Client Order Exec Type/Status Last Cum Leaves
NEW A1 O1 E1 0/0 - 0 10
PARTIAL A1 O1 E2 F/1 4 4 6
CANCELED C1 O1 E3 4/4 - 4 0
NEW B1 O2 E4 0/0 - 0 3
FILLED B1 O2 E5 F/2 3 3 0
CANCEL_REJECT C2 O2 - -/2 - - -
REJECTED Z1 O3 E6 8/8 - 0 0
```

Here `-` stands for an absent field. Python preserves it as `None`. The cancel rejection reports status `2` because the second order filled before the cancellation arrived. It leaves out the quantity fields. The earlier fill still stands.

## Follow Chapter 10

Run `python3 walkthrough.py` to print the requests and replies for the partial fill, then compare the outcome at a lower limit. Run `python3 two_orders.py` to see why two requests on the same instrument need separate identifiers. Both scripts include assertions.

## Read the messages

Save the following as `inspect_order.py` beside `broker.py` and run `python3 inspect_order.py`. Avoid the filename `inspect.py` because it would hide a Python standard library module.

```python
from broker import Broker

with Broker() as desk:
    desk.buy("A1", "ACME", 10, "25.00")
    ack = desk.receive()
    partial = desk.receive()
    print(desk.requests[0])
    print(ack.wire)
    print(partial.wire)
    desk.cancel("C1", "A1")
    canceled = desk.receive()
    print(desk.requests[1])
    print(canceled.wire)
    print(canceled.cum_qty, canceled.leaves_qty)
```

Each `receive()` returns the next report in arrival order. Match replies to the request with `cl_ord_id` and follow a cancel back to the original order with `orig_cl_ord_id`. The method records request displays as it consumes the stream. The default setup obtains these from the simulated broker. `desk.requests` and `report.wire` display QuickFIX's serialization with a vertical bar in place of each SOH delimiter. They are for reading. Byte comparisons require the original frames. Timestamps, body lengths and checksums can vary.

Each exercise gives ACME a fresh offer of four shares at 25.00. The broker fills up to four shares once at that price if a buy limit reaches the offer. Try a limit of `"24.99"`. This time expect the initial acknowledgment, then call `cancel` before waiting for another report. Try a quantity of three at `"25.00"` to see a complete fill. Any other symbol produces an order rejection. The fixture has no later liquidity, trading fees or priority queue.

Use fresh client IDs for every order and cancellation. The Python interface accepts uppercase letters, digits, hyphens and underscores in an ID, up to 24 characters. Use a whole number from 1 through 1,000,000 for the quantity. Pass the positive limit as a string with at most six digits before the decimal point and two after it. Use one Python thread per client.

## Follow the call

1. `broker.py` starts `connector` as a child process. The context opens after the desk's `onLogon` callback emits `READY`. Python writes tab-separated commands to the child and reads its event stream.
2. `Commands::apply` in `connector.cpp` builds a typed `FIX44::NewOrderSingle` or `FIX44::OrderCancelRequest`. `FIX::Session::sendToTarget` routes it through the desk session. The client uses `FIX::SocketInitiator` with `DESK` as sender and `SIM` as target.
3. `transport.hpp` opens a one-connection TCP listener on `127.0.0.1` with an OS-assigned port. `FIX::Parser` separates the received stream into frames. The second QuickFIX session processes them as an acceptor. By default both endpoints run in the same child process.
4. `Simulator::process` in `simulator.hpp` sends execution reports or cancel rejects on the reverse session. The desk's `App::fromApp` extracts the fields for `Report.from_columns`. The original order quantity and symbol for a cancel come from the connector's local record.
5. The context manager sends `QUIT` on exit. The connector calls `client.stop()`. The session stores, order IDs and simulated positions live in memory for that run.

Success from `buy` tells you that the Python interface submitted a command. The first acknowledgment is a separate event and the first trade is another. The timeout says how long you waited. It leaves the order's actual state unresolved. Avoid resubmission on that evidence.

## Put the broker in a separate process

Open two terminals in this directory. The supplied profile describes the client session. The standalone simulator reads the same file to select a matching loopback port and heartbeat. Start the simulator in the first terminal.

```sh
./connector --simulator session.cfg
```

Wait for `LISTENING` and `127.0.0.1:19501`. Keep that terminal open while you run the following command in the second one.

```sh
python3 demo.py session.cfg
```

The demo now uses `with Broker("session.cfg") as desk:`. Python starts `connector --client` with the absolute path to the configuration file. This process runs the desk initiator alone. The terminal on the broker side shows the five requests it received. The client prints the seven replies. Compare the client IDs in each terminal before the next experiment.

Here `desk.requests` comes from the desk's `toApp` callback, which runs before transmission. The simulator prints the messages it received independently. Missing replies still call for reconciliation. The listener serves one connection and exits on disconnect. Restart it each time.

If the port is busy, change `SocketConnectPort` in the shared file to an unused local port between 1024 and 65535. You may also change `HeartBtInt` to an integer from 5 to 120 seconds. The client and simulator validate the profile and reconstruct their engine settings from these two numbers. The FIX version, IDs, schedule, dictionary and address are fixed. Alternate endpoints and extra settings are rejected. Keep the profile free of credentials.

## Scope and troubleshooting

This lab deliberately stays on loopback. It sends no orders to an external broker and requires no account. Live use would require the counterparty's FIX rules, transport and authentication requirements, session recovery, durable order records, reconciliation and independent risk controls. The report decoder covers the message combinations emitted by this fixture.

If compilation cannot find `quickfix/Session.h`, check the development package. If `libquickfix.so` is missing at launch, the Linux dynamic loader needs the library directory. With a custom installation, set `CPPFLAGS` to `-I/path/to/include` and `LDFLAGS` to `-L/path/to/lib` before running `make`. Include that library directory in `LD_LIBRARY_PATH` for the session. Keep `FIX44.xml` beside `connector` and confirm that local TCP sockets are permitted. Use `make clean` before rebuilding after a change of compiler or engine.

## References

* QuickFIX engine documentation, [Configuration](https://quickfixengine.org/c/documentation/getting-started/configuration.html) and [Sending messages](https://quickfixengine.org/c/documentation/working-with-messages/sending-messages.html).
* [FIX 4.4 data dictionary](https://github.com/quickfix/quickfix/blob/v1.15.1/spec/FIX44.xml). The distribution includes `FIX44.xml` and the license notice in `QUICKFIX-NOTICE.txt`.
* FIX 4.4 message reference, [Execution Report](https://www.onixs.biz/fix-dictionary/4.4/msgtype_8_8.html) and [Order Cancel Reject](https://www.onixs.biz/fix-dictionary/4.4/msgType_9_9.html).

This product includes software developed by quickfixengine.org (http://www.quickfixengine.org/).
