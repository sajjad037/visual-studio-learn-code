# Script a SQL Server Database to a .sql File — With the Data (Generate Scripts, without the wizard)

Companion files for the Visual Studio Learn tutorial. The SSMS **Generate Scripts** wizard is a front-end: underneath, it sets options on SQL Server's scripting engine (SMO) and lets the engine write the file. This folder holds the demo database and **both files the engine produced** when we called it directly — so you can diff the trap against the copy, line by line.

## Files

| File | What it is |
|---|---|
| `00-seed-bookshelf.sql` | Builds the demo database **BookShelf** (6 tables, 34 rows, a foreign-key chain, a view, a stored procedure, an index, a trigger) |
| `counts.sql` | The counting script used before and after every restore — the proof is counted, not claimed |
| `run1-defaults.sql` | **Run 1 — the trap.** Generated with default options: schema only. 12,544 bytes, **0 INSERT statements**. Restoring it rebuilds all 6 tables with **0 rows** |
| `run2-recommended.sql` | **Run 2 — the copy.** Generated with `--schema-and-data --check-for-existence`: 20,930 bytes, **34 INSERTs**, identity values preserved (`SET IDENTITY_INSERT`), every CREATE guarded (`IF NOT EXISTS`). Restoring it rebuilds the database **34/34** |

## Reproduce it

You need a SQL Server you can experiment on and Microsoft's scripter CLI (`pip install mssql-scripter`) plus `sqlcmd`.

```bash
# 1. Seed the demo database
sqlcmd -S localhost,1433 -U sa -i 00-seed-bookshelf.sql

# 2. Run 1 — defaults (schema only)
mssql-scripter -S localhost,1433 -d BookShelf -U sa -f run1-defaults.sql

# 3. Run 2 — the recommended options
mssql-scripter -S localhost,1433 -d BookShelf -U sa -f run2-recommended.sql \
  --schema-and-data --check-for-existence

# 4. The honest test: the generated files create their own database,
#    so drop BookShelf and let a file rebuild it — then count.
sqlcmd -S localhost,1433 -U sa -Q "DROP DATABASE BookShelf;"
sqlcmd -S localhost,1433 -U sa -i run2-recommended.sql
sqlcmd -S localhost,1433 -U sa -d BookShelf -i counts.sql   # expect 34 rows total
```

Two environment notes before you run it:

- **Passwords:** the commands omit the password flag on purpose (no password is ever committed here). `sqlcmd` will prompt; for scripted runs pass `-P <password>` or set `SQLCMDPASSWORD`, and for `mssql-scripter` set `MSSQL_SCRIPTER_PASSWORD`.
- **File paths inside the checked-in files:** the two generated `.sql` files are the engine's real output from the recording environment (SQL Server on Linux), so their `CREATE DATABASE` carries Linux paths (`FILENAME = N'/var/opt/mssql/data/BookShelf.mdf'`). On a Windows instance, running the checked-in file directly fails with a file-path error (Msg 5105). Either edit the two `FILENAME` paths to a folder your instance can write to, or — cleaner — generate your own file in Step 3 and restore that one; the lesson is identical.

## The six options that decide your file

Each is a checkbox on the wizard's **Advanced** page, and a switch on the engine:

1. **Types of data to script** — schema only (the default, and the trap) vs **schema and data**.
2. **Script indexes** — in the wizard it depends on mode: whole-database includes them; picking specific objects starts with them OFF.
3. **Script triggers** — in the wizard it starts OFF.
4. **Check for object existence** — wraps every CREATE in `IF NOT EXISTS`; guards objects, not rows (a data script is still a one-shot restore onto an empty database).
5. **Script foreign keys** — the chain arrives intact.
6. **Output** — one file, or one file per object (`--file-per-object`).

Measured on SQL Server 2025 (the files in this folder are the real output of the recorded run).
