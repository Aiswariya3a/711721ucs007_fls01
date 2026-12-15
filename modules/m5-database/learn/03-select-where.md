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
