from io import StringIO

with StringIO("ABC\nXYZ\n") as f:
    print(f.readline().strip())
    print(f.closed)
