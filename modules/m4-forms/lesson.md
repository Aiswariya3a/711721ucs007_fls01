# Forms and user input

So far visitors could only read. Now they type: a search word, their name, their email.
You'll learn the two ways a browser sends data, how Flask reads it, and how to say "that
doesn't look right" politely.

## The query string: request.args

The part of a URL after `?` is the **query string**: `name=value` pairs joined by `&`.

```text
/events?q=python&day=fri
```

Flask puts them in `request.args`, a dictionary-like object:

```python
from flask import request

@app.route("/greet")
def greet():
    name = request.args.get("name", "friend")
    return f"Hello, {name}!"
```

:::interactive{type="dsa" id="request-args"}
:::

`.get("name", "friend")` gives the value, or `"friend"` when the URL has no `name`.
Never use `request.args["name"]` for optional values: a missing key fails the request.

## A search form sends GET

A `<form>` with `method="get"` turns its inputs into a query string.

```text
<form method="get" action="/events">
  <input name="q" value="{{ q }}">
  <button type="submit">Search</button>
</form>
```

```mermaid
sequenceDiagram
    participant B as Browser
    participant F as Flask
    Note over B: types "work", presses Search
    B->>F: GET /events?q=work
    F-->>B: only the events matching "work"
```

The input's `name` becomes the key in the URL. Searching for "work" makes the browser
load `/events?q=work`, which you can bookmark and share.

:::image{src="assets/step7-search.png" alt="Preview at /events?q=work: a search box containing 'work' and a single matching card, Web Design Workshop."}
:::

In Preview, forms don't submit. Type the address with the query yourself, such as
`/events?q=work`.

## A form that changes data sends POST

Registering saves something, so the form uses **POST**. The data travels inside the
request, not in the URL.

```text
<form method="post" action="/events/1/register">
  <label for="name">Name</label>
  <input id="name" name="name">
  <button type="submit">Register</button>
</form>
```

```mermaid
flowchart LR
    I["input name='name', typed Asha"] --> P["POST body: name=Asha"]
    P --> R["request.form['name'] is 'Asha'"]
```

The `name` attribute of each input becomes a key in `request.form`, holding what the
visitor typed.

`action` is where the form goes. A `<label for="name">` tells screen readers which box
is which.

## Methods on a route, and the test client

A route answers only GET unless you list more methods:

```python
@app.route("/register", methods=["GET", "POST"])
def register():
    if request.method == "POST":
        return "Saved"
    return "Show the form"
```

`@app.post("/path")` is a short way to write a POST-only route. A method the route doesn't
list gets **405 Method Not Allowed**.

Preview can only send GET. To try a POST, use Flask's **test client**, a pretend
browser inside Python:

```python
client = app.test_client()
r = client.post("/register", data={"name": "Asha"})
print(r.status_code, r.get_data(as_text=True))
```

Press **Run** and the results appear in the output. Every test in this course uses the
test client.

## Reading the form: request.form

```python
@app.post("/feedback")
def feedback():
    name = request.form.get("name", "").strip()
    if not name:
        return "Please enter your name.", 400
    return f"Thanks, {name}!"
```

```mermaid
flowchart TD
    P["POST /feedback"] --> G["name = form value, spaces trimmed"]
    G --> C{"empty?"}
    C -- yes --> B["400 + 'Please enter your name.'"]
    C -- no --> T["200 + 'Thanks, Asha!'"]
```

The view trims the spaces from the name. An empty name gets status 400 and a message;
anything else gets a thank-you.

`.strip()` removes spaces at both ends, so a name of only spaces counts as empty.
**400 Bad Request** means "the request was wrong": the visitor can fix it and try again.

## Post, redirect, get

If a POST answers with a page, pressing refresh repeats the POST, and the visitor
registers twice. So after a successful POST, **redirect**:

```mermaid
sequenceDiagram
    participant B as Browser
    participant F as Flask
    B->>F: POST /events/1/register
    Note over F: saves the registration
    F-->>B: 302, Location: /events/1
    B->>F: GET /events/1
    F-->>B: the event page, "1 registered"
```

The server saves the data, then answers 302 with a new address. The browser follows it
with a GET, so refresh only reloads the page.

```python
return redirect(url_for("event_detail", event_id=event_id))
```

This pattern is called **Post/Redirect/Get**.

## The registration page

After the next step, every event page ends with a form. Each registration goes into
`REGISTRATIONS`, and the page counts them.

:::image{src="assets/step8-event.png" alt="The Python Buildathon page after two registrations: '2 registered · 38 seats left', then a Register form with Name and Email boxes and an orange Register button."}
:::

The picture shows the page in a browser after two students registered. Preview starts
your app fresh on every run, so there it shows 0 registered. The tests do the
registering, with the test client.

```mermaid
flowchart TD
    F["form on /events/1"] -- POST --> R["register(1)"]
    R --> S["REGISTRATIONS.append(...)"]
    S --> D["redirect to /events/1"]
    D --> P["page shows the new count"]
```

The form posts to `register`, which saves the registration and redirects back, so the
page shows the new count.

## Never trust what visitors type

Code that assumes the input is right crashes when it isn't, and a crash is a **500**
error for the visitor.

```python
seats = int(request.form.get("seats", ""))   # "abc" → ValueError → 500
```

Check first, then use:

```python
text = request.form.get("seats", "")
if not text.isdigit():
    return "Seats must be a number.", 400
seats = int(text)
```

```mermaid
flowchart LR
    A["'abc'"] --> Q{"isdigit()?"}
    Q -- no --> E["400, clear message"]
    Q -- yes --> U["int(text), carry on"]
```

Text that isn't all digits gets a 400 with a clear message; digits are safe to turn
into a number.

A 400 with a message tells the visitor what to fix. A 500 tells them nothing.

## Show the error on the form

The friendliest answer to bad input is the same page, with the message above the form.

```python
if error:
    return render_template("event.html", event=event, error=error), 400
```

```text
{% if error %}<p class="error">{{ error }}</p>{% endif %}
```

:::image{src="assets/step9-error.png" alt="An event page with a pink box above the registration form saying 'Please enter a valid email.'"}
:::

Check in order, and stop at the first problem: an empty name, then an email without
`@`, then whether seats are left. Save only when everything is fine.
