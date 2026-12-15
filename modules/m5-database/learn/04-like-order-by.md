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
