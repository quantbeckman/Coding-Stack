"""Run a book example in a disposable copy, leaving the reader's files alone."""
from pathlib import Path
from tempfile import TemporaryDirectory
import os
import shutil
import subprocess
import sys

def execute(folder, filename, expected=None, project=False, source=None):
    folder = Path(folder).resolve()
    src = folder / filename
    if not src.is_file() and (project or source is None):
        raise FileNotFoundError(f"Open the notebook in its language folder. Missing {src}")
    with TemporaryDirectory() as tmp:
        base = Path(tmp)
        local = base / "Practice"
        local.mkdir()
        def run(*cmd, cwd=local, stdin=None):
            env = dict(os.environ, LC_ALL="C" if filename.endswith(".sh") else "C.UTF-8")
            p = subprocess.run(cmd, input=stdin, cwd=cwd, text=True, env=env,
                               capture_output=True, timeout=120)
            if p.returncode:
                raise RuntimeError(f"{cmd} returned {p.returncode}\n{p.stderr}\n{p.stdout}")
            return p.stdout.strip()
        def single(name):
            suffix = Path(name).suffix
            if suffix == ".cpp":
                run("g++", "-std=c++20", "-O2", "-pthread", name, "-o", "lab")
                return run("./lab")
            if suffix == ".rs":
                run("rustc", "--edition=2021", name, "-o", "lab")
                return run("./lab")
            if suffix == ".sql":
                return run("sqlite3", "-batch", "-bail", "-noheader", "-list",
                           ":memory:", stdin=(local / name).read_text(encoding="utf-8"))
            if suffix == ".sh":
                return run("bash", name)
            if suffix == ".R":
                return run("Rscript", "--vanilla", name)
            if suffix == ".java":
                return run("java", name)
            if suffix == ".py":
                return run(sys.executable, name)
            raise ValueError(name)
        if project:
            for f in folder.glob("Project*.*"):
                shutil.copyfile(f, local / f.name)
            if (local / "Project01.rs").exists() and filename.endswith(".py"):
                run("rustc", "--edition=2021", "--crate-type=cdylib", "Project01.rs",
                    "-o", "libbill.so")
            if (folder.parent / "broker").is_dir():
                broker = base / "broker"
                shutil.copytree(folder.parent / "broker", broker,
                                ignore=shutil.ignore_patterns("connector", "*.log", "__pycache__"))
                run("make", cwd=broker)
                for f in sorted(local.glob("Project*.py")):
                    if f.name < filename:
                        single(f.name)
            if filename == "Project02.R":
                single("Project01.R")
            if filename == "Project03.sh":
                for n in ("daily.sh", "totals.awk"):
                    shutil.copyfile(folder.parent / n, base / n)
        elif source is None:
            shutil.copyfile(src, local / filename)
        if source is not None:
            (local / filename).write_text(source, encoding="utf-8")
        out = single(filename)
        if expected is not None and out != expected.strip():
            raise AssertionError(f"{filename}\nExpected {expected!r}\nReceived {out!r}")
        return out


if __name__ == "__main__":
    import json
    from argparse import ArgumentParser

    root = Path(__file__).resolve().parent
    books = sorted(p.parent.parent.name for p in root.glob("*/Practice/expected.json"))
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("book", nargs="?", choices=books)
    args = parser.parse_args()
    for book in ([args.book] if args.book else books):
        folder = root / book / "Practice"
        checks = json.loads((folder / "expected.json").read_text(encoding="utf-8"))
        for filename, target in checks.items():
            execute(folder, filename, target, filename.startswith("Project"))
        print(f"{book}  {len(checks)} checks passed", flush=True)
