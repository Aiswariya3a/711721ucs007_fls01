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
