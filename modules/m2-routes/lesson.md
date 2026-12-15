# Routes and URLs

One app, many pages. Each page is a **route**: a path and the function that answers it.
In this module the Campus Events app grows from one greeting to a list of events and a
page for each one.

## One route per page

An app can have as many routes as it needs. Each one is a decorator plus a function.

```python
@app.route("/")
def home():
    return "Welcome"

@app.route("/about")
def about():
    return "We run events for students"
```

```mermaid
flowchart LR
    R1["GET /"] --> H["home()"]
    R2["GET /about"] --> A["about()"]
    R3["GET /contact"] --> X["404 Not Found"]
```

Requests for `/` and `/about` each reach their own function. `/contact` has no route, so
Flask answers 404 by itself.

Each view function needs its own **name**. Flask uses that name to tell the routes apart.

## Values in the URL

One route can answer many addresses. Put a name in angle brackets and Flask passes that
part of the path to your function.

```python
@app.route("/hello/<name>")
def hello(name):
    return f"Hello, {name}!"
```

```mermaid
flowchart LR
    U["GET /hello/Asha"] --> P["/hello/#lt;name#gt;"]
    P -- "name = 'Asha'" --> F["hello('Asha')"]
    F --> O["Hello, Asha!"]
```

The path `/hello/Asha` fits the rule `/hello/<name>`, so Flask calls `hello` with
`name = "Asha"` and the page says "Hello, Asha!".

The name in `<…>` and the function's parameter must be the same word.

## Converters check the type

A **converter** says what kind of value a part of the URL must be.

| Rule | Matches | Your function gets |
|---|---|---|
| `<name>` | any text without `/` | `str` |
| `<int:event_id>` | whole numbers only | `int` |
| `<float:price>` | decimal numbers | `float` |
| `<path:file>` | text, slashes too | `str` |

```mermaid
flowchart LR
    A["/events/3"] -- "fits int" --> V["event_id = 3"]
    B["/events/abc"] -- "not a number" --> N["404 Not Found"]
```

With `<int:event_id>`, `/events/3` calls the view with the number 3, but `/events/abc`
doesn't fit and gets 404 without your code running.

`int` also turns the text `"3"` into the number `3`, so you can compare it with ids.

## What a view can return

Flask turns whatever the view returns into a response.

| You return | The browser gets |
|---|---|
| `"Hi"` | a page with the text Hi, status 200 |
| `"<h1>Hi</h1>"` | the same, as a heading |
| `{"seats": 40}` | JSON: `{"seats": 40}` |
| `("Not here", 404)` | the text, with status 404 |

```mermaid
flowchart LR
    V["view returns"] --> S{"what type?"}
    S -- "str" --> H["HTML page"]
    S -- "dict or list" --> J["JSON"]
    S -- "(body, code)" --> C["body + that status"]
```

A string becomes an HTML page, a dictionary or list becomes JSON, and a pair
`(body, code)` sends the body with the status code you chose.

**JSON** is how programs talk to each other. A phone app would read `/api/status`, not a
web page.

## Lists of data become pages

A page is just a string, so a loop can build it.

```python trace
EVENTS = [
    {"id": 1, "title": "Python Buildathon"},
    {"id": 2, "title": "Web Design Workshop"},
]
items = ""
for event in EVENTS:
    items += f"<li>{event['title']}</li>"
page = f"<ul>{items}</ul>"
print(page)
```

Press **Visualize**: each turn of the loop adds one `<li>` to `items`, then the list goes
inside `<ul>`. A `<ul>` is a bulleted list, and each `<li>` is one bullet.

:::image{src="assets/step2-events.png" alt="Preview at /events: a heading 'Upcoming events' and a bulleted list of four events with their dates."}
:::

## Build links with url_for

`url_for` takes a **view function's name** and gives back its path.

```python
url_for("events")                        # "/events"
url_for("event_detail", event_id=2)      # "/events/2"
url_for("events", q="python")            # "/events?q=python"
```

:::interactive{type="dsa" id="url-map"}
:::

Flask keeps a table from view names to paths, the **URL map**. `url_for` looks up the
name and fills in the values. If you rename a path later, every link still works,
because no path was typed twice.

## When it isn't there: 404

`abort(404)` stops the view and sends Flask's "Not Found" page.

```python
from flask import abort

@app.route("/events/<int:event_id>")
def event_detail(event_id):
    for event in EVENTS:
        if event["id"] == event_id:
            return f"<h1>{event['title']}</h1>"
    abort(404)
```

```mermaid
flowchart TD
    S["/events/7"] --> L{"any event with id 7?"}
    L -- yes --> P["200 + its page"]
    L -- "no, loop ends" --> A["abort(404)"]
```

The loop returns as soon as it finds the event. If the loop finishes without finding
one, the line after it runs: `abort(404)`.

:::image{src="assets/step3-event.png" alt="Preview at /events/2: the heading Web Design Workshop, then '2027-01-15 at Seminar Hall' and '25 seats'."}
:::

## Reading an error message

When Flask can't even start your app, Python prints a **traceback**. Read it from the
bottom up: the last line says what went wrong.

```text
AssertionError: View function mapping is overwriting an existing
endpoint function: home
```

"Overwriting an existing endpoint function: home" means two view functions are called
`home`. Flask names each route after its function, so two functions with one name
clash.

```mermaid
flowchart LR
    A["@app.route('/') def home"] --> E["endpoint 'home'"]
    B["@app.route('/about') def home"] --> E
    E --> X["clash: AssertionError"]
```

Two routes whose functions are both called `home` both try to claim the endpoint name
`home`, so Flask stops with an AssertionError.
