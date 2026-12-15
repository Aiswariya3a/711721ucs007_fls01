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
