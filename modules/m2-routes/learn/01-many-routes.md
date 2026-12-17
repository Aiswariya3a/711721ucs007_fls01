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

:::interactive{type="scene" id="one-route-per-page"}
:::

Requests for `/` and `/about` each reach their own function. `/contact` has no route, so
Flask answers 404 by itself.

Each view function needs its own **name**. Flask uses that name to tell the routes apart.
