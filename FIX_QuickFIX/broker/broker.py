"""A Python client for the local educational C++ gateway."""
from dataclasses import dataclass
from decimal import Decimal
from pathlib import Path
from queue import Empty, Queue
import re
import subprocess
from threading import Thread
from time import monotonic
from typing import Optional


@dataclass(frozen=True)
class Report:
    kind: str
    cl_ord_id: str
    orig_cl_ord_id: Optional[str]
    order_id: str
    exec_id: Optional[str]
    exec_type: Optional[str]
    ord_status: str
    last_qty: Optional[int]
    cum_qty: Optional[int]
    leaves_qty: Optional[int]
    avg_px: Optional[Decimal]
    text: str
    wire: str

    @classmethod
    def from_columns(cls, line: str) -> "Report":
        # Read the gateway's column format. QuickFIX/C++ already decoded FIX.
        (message_type, client, original, order_id, execution, event, status,
         last, total, leaves, average, text, wire) = line.split("\t")
        if message_type == "9":
            return cls("CANCEL_REJECT", client, original, order_id,
                       None, None, status, None, None, None, None, text, wire)
        kinds = {("0", "0"): "NEW", ("F", "1"): "PARTIAL", ("F", "2"): "FILLED",
                 ("4", "4"): "CANCELED", ("8", "8"): "REJECTED"}
        if message_type != "8" or (event, status) not in kinds:
            raise RuntimeError("Unexpected report for this exercise")
        return cls(kinds[event, status], client, original or None, order_id,
                   execution, event, status, int(last) if last else None, int(total),
                   int(leaves), Decimal(average), text, wire)


class Broker:
    """One local session. Use one Python thread to submit and receive."""

    def __init__(self, settings: Optional[str] = None) -> None:
        self._settings = settings
        self.requests = []
        self._used = set()
        self._orders = set()
        self._messages = Queue()
        self._child = None

    def __enter__(self) -> "Broker":
        if self._child is not None:
            raise RuntimeError("Create a fresh Broker for each session")
        root = Path(__file__).resolve().parent
        exe = root / "connector"
        if not exe.is_file():
            raise FileNotFoundError("Run make in the broker directory first")
        if not (root / "FIX44.xml").is_file():
            raise FileNotFoundError("Keep FIX44.xml next to connector")
        args = [str(exe)]
        if self._settings is not None:
            cfg = Path(self._settings).resolve(strict=True)
            args.extend(["--client", str(cfg)])
        self._child = subprocess.Popen(
            args, cwd=root, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
            encoding="utf-8", bufsize=1)
        self._thread = Thread(target=self._pump, daemon=True)
        self._thread.start()
        try:
            if self._next(monotonic() + 10) != "READY":
                raise RuntimeError("Expected the client logon event")
        except BaseException:
            self.close()
            raise
        return self

    def _pump(self) -> None:
        try:
            for line in self._child.stdout:
                self._messages.put(line.rstrip("\n"))
        finally:
            self._messages.put(None)

    def _next(self, deadline: float) -> str:
        try:
            line = self._messages.get(timeout=max(0, deadline - monotonic()))
        except Empty:
            raise TimeoutError("No report arrived. The order state is unknown.") from None
        if line is None or line == "LOGOUT":
            raise ConnectionError("The FIX session ended")
        if line.startswith("ERROR\t"):
            raise RuntimeError(line.split("\t", 1)[1])
        return line

    def _submit(self, verb: str, client_id: str, *fields: str) -> None:
        child = self._child
        if child is None or child.poll() is not None or child.stdin.closed:
            raise ConnectionError("Open a Broker context first")
        if (not isinstance(client_id, str)
                or not re.fullmatch(r"[A-Z0-9_-]{1,24}", client_id)
                or client_id in self._used):
            raise ValueError("Use a fresh ID of 1 to 24 uppercase letters, digits, _ or -")
        self._used.add(client_id)
        child.stdin.write("\t".join((verb, client_id, *fields)) + "\n")
        child.stdin.flush()

    def buy(self, client_id: str, symbol: str, quantity: int, price: str) -> None:
        if not isinstance(symbol, str) or not re.fullmatch(r"[A-Z]{1,12}", symbol):
            raise ValueError("Use 1 to 12 uppercase letters for a symbol")
        if type(quantity) is not int or not 1 <= quantity <= 1_000_000:
            raise ValueError("Quantity must be a positive whole number up to 1000000")
        if (not isinstance(price, str)
                or not re.fullmatch(r"[0-9]{1,6}(\.[0-9]{1,2})?", price)
                or Decimal(price) <= 0):
            raise ValueError("Pass a positive decimal price as text, e.g. '25.00'")
        self._submit("BUY", client_id, symbol, str(quantity), price)
        self._orders.add(client_id)

    def cancel(self, client_id: str, original_id: str) -> None:
        if original_id not in self._orders:
            raise ValueError("Unknown original order ID")
        self._submit("CANCEL", client_id, original_id)

    def receive(self, timeout: float = 5.0) -> Report:
        if self._child is None or self._child.stdin.closed:
            raise ConnectionError("Open a Broker context first")
        deadline = monotonic() + timeout
        while True:
            line = self._next(deadline)
            verb, _, content = line.partition("\t")
            if verb == "REQUEST":
                self.requests.append(content)
            elif verb == "REPORT":
                return Report.from_columns(content)
            else:
                raise RuntimeError("Unexpected connector message")

    def close(self) -> None:
        child = self._child
        if child is None or child.stdin.closed:
            return
        try:
            child.stdin.write("QUIT\n")
            child.stdin.close()
        except BrokenPipeError:
            pass
        try:
            child.wait(timeout=8)
        except subprocess.TimeoutExpired:
            child.kill()
            child.wait()
            raise ConnectionError("Gateway did not shut down cleanly") from None
        finally:
            self._thread.join(timeout=1)
            child.stdout.close()
        if child.returncode:
            raise ConnectionError(f"Gateway exited with status {child.returncode}")

    def __exit__(self, exc_type, exc_value, traceback) -> None:
        self.close()
