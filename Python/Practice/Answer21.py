from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess
import sys

with TemporaryDirectory() as folder:
    root = Path(folder)
    desk = root / "desk"
    desk.mkdir()
    (desk / "charges.py").write_text(
        "def fee(q):\n    return q + 3\n"
    )
    (desk / "__init__.py").write_text(
        "from .charges import fee\n"
    )
    (root / "check.py").write_text(
        "from desk import fee\n"
        "print(fee(6), fee(13))\n"
    )
    subprocess.run(
        [sys.executable, "check.py"],
        cwd=root, check=True
    )
