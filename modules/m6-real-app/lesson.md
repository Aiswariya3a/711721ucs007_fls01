# Grow it into a real app

Campus Events works. This module adds what separates a class exercise from an app
people rely on: an API, a login, error pages, tests, and a plan for putting it online.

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

## A JSON API

A web page is for people. An **API** is for programs: a phone app, a notice board
screen, another college's site. They want data, not HTML, and the usual format is
**JSON**.

```python
from flask import jsonify

return jsonify([{"id": 1, "title": "Python Buildathon"}])   # a list
return jsonify(error="Event not found"), 404                 # an error, with its status
```

:::image{src="assets/step12-api.png" alt="Preview at /api/events showing JSON text: a list of event objects with id, title, date, place, seats and registered."}
:::

An API never answers an error with an HTML page: a program can't read it. Send JSON
with the right status code.

## Cookies and the session

HTTP forgets: every request arrives on its own. To remember a visitor, the server gives
the browser a **cookie**, and the browser sends it back with every request.

```mermaid
sequenceDiagram
    participant B as Browser
    participant F as Flask
    B->>F: POST /login (password)
    F-->>B: 302 + Set-Cookie: session=…signed…
    B->>F: GET /admin + Cookie: session=…
    Note over F: session["admin"] is True
    F-->>B: 200, the registrations
```

After the login, the browser carries the session cookie, and Flask reads
`session["admin"]` from it on every later request.

:::interactive{type="dsa" id="session"}
:::

Flask's `session` works like a dictionary. It is stored in the cookie and **signed**
with `SECRET_KEY`, so a visitor can read it but can't change it. Never put passwords in
it.

## A decorator that guards pages

Many pages need the same check: "logged in?" A decorator writes the check once.

```python
from functools import wraps

def login_required(view):
    @wraps(view)
    def wrapped(*args, **kwargs):
        if not session.get("admin"):
            return redirect(url_for("login"))
        return view(*args, **kwargs)
    return wrapped
```

```mermaid
flowchart LR
    R["GET /admin"] --> W["wrapped()"]
    W -- "not logged in" --> L["redirect to /login"]
    W -- "logged in" --> V["admin(): the real page"]
```

The request reaches `wrapped` first. It sends visitors who aren't logged in to the login
page, and lets everyone else through to the real view.

Put `@login_required` **below** `@app.route`. Decorators apply bottom-up: the route
must register the guarded function.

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

## Your own error pages

Flask's default 404 page is plain and has no way back. `errorhandler` replaces it:

```python
@app.errorhandler(404)
def page_not_found(error):
    return render_template("404.html"), 404
```

```mermaid
flowchart LR
    A["abort(404) in a view"] --> H["page_not_found"]
    B["no route matches"] --> H
    H --> P["404.html with the nav bar, status 404"]
```

Both a missing route and your own `abort(404)` end up in `page_not_found`, which shows
the site's own page.

Keep the status code: a "not found" page that says `200` confuses search engines and
programs. The same works for `500`, the page shown when your code crashes.

## A 404 page that helps

:::image{src="assets/step14-404.png" alt="Preview at /event/2 with status 404 NOT FOUND: the site's navigation bar, the heading Page not found, a short explanation and a link See all events."}
:::

The old link `/event/2` (missing an s) now lands on a page with the navigation bar and
a way back, and the status is still `404`.

## Tests that catch bugs

A **test** is code that checks your code. Python's `unittest` runs every method whose
name starts with `test_`:

```python
import unittest
from solution import app

class SeatsTest(unittest.TestCase):
    def setUp(self):
        self.client = app.test_client()     # runs before every test

    def test_seats_left(self):
        data = self.client.get("/api/seats/1").get_json()
        self.assertEqual(data["seats_left"], 37)
```

```mermaid
flowchart LR
    T["your tests"] --> G["correct app: all pass"]
    T --> M1["app with a bug: one fails"]
    T --> M2["app with another bug: one fails"]
```

Good tests pass on the correct app and fail on every buggy version. In the next task,
KGPractica runs your tests against hidden buggy versions to check that they catch each
bug.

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

## Going live

The development server is for your laptop only. To put Campus Events online:

```mermaid
flowchart TD
    B["Browsers"] --> N["Web server, HTTPS"] --> G["gunicorn or waitress"] --> A["your Flask app"] --> D["campus.db"]
```

Browsers talk to a web server that handles HTTPS. It passes each request to a
production server such as gunicorn (Linux) or waitress (Windows), which runs your app.

Before going live:

- `debug=False`. The debugger lets anyone who sees an error page run code on your server.
- A long random `SECRET_KEY`, read from an environment variable, never written in the code.
- Passwords read from the environment too, not left in the code.
- `requirements.txt` lists the exact package versions, so the server installs the same ones.
- Back up `campus.db`.
