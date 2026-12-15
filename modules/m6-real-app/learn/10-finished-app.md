## The finished app

:::image{src="assets/step15-home.png" alt="The finished home page: a welcome heading, three number cards (4 events, 3 registrations, 97 seats in all) and a Coming up list of event cards."}
:::

The last step adds this dashboard. Then Campus Events is complete:

| File | What it does |
|---|---|
| `app.py` | The app, its pages, login and error handler |
| `db.py` | Every SQL query |
| `api.py` | The JSON API blueprint |
| `auth.py` | `login_required` |
| `templates/` | Seven pages that share `base.html` |
| `static/style.css` | The look |

```mermaid
flowchart LR
    B["Browser"] --> A["app.py"]
    P["Lobby screen"] --> API["api.py"]
    A --> D["db.py"]
    API --> D
    D --> F["campus.db"]
    A --> T["templates + static"]
```

Browsers reach the pages in `app.py`, and other programs reach `api.py`. Both read and
write the database through `db.py`, and `app.py` builds its pages from the templates.
