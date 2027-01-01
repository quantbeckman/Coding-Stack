"""Run postgres_check.sql in a fresh local cluster without opening a socket."""
from pathlib import Path
import re
import shutil
import subprocess
from tempfile import TemporaryDirectory


def check():
    for tool in ("initdb", "postgres"):
        if not shutil.which(tool):
            raise SystemExit(f"Add the PostgreSQL server bin directory to PATH ({tool}).")

    sql = Path(__file__).with_name("postgres_check.sql").read_text(encoding="utf-8")
    with TemporaryDirectory() as folder:
        data = str(Path(folder) / "data")
        subprocess.run(
            ["initdb", "-D", data, "--auth-local=peer", "--auth-host=reject",
             "--locale=C", "--encoding=UTF8"],
            stdout=subprocess.DEVNULL, check=True,
        )
        # Blank lines after semicolons delimit statements in single-user mode with -j.
        proc = subprocess.run(
            ["postgres", "--single", "-j", "-D", data, "-c", "jit=off", "postgres"],
            input=sql, text=True, capture_output=True, check=True,
        )
        if re.search(r"(ERROR|FATAL|PANIC):", proc.stderr):
            raise RuntimeError(proc.stderr)
        values = re.findall(r'(?:shares|cents|avg_cents) = "([^"]+)"', proc.stdout)
        if values != ["5", "503", "100.6"]:
            raise ValueError(proc.stdout)
        print(*values, sep="|")


if __name__ == "__main__":
    check()
