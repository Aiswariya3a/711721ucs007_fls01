## Blueprints: an app in parts

As an app grows, one `app.py` gets long. A **blueprint** is a group of routes in its own
file, plugged into the app with one line.

```mermaid
flowchart TD
    A["app.py: the app"] --> W["web pages: /, /events, /admin"]
    A --> B["api.py: blueprint 'api', every route under /api"]
    B --> E1["/api/events"]
    B --> E2["/api/events/#lt;id#gt;"]
```

`app.py` keeps the web pages. The API's routes live in `api.py`, under the prefix `/api`.

```python
# api.py
api = Blueprint("api", __name__, url_prefix="/api")

@api.route("/events")          # served at /api/events
def events(): ...

# app.py
app.register_blueprint(api)
```

Inside a blueprint, `url_for` names start with the blueprint's name: `url_for("api.events")`.
