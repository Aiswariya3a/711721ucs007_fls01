# How the web works, and your first Flask app

Every website you have used works the same way: a **browser asks**, a **server answers**.
In this module you'll learn the words for that conversation, then write a tiny Python
server with Flask, the start of the **Campus Events** app you build in this course.

:::callout{type="tip" title="Seeing your pages"}
Your project has a **Preview** tab. Type an address such as `/` or `/events` and it shows
the page your app makes, the way a browser would.
:::

## A browser asks, a server answers

When you open a website, your browser sends a **request** to another computer, the
**server**. The server runs some code and sends back a **response**: usually a web page.

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Server (your Flask app)
    B->>S: Request: GET /events
    S-->>B: Response: 200 OK + the events page
```

The browser sends a request for the page `/events`. The server replies with the status
`200 OK` and the page itself.

One request, one response. A page with a picture and a stylesheet makes three requests:
one for the page, one for the picture, one for the styles.

## The parts of a URL

A **URL** is the full address of one page.

```mermaid
flowchart TD
    U["http://127.0.0.1:5000/events?q=python"]
    U --> A["http:// is the scheme: how to talk"]
    U --> B["127.0.0.1 is the host: which computer"]
    U --> C[":5000 is the port: which program on it"]
    U --> D["/events is the path: which page"]
    U --> E["?q=python is the query: extra details"]
```

The URL `http://127.0.0.1:5000/events?q=python` splits into five parts: the scheme
`http://`, the host `127.0.0.1`, the port `:5000`, the path `/events` and the query
`?q=python`.

In Flask you write code for the **path**. `127.0.0.1` means "this computer", so while you
build, the server and the browser are on your own laptop.

## Status codes

Every response starts with a three-digit **status code** that says how it went.

| Code | Means | You'll see it when |
|---|---|---|
| `200 OK` | Here is your page | The page exists |
| `302 Found` | Go to another address | After you submit a form |
| `404 Not Found` | No page at this address | You mistype a URL |
| `500 Internal Server Error` | The server's code crashed | Your Python has a bug |

```mermaid
flowchart LR
    R[Request] --> Q{Is there a route for this path?}
    Q -- no --> N[404]
    Q -- yes --> C{Did the code finish?}
    C -- crashed --> E[500]
    C -- yes --> O[200]
```

The flowchart shows how a server picks the code: no matching route gives 404, a crash
gives 500, and a finished page gives 200.

Codes in the 200s mean success, 300s mean "look elsewhere", 400s mean the request was
wrong, and 500s mean the server failed.

## GET and POST

Each request also has a **method**, a verb that says what the browser wants.

- **GET**: "show me". Typing an address, clicking a link, opening a picture.
- **POST**: "take this". Submitting a form that changes something, such as registering
  for an event.

```mermaid
sequenceDiagram
    participant B as Browser
    participant S as Server
    B->>S: GET /events/1
    S-->>B: the event page with a form
    B->>S: POST /events/1/register (name=Asha)
    S-->>B: 302: go back to /events/1
```

The browser first GETs the event page, then POSTs the form with Asha's name. The server
saves it and answers with a 302 that sends the browser back to the event page.

A GET should never change anything, so it's safe to repeat. A POST can change data.

## What a web page is made of

A page is text in **HTML**. Tags in angle brackets mark what each part is.

```html
<!doctype html>
<html>
  <head>
    <title>Campus Events</title>
  </head>
  <body>
    <h1>Upcoming events</h1>
    <p>Three events this month.</p>
  </body>
</html>
```

:::image{src="assets/m1-html-page.png" alt="The HTML above shown in a browser: a large heading 'Upcoming events' and a line of text below it."}
:::

`<head>` holds facts about the page, such as its `<title>` in the browser tab. `<body>`
holds what you see. Most tags come in pairs: `<h1>` opens a heading, `</h1>` closes it.

## Functions can be stored, like values

Flask is built on one Python idea: a function is a value. You can keep it in a
dictionary and call it later.

```python trace
routes = {}

def home():
    return "Welcome"

routes["/"] = home        # store the function, don't call it
page = routes["/"]()      # look it up, then call it
print(page)
```

Press **Visualize** and step through: `routes` gets the key `"/"` pointing at the
function `home`, and only the last line calls it.

`routes["/"] = home` has no brackets after `home`, so the function is stored, not run.

## A decorator fills the table for you

A **decorator** is a line starting with `@` above a function. It runs once, when Python
reads the function, and can do something with it, such as store it.

```python trace
routes = {}

def route(path):
    def register(view):
        routes[path] = view
        return view
    return register

@route("/")
def home():
    return "Welcome"

@route("/about")
def about():
    return "About us"

print(routes["/about"]())
```

:::interactive{type="dsa" id="route-table"}
:::

Flask's `@app.route("/about")` works like this `@route`: it adds the path and the
function to the app's **URL map**. When a request for `/about` arrives, Flask looks the
path up and calls the function.

## Your first Flask app

```python
from flask import Flask        # 1. bring in Flask

app = Flask(__name__)          # 2. make the app

@app.route("/")                # 3. this function answers "/"
def home():
    return "Hello!"            # 4. the response

if __name__ == "__main__":
    app.run(debug=True)        # 5. start the server
```

```mermaid
flowchart LR
    U["GET /"] --> M{"URL map"}
    M -- "/" --> H["home()"]
    H --> R["Hello!"]
```

A request for `/` goes to the URL map, which calls `home()`, and its return value
becomes the page.

The function is a **view**: whatever it returns is the response. A string becomes a
page with status `200 OK`.

:::image{src="assets/step1-home.png" alt="The Preview tab at the address /, showing the words 'Welcome to Campus Events'."}
:::

## Running it: your laptop and the Preview tab

On your own laptop, `python app.py` starts a **development server**:

```text
 * Running on http://127.0.0.1:5000
 * Debugger is active!
```

You then open `http://127.0.0.1:5000/` in a browser. `debug=True` reloads the app when you
save a file, and shows the error in the browser when your code crashes. Never use it on a
real public server.

In KGPractica, the **Preview** tab does the browser's job without starting a server.
`app.run()` just prints "Your app is ready". Type a path in Preview to see the page.

```mermaid
flowchart LR
    A["Your laptop: python app.py"] --> B["Server on port 5000"] --> C["Browser"]
    D["KGPractica: Run"] --> E["Preview tab"]
```

On a laptop, the app runs as a server on port 5000 and a browser shows it. In
KGPractica, Run prepares the app and the Preview tab shows its pages.
