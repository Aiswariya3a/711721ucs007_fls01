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
