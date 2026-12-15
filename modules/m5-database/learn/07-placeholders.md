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
