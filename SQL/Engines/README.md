# Two files, one purchase report

Sections 10.13 and 10.14 ask how much of a session each file covers and how much the desk paid. Day three falls in both files. Before we discard either set of records, look at the tickets. The eastern file holds X, a purchase of three shares for 301 cents, while the western file holds Y, two shares for 202 cents. Both belong in the bill.

Run the commands below from this folder. Each example stands on its own. The main SQL exercises still use SQLite.

## The SQLite comparison

```sh
sqlite3 -batch -bail -noheader -list :memory: < ../Practice/Lab14.sql
```

Read the three fields as shares, total cents and cents per share.

```text
5|503|100.6
```

## DuckDB and Parquet

Use Python 3.12 with DuckDB 2.0.1. Install the package in your active Python environment if needed.

```sh
python3 -m pip install duckdb==2.0.1
python3 parquet_check.py
```

The program writes two temporary Parquet files, reads them back and counts distinct file names by session. It checks both tickets before it runs `report.sql`.

```text
files 1 2 1 0
5|503|100.6
```

Each count belongs to a day from two through five. Two files contribute to day three. Neither contributes to day five. We can now compare what the files contain with the ranges in `../Practice/Lab13.sql`. This small example gives us one reason to keep both files despite the overlap.

## PostgreSQL without a network connection

Use Linux with the PostgreSQL 17 server tools `initdb` and `postgres` on your PATH. Choose a regular user account for this run. The Python launcher creates a temporary cluster and runs the SQL through a single PostgreSQL process. It leaves existing databases alone.

```sh
python3 offline_postgres.py
```

```text
5|503|100.6
```

The transaction in `postgres_check.sql` creates a temporary table with a key on day and ticket. Try replacing Y with X in the insert. Both purchases would now claim the same key, so the insert fails before the report can count a share. Restore Y to run the check again.

DuckDB and PostgreSQL use the same view definition. PostgreSQL verifies all three fields before rolling back. Check the two totals first when adapting this exercise to a different file. Twice the shares at twice the cost would give the same average price.
