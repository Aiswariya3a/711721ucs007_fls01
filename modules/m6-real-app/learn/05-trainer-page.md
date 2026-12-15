## The trainer page

```mermaid
flowchart TD
    A["GET /admin"] --> Q{"session admin?"}
    Q -- no --> L["302 to /login"]
    L --> P["POST /login with the password"]
    P -- wrong --> W["401: Wrong password."]
    P -- right --> S["session admin = True, 302 to /admin"]
    S --> A
    Q -- yes --> T["the registrations table"]
```

A visitor who isn't logged in is sent to `/login`. The right password sets
`session["admin"]`, and from then on `/admin` shows the table.

:::image{src="assets/step13-admin.png" alt="The trainer page in a browser: a heading Registrations and a table with columns Event, Name and Email, listing three registrations, and a Log out link."}
:::

The table comes from one SQL query that JOINs `registrations` with `events`, as you
practised in the database milestone.
