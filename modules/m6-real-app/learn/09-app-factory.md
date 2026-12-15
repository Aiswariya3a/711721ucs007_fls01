## The app factory and configuration

Bigger Flask apps don't make `app` at the top of a file. They write a function that
builds it, an **app factory**, so tests can build a fresh app with their own settings.

```python
def create_app(config=None):
    app = Flask(__name__)
    app.config["DATABASE"] = "campus.db"
    app.config.update(config or {})
    app.register_blueprint(api)
    return app

test_app = create_app({"TESTING": True, "DATABASE": "test.db"})
```

```mermaid
flowchart TD
    F["create_app(config)"] --> P["live app: campus.db"]
    F --> T["test app: test.db, TESTING on"]
```

One factory builds the live app with the real database, and a test app with its own
database, so tests never touch real data.

`app.config` is a dictionary of settings: `SECRET_KEY`, the database file, the admin
password. Keep them in one place, not scattered through the code.
