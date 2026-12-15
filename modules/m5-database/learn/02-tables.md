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
