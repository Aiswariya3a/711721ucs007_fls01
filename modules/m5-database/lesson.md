# Saving data with SQLite

Every registration so far lives in a Python list, and a list is gone the moment the app
stops. A **database** keeps data in a file, safely, and answers questions about it.
Python comes with one built in: **SQLite**.

## Why a database

```mermaid
flowchart LR
    subgraph Before["Python list"]
        A["app running: 3 registrations"] --> B["app restarts"] --> C["0 registrations"]
    end
    subgraph After["Database file"]
        D["app running: 3 registrations"] --> E["app restarts"] --> F["still 3, read from campus.db"]
    end
```

With a list, a restart loses every registration. With a database, the data is in a
file, so it is still there when the app starts again.

A database also lets many visitors save at the same moment without mixing up their data,
and it answers questions such as "who registered for the buildathon?" in one line of
**SQL**, the language databases speak.

## Tables, rows and columns

A database holds **tables**. A table is like a spreadsheet: each **row** is one thing,
each **column** is one fact about it.

```mermaid
erDiagram
    events ||--o{ registrations : "has"
    events {
        INTEGER id PK
        TEXT title
        TEXT date
        TEXT place
        INTEGER seats
    }
    registrations {
        INTEGER id PK
        INTEGER event_id FK
        TEXT name
        TEXT email
    }
```

Campus Events needs two tables. One event has many registrations; each registration
belongs to one event.

- The **primary key** (`id`) is a number that names exactly one row.
- A **foreign key** (`registrations.event_id`) holds another table's primary key. It's
  how a registration says which event it's for.

## SELECT and WHERE

`SELECT` picks columns. `FROM` names the table. `WHERE` keeps only the rows you want.

```sql trace dataset="campus"
SELECT title, seats FROM events WHERE seats > 30;
```

Press **Visualize**: the query starts with all six events, `WHERE` removes the ones with
30 seats or fewer, then `SELECT` keeps two columns.

| You want | You write |
|---|---|
| every column | `SELECT *` |
| equal to | `WHERE place = 'Lab 3'` |
| at least | `WHERE seats >= 30` |
| both | `WHERE seats >= 30 AND place = 'Lab 3'` |

Text goes in single quotes. Every query ends with `;`.

## LIKE and ORDER BY

`LIKE` matches a pattern: `%` means "any characters here".

```sql trace dataset="campus"
SELECT title, date FROM events WHERE title LIKE '%workshop%' ORDER BY date DESC;
```

Press **Visualize**: `LIKE '%workshop%'` keeps titles containing "workshop" (in SQLite,
capital letters don't matter for LIKE), then `ORDER BY date DESC` puts the latest first.

- `'Lab%'`: starts with Lab. `'%Hall'`: ends with Hall.
- `ORDER BY date` is earliest first; add `DESC` for latest first.

Dates written as `2027-01-08` sort correctly as text, which is why we store them that way.

## JOIN and GROUP BY

A registration only knows its `event_id`. `JOIN` puts each registration next to its
event's row, so you can see the title.

```sql trace dataset="campus"
SELECT events.title, COUNT(*) AS registered
FROM registrations JOIN events ON events.id = registrations.event_id
GROUP BY events.id;
```

Press **Visualize** to see the steps:

1. `JOIN` matches each registration with its event.
2. `GROUP BY` collects the rows of each event together.
3. `COUNT(*)` counts the rows in each group.

`AS registered` names the counted column.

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

## Always use ? placeholders

Never put visitors' text into SQL with an f-string. A quote in the text breaks the query,
and a crafted value can change what the query does. That attack is called **SQL
injection**.

```mermaid
flowchart TD
    T["typed: x' OR '1'='1"] --> F["f-string SQL: WHERE title = 'x' OR '1'='1'"]
    F --> X["matches every row"]
    T --> P["placeholder: WHERE title = ?"]
    P --> S["searched as plain text: no match"]
```

With an f-string, the typed quote ends the text early and `OR '1'='1'` becomes part of
the query, so it matches everything. With `?`, the whole value is treated as text.

```python
db.execute("SELECT seats FROM events WHERE title = ?", (title,))
```

The values go in a **tuple** after the SQL. One value still needs the comma: `(title,)`.

## One connection per request

A Flask app serves many requests. Each request opens a connection when it first needs
one, keeps it in `g`, and closes it when the request ends.

```mermaid
sequenceDiagram
    participant R as Request
    participant G as g
    participant D as campus.db
    R->>G: get_db()
    G->>D: connect (first time only)
    R->>D: SELECT … (any number of queries)
    R->>G: request ends: close_db()
    G->>D: close
```

`get_db()` connects once and keeps the connection in `g`. The queries reuse it, and
`close_db()` closes it when the request is over.

`g` is a place to keep things for **one request**. `db.py` already has `get_db`,
`close_db` and `init_db`. Your job: the queries.

```python
app.teardown_appcontext(close_db)   # close at the end of every request
init_db()                           # create the tables when the app starts
```

`row_factory = sqlite3.Row` lets you read `row["title"]`, and in templates `event.title`
still works.

## Commit, or it didn't happen

`INSERT`, `UPDATE` and `DELETE` change the database only for your connection until you
call `commit()`. Then the change is saved in the file, for everyone.

```mermaid
sequenceDiagram
    participant A as Connection A
    participant F as campus.db
    participant B as Connection B
    A->>A: INSERT Asha (not saved yet)
    B->>F: COUNT? sees 0
    A->>F: commit()
    B->>F: COUNT? sees 1
```

Connection A inserts a row, but B still counts 0 until A commits. After the commit, B
counts 1.

Forgetting `commit()` is the most common database bug: everything looks fine, then the
data is gone.
