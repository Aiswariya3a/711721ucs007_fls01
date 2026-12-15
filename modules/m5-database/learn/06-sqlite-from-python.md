## SQLite from Python

The `sqlite3` module comes with Python: there's nothing to install.

```python trace
import sqlite3

db = sqlite3.connect(":memory:")
db.execute("CREATE TABLE events (title TEXT, seats INTEGER)")
db.execute("INSERT INTO events VALUES ('Python Buildathon', 40)")
db.execute("INSERT INTO events VALUES ('Web Design Workshop', 25)")
rows = db.execute("SELECT title, seats FROM events").fetchall()
for title, seats in rows:
    print(title, seats)
```

`":memory:"` makes a database that lives only while the program runs, good for trying
things out. A file name such as `"campus.db"` keeps it.

- `execute(sql)` runs one statement.
- `fetchall()` gives every row as a tuple, and `fetchone()` gives the first row or `None`.
