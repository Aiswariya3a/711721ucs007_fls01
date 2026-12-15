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
