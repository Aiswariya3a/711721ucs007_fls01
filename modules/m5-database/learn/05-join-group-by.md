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
