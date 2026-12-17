## Always use ? placeholders

Never put visitors' text into SQL with an f-string. A quote in the text breaks the query,
and a crafted value can change what the query does. That attack is called **SQL
injection**.

:::interactive{type="scene" id="sql-injection"}
:::

With an f-string, the typed quote ends the text early and `OR '1'='1'` becomes part of
the query, so it matches everything. With `?`, the whole value is treated as text.

```python
db.execute("SELECT seats FROM events WHERE title = ?", (title,))
```

The values go in a **tuple** after the SQL. One value still needs the comma: `(title,)`.
