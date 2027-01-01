"""Exercise the standalone listener and the client-only executable."""
from pathlib import Path
import select
import socket
import subprocess
from tempfile import TemporaryDirectory
import unittest

from broker import Broker

ROOT = Path(__file__).resolve().parent
PROFILE = (ROOT / "session.cfg").read_text()


class SplitSessionTests(unittest.TestCase):
    def test_separate_processes(self):
        with TemporaryDirectory() as temp:
            with socket.socket() as probe:
                probe.bind(("127.0.0.1", 0))
                port = probe.getsockname()[1]
            settings = Path(temp) / "alternate.cfg"
            settings.write_text(PROFILE.replace("SocketConnectPort=19501",
                                                f"SocketConnectPort={port}"))
            sim = subprocess.Popen(
                ["./connector", "--simulator", str(settings)],
                cwd=ROOT, stdout=subprocess.PIPE, text=True)
            try:
                self.assertTrue(select.select([sim.stdout], [], [], 6)[0])
                self.assertEqual(sim.stdout.readline().strip(),
                                 f"LISTENING\t127.0.0.1:{port}")
                with Broker(str(settings)) as desk:
                    desk.buy("A1", "ACME", 10, "25.00")
                    self.assertEqual(desk.receive().kind, "NEW")
                    self.assertIn("|35=D|", desk.requests[0])
                    self.assertEqual(desk.receive().leaves_qty, 6)
                    desk.cancel("C1", "A1")
                    self.assertEqual(desk.receive().kind, "CANCELED")
                self.assertEqual(sim.wait(timeout=6), 0)
                requests = sim.stdout.read()
                self.assertIn("|35=D|", requests)
                self.assertIn("|35=F|", requests)
            finally:
                if sim.poll() is None:
                    sim.kill()
                    sim.wait()
                sim.stdout.close()

    def test_refuse_other_hosts_and_fallbacks(self):
        with TemporaryDirectory() as temp:
            settings = Path(temp) / "bad.cfg"
            for bad in [PROFILE.replace("127.0.0.1", "example.invalid"),
                        PROFILE + "SocketConnectHost1=example.invalid\n"]:
                settings.write_text(bad)
                result = subprocess.run(
                    ["./connector", "--client", str(settings)],
                    cwd=ROOT, input="QUIT\n", capture_output=True, text=True, timeout=5)
                self.assertNotEqual(result.returncode, 0)
                self.assertIn("loopback profile", result.stderr)


if __name__ == "__main__":
    unittest.main()
